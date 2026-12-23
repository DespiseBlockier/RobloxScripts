--[[
	BagrogiPathfinder
	Ground pathfinding worked out on your own client: A* over ground found with raycasts, with travel
	time as the cost. It only computes routes; it never moves a character.

	local BagrogiPathfinder = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiPathfinder.lua"))()
	local Finder = BagrogiPathfinder.new({
		AgentRadius = 2, AgentHeight = 5,  -- the character's size
		WalkSpeed = 16,                     -- studs per second (only scales the cost into seconds)
		JumpHeight = 5,                     -- how high it can jump; steps up to MaxStep are walked
		MaxStep = 1.6,
		MaxDrop = 12,                       -- the biggest drop it may walk off
		CellSize = 4,                       -- grid size in studs
		SearchLimit = 6000,                 -- most cells to look at before giving up
		MaxTime = 4,                        -- seconds before giving up (it yields while searching)
		FrameBudget = 0.004,                -- seconds of work per frame, so the frame rate doesn't drop
		Layers = 1,                         -- 1: one ground level per spot (normal). N: up to N levels
		LayerHeight = 14,                   --    stacked per spot (bridges, caves, floors, roofs); LayerHeight is how
		                                    --    far above/below per layer it looks, and the thickest floor it sees under
		MaxSlope = 55,                      -- steepest walkable ground in degrees
		CacheLife = 8,                      -- seconds the ground it learnt is kept (moving / streamed parts)
		HeuristicWeight = 1.2,              -- 1 = shortest routes; higher = quicker search, routes a bit longer
		EdgeMargin = 2, EdgeCost = 1.6,     -- steps with a drop beside them (within radius + margin) cost more
		PartialOnTimeout = false,           -- true: on a timeout, Status "Partial" with the route as far as it got
		RaycastParams = Params,             -- what counts as solid (filter out the character, water, items...)
		AvoidZones = { { Position = Vector3, Radius = 20 }, { CFrame = CFrame, Size = Vector3 } },
		Cost = function(From, To) return 1 end, -- time multiplier for a step (2 = twice as slow); false = can't go
		GoalRange = 3,                      -- close enough to the goal (flat studs)
	})
	local Path = Finder:Compute(From, To)   -- yields; returns the path object
	Finder:SafeStart(From, To, MaxLength)   -- Vector3 or nil: how far the straight line is safe to walk while
	                                        -- a route is searched (level, clear, plain cost, off any edge)
	Path.Status                             -- "Success", "Partial" (PartialOnTimeout), "NoPath", "Cancelled", "Timeout", "Invalid"
	Path.Waypoints                          -- { { Position = Vector3, Action = "Walk" | "Jump" }, ... } (the start not included)
	Path.Cost                               -- seconds of travel
	Path.Reason                             -- why it failed
	Path.Stats                              -- { Cells, Rays, Time, Straight, Layers }
	Finder:AddRoute(Name, {                 -- a saved way up something built the same every time (a tower):
		Points = { Vector3 | { Position = Vector3, Action = "Walk" | "Jump" }, ... }, -- in the model's own
		                                    --   space, entry (at the bottom) first, exit (at the top) last
		Find = function(Point) return Model or CFrame or nil end, -- what the point is ON (the top, not its foot)
	})                                      -- a Compute to or from it searches to the entry, then follows the
	                                        -- points turned by the model's pivot (both ways), after a quick
	                                        -- check that they're clear; the normal search when they aren't.
	                                        -- Those waypoints carry Route = Name
	Finder:RemoveRoute(Name)
	Finder:Cancel()                         -- stops a Compute that is running (it returns "Cancelled")
	Finder:Destroy()                        -- drops the caches

	"3D" means layers a character can really walk or jump between (a bridge over a road, the floors of a
	building), never flying. Use Layers = 1 unless the target is on a different level than the ground
	around it: a 3D search looks at more ground and costs more.
]]

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local BagrogiPathfinder = {}
BagrogiPathfinder.__index = BagrogiPathfinder

local Defaults = {
	AgentRadius = 2,
	AgentHeight = 5,
	WalkSpeed = 16,
	JumpHeight = 5,
	MaxStep = 1.6,
	MaxDrop = 12,
	CellSize = 4,
	SearchLimit = 6000,
	MaxTime = 4,
	FrameBudget = 0.004,
	Layers = 1,
	LayerHeight = 14,
	JumpCost = 0.35, -- extra seconds for a jump
	GoalRange = 3,
	StraightFirst = true,
	Smooth = true,
	MaxDistance = 3000,
	MaxSlope = 55, -- steepest ground it walks on (degrees)
	CacheLife = 8, -- seconds before what it learnt about the ground is thrown away
	HeuristicWeight = 1.2, -- 1 = always the shortest route (slow); more = faster search, slightly longer routes
	PartialOnTimeout = false, -- out of time: give the route to the explored spot closest to the goal (Status "Partial")
	EdgeMargin = 2, -- studs past the agent's side that should still be ground when walking along a drop
	EdgeCost = 1.6, -- time multiplier for steps right at the edge of a drop (1 = don't care)
}

local Directions = {
	{ 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 },
	{ 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 },
}

-- small binary heap on Node.F
local function HeapPush(Heap, Node)
	table.insert(Heap, Node)
	local Index = #Heap
	while Index > 1 do
		local Parent = Index // 2
		if Heap[Parent].F <= Node.F then
			break
		end
		Heap[Index], Heap[Parent] = Heap[Parent], Node
		Index = Parent
	end
end
local function HeapPop(Heap)
	local Top = Heap[1]
	local Last = table.remove(Heap)
	if #Heap > 0 then
		Heap[1] = Last
		local Index, Count = 1, #Heap
		while true do
			local Left, Right, Small = Index * 2, Index * 2 + 1, Index
			if Left <= Count and Heap[Left].F < Heap[Small].F then
				Small = Left
			end
			if Right <= Count and Heap[Right].F < Heap[Small].F then
				Small = Right
			end
			if Small == Index then
				break
			end
			Heap[Index], Heap[Small] = Heap[Small], Heap[Index]
			Index = Small
		end
	end
	return Top
end

local function Flat(A, B)
	return Vector3.new(A.X - B.X, 0, A.Z - B.Z).Magnitude
end

function BagrogiPathfinder.new(Options)
	local self = setmetatable({}, BagrogiPathfinder)
	self.Options = {}
	for Key, Value in pairs(Defaults) do
		self.Options[Key] = Value
	end
	for Key, Value in pairs(Options or {}) do
		self.Options[Key] = Value
	end
	self:_Params()
	self.Columns = {} -- "x,z" -> surfaces in that column
	self.Reach = {} -- where a step into a column lands
	self.RoomCache = {} -- room for the agent on a surface
	self.EdgeCache = {} -- steps at the edge of a drop
	self.Clear = {} -- move checks already done
	self.Routes = {} -- saved routes up things built the same every time (AddRoute)
	self.CacheTime = os.clock()
	self.Running = false
	self.CancelFlag = false
	return self
end

-- overlap params that match the raycast params, and the slope limit
function BagrogiPathfinder:_Params()
	local O = self.Options
	if not O.RaycastParams then
		local Params = RaycastParams.new()
		Params.FilterType = Enum.RaycastFilterType.Exclude
		Params.RespectCanCollide = true
		O.RaycastParams = Params
	end
	local Overlap = OverlapParams.new()
	pcall(function()
		Overlap.FilterType = O.RaycastParams.FilterType
		Overlap.FilterDescendantsInstances = O.RaycastParams.FilterDescendantsInstances
		Overlap.CollisionGroup = O.RaycastParams.CollisionGroup
		Overlap.RespectCanCollide = true
	end)
	self.OverlapParams = O.OverlapParams or Overlap
	self.MinNormal = math.cos(math.rad(O.MaxSlope))
end

function BagrogiPathfinder:Set(Options)
	for Key, Value in pairs(Options or {}) do
		self.Options[Key] = Value
	end
	self:_Params()
	self:Flush()
end

function BagrogiPathfinder:Cancel()
	if self.Running then
		self.CancelFlag = true
	end
end

function BagrogiPathfinder:Destroy()
	self:Cancel()
	self:Flush()
	if self.QueryPart then
		self.QueryPart:Destroy()
		self.QueryPart = nil
	end
end

-- forget what was learnt about the ground (it's also forgotten by itself after CacheLife seconds, so
-- moving or newly streamed-in parts are seen)
function BagrogiPathfinder:Flush()
	table.clear(self.Columns)
	table.clear(self.Reach)
	table.clear(self.RoomCache)
	table.clear(self.EdgeCache)
	table.clear(self.Clear)
	self.CacheTime = os.clock()
end

--// ground sampling

function BagrogiPathfinder:_Ray(Origin, Direction)
	self._Rays += 1
	return Workspace:Raycast(Origin, Direction, self.Options.RaycastParams)
end

-- is there room for the agent standing on ground at Y: an overlap box (catches parts a ray would start
-- inside of), or a ray up when overlap queries aren't there
function BagrogiPathfinder:_Room(X, Y, Z, NormalY)
	local O = self.Options
	local Key = X .. "," .. Z .. "," .. math.floor(Y * 4)
	local Known = self.RoomCache[Key]
	if Known ~= nil then
		return Known
	end
	local Room
	-- ignore the step it stands on, and on a slope the ground rising inside the box
	local Half = O.AgentRadius * 0.8
	local Tilt = math.acos(math.clamp(NormalY or 1, 0.05, 1))
	local Low = math.min(O.MaxStep, O.AgentHeight * 0.4) + 0.1 + Half * math.tan(Tilt)
	if Low > O.AgentHeight - 0.5 then
		return true -- too steep to box-check: the move checks still look for walls
	end
	local Height = O.AgentHeight - Low
	self._Rays += 1
	local Ok, Parts = pcall(Workspace.GetPartBoundsInBox, Workspace,
		CFrame.new(X, Y + Low + Height / 2, Z), Vector3.new(Half * 2, Height, Half * 2), self.OverlapParams)
	if Ok and #Parts == 0 then
		Room = true
	else
		-- bounding boxes only say "maybe" (a wedge's box is much bigger than the wedge): check the real
		-- shapes with a query part (never parented, so nothing else sees it)
		local Query = self.QueryPart
		if not Query then
			Query = Instance.new("Part")
			Query.Anchored, Query.CanCollide, Query.CanQuery, Query.CanTouch = true, false, false, false
			self.QueryPart = Query
		end
		Query.Size = Vector3.new(Half * 2, Height, Half * 2)
		Query.CFrame = CFrame.new(X, Y + Low + Height / 2, Z)
		local Fine, Inside = pcall(Workspace.GetPartsInPart, Workspace, Query, self.OverlapParams)
		if Fine then
			Room = #Inside == 0
		else
			Room = not self:_Ray(Vector3.new(X, Y + 0.1, Z), Vector3.new(0, O.AgentHeight, 0))
		end
	end
	self.RoomCache[Key] = Room
	return Room
end

-- every surface in a column, top first: { Y = height, Walk = flat enough, Room = the agent fits on it }.
-- A ray that starts inside a part doesn't hit it, so to look under a surface it casts down from just
-- inside it (finding the next surface below), then up from that one: hitting an underside means open air
-- between them, a real level; no hit means the lower surface is buried inside the solid and is skipped.
function BagrogiPathfinder:_Column(X, Z, Top, Bottom)
	local O = self.Options
	local Key = X .. "," .. Z
	local Cached = self.Columns[Key]
	if Cached and Cached.Top >= Top and Cached.Bottom <= Bottom then
		return Cached.Levels
	end
	local Levels = {}
	local function Add(Hit)
		local Y = Hit.Position.Y
		local Walk = Hit.Normal.Y >= self.MinNormal
		table.insert(Levels, { Y = Y, Walk = Walk, Room = Walk and self:_Room(X, Y, Z, Hit.Normal.Y) or false })
	end
	local Hit = self:_Ray(Vector3.new(X, Top, Z), Vector3.new(0, Bottom - Top, 0))
	local Tries = 0
	while Hit and Tries < O.Layers + 6 do
		Tries += 1
		local Y = Hit.Position.Y
		if Y < Bottom then
			break
		end
		if Hit.Normal.Y > 0 then
			Add(Hit)
		end
		local Below = self:_Ray(Vector3.new(X, Y - 0.05, Z), Vector3.new(0, Bottom - Y, 0))
		if not Below then
			break
		end
		-- open air between this surface and the one below?
		local Gap = self:_Ray(Vector3.new(X, Below.Position.Y + 0.05, Z), Vector3.new(0, Y - Below.Position.Y - 0.1, 0))
		while not Gap and Tries < O.Layers + 6 do
			-- buried: keep going down until a surface with air above it
			Tries += 1
			local Next = self:_Ray(Vector3.new(X, Below.Position.Y - 0.05, Z), Vector3.new(0, Bottom - Below.Position.Y, 0))
			if not Next then
				Below = nil
				break
			end
			Gap = self:_Ray(Vector3.new(X, Next.Position.Y + 0.05, Z), Vector3.new(0, Below.Position.Y - Next.Position.Y - 0.1, 0))
			Below = Next
		end
		Hit = Below
	end
	self.Columns[Key] = { Top = Top, Bottom = Bottom, Levels = Levels }
	return Levels
end

-- the ground a walker at height FromY ends up on when it steps into column X, Z: the highest surface it
-- can step or jump onto (at most JumpHeight up), or the one it falls to (at most MaxDrop down). Surfaces
-- higher than that are a ceiling it walks under. Empty when it can't stand there.
function BagrogiPathfinder:_Reach(X, Z, FromY)
	local O = self.Options
	-- a walkable slope can climb more than a jump over one cell (checked step by step in _StepCost)
	local Climb = O.CellSize * 1.5 * math.tan(math.rad(math.min(O.MaxSlope, 80)))
	local Top = FromY + math.max(O.JumpHeight, Climb) + 0.5
	local Bottom = FromY - O.MaxDrop - 0.5
	local Key = X .. "," .. Z .. "," .. math.floor(FromY * 2)
	local Known = self.Reach[Key]
	if Known then
		return Known
	end
	local Result = {}
	if O.Layers <= 1 then
		-- 2D: one ray from head height above the highest step; anything above that step means it can't
		-- stand here (no walking under bridges or roofs, that's what Layers > 1 is for)
		local Hit = self:_Ray(Vector3.new(X, Top + O.AgentHeight, Z), Vector3.new(0, Bottom - Top - O.AgentHeight, 0))
		if Hit and Hit.Normal.Y >= self.MinNormal and Hit.Position.Y <= Top and self:_Room(X, Hit.Position.Y, Z, Hit.Normal.Y) then
			Result = { Hit.Position.Y }
		end
	else
		local Span = O.LayerHeight * (O.Layers - 1)
		-- a surface above jump height is only reachable up a slope, and only if there's nothing lower to
		-- stand on: under a deck or the next flight of stairs, the ramp you're on is where you go
		local JumpTop, Climbed = FromY + O.JumpHeight + 0.5, nil
		for _, Level in ipairs(self:_Column(X, Z, FromY + Span + O.AgentHeight, FromY - Span - O.MaxDrop)) do
			if Level.Y <= Top then
				if Level.Y > JumpTop then
					if not Climbed and Level.Walk and Level.Room then
						Climbed = Level.Y
					end
				else
					if Level.Y >= Bottom and Level.Walk and Level.Room then
						Result = { Level.Y }
					end
					break -- the first surface at or under jump height is where it lands, walkable or not
				end
			end
		end
		if not Result[1] and Climbed then
			Result = { Climbed }
		end
	end
	self.Reach[Key] = Result
	return Result
end

function BagrogiPathfinder:_InZone(Point)
	for _, Zone in ipairs(self.Options.AvoidZones or {}) do
		if Zone.Radius then
			if (Point - Zone.Position).Magnitude <= Zone.Radius then
				return true
			end
		elseif Zone.CFrame and Zone.Size then
			local Local = Zone.CFrame:PointToObjectSpace(Point)
			local Half = Zone.Size / 2
			if math.abs(Local.X) <= Half.X and math.abs(Local.Y) <= Half.Y and math.abs(Local.Z) <= Half.Z then
				return true
			end
		end
	end
	return false
end

-- can the agent go from ground point A to ground point B (next to each other): nothing in the way at
-- knee and chest height (and above the higher one for a jump), room on both sides
function BagrogiPathfinder:_MoveClear(A, B)
	local Key = math.floor(A.X * 2) .. "," .. math.floor(A.Y * 2) .. "," .. math.floor(A.Z * 2) .. ">"
		.. math.floor(B.X * 2) .. "," .. math.floor(B.Y * 2) .. "," .. math.floor(B.Z * 2)
	local Known = self.Clear[Key]
	if Known ~= nil then
		return Known
	end
	local O = self.Options
	local High = math.max(A.Y, B.Y)
	local Dir = Vector3.new(B.X - A.X, 0, B.Z - A.Z)
	local Clear = true
	-- one box the agent's width, from knee to head height, swept from A to B (rays if Blockcast is missing)
	local Bottom = High + O.MaxStep + 0.3
	local Height = math.max(O.AgentHeight - O.MaxStep - 0.5, 0.5)
	local Width = O.AgentRadius * 1.2
	local Back = Dir.Magnitude > 0 and Dir.Unit * 0.3 or Vector3.zero -- start a little behind A: a face right at A still counts
	local Origin = CFrame.lookAt(Vector3.new(A.X, Bottom + Height / 2, A.Z) - Back, Vector3.new(B.X, Bottom + Height / 2, B.Z))
	self._Rays += 1
	local Ok, Hit = pcall(Workspace.Blockcast, Workspace, Origin, Vector3.new(Width, Height, 0.2), Dir + Back, O.RaycastParams)
	if Ok then
		Clear = Hit == nil
	else
		for _, Up in ipairs({ O.MaxStep + 0.4, O.AgentHeight * 0.75 }) do
			if self:_Ray(Vector3.new(A.X, High + Up, A.Z) - Back, Dir + Back) then
				Clear = false
				break
			end
		end
	end
	self.Clear[Key] = Clear
	return Clear
end

-- is the ground from A up to B a slope it can walk up (no face steeper than MaxSlope on the way)
function BagrogiPathfinder:_Slope(A, B)
	local O = self.Options
	local Flat = Vector3.new(B.X - A.X, 0, B.Z - A.Z)
	local Length = Flat.Magnitude
	if Length < 0.2 then
		return false
	end
	local Tan = math.tan(math.rad(math.min(O.MaxSlope, 85)))
	local Pieces = math.max(math.ceil(Length / 0.75), 2)
	local LastY = A.Y
	local Top = math.max(A.Y, B.Y) + 1
	for Piece = 1, Pieces do
		local Point = A + Flat * (Piece / Pieces)
		local Hit = self:_Ray(Vector3.new(Point.X, Top, Point.Z), Vector3.new(0, -(Top - math.min(A.Y, B.Y) + 1), 0))
		if not Hit then
			return false
		end
		local Rise = Hit.Position.Y - LastY
		if Rise > O.MaxStep and (Hit.Normal.Y < self.MinNormal or Rise > Length / Pieces * Tan + O.MaxStep) then
			return false
		end
		LastY = Hit.Position.Y
	end
	return math.abs(LastY - B.Y) < 1
end

-- is B right at the edge of a drop (ground beside it, across the way of travel, more than 2 studs lower
-- or missing): walking along such an edge, a little drift or the bank's slope takes you over it
function BagrogiPathfinder:_Edge(A, B)
	local O = self.Options
	local Dir = Vector3.new(B.X - A.X, 0, B.Z - A.Z)
	-- by spot and by heading (to 45 degrees): the sides that matter depend on the way you're going
	local Heading = Dir.Magnitude > 0.05 and math.floor((math.atan2(Dir.Z, Dir.X) / (math.pi / 4)) + 0.5) % 4 or 0
	local Key = math.floor(B.X) .. "," .. math.floor(B.Y) .. "," .. math.floor(B.Z) .. "," .. Heading
	local Known = self.EdgeCache[Key]
	if Known ~= nil then
		return Known
	end
	local Edge = false
	if Dir.Magnitude > 0.05 then
		local Side = Vector3.new(-Dir.Z, 0, Dir.X).Unit * (O.AgentRadius + O.EdgeMargin)
		for _, Offset in ipairs({ Side, -Side }) do
			local Point = B + Offset
			local Hit = self:_Ray(Vector3.new(Point.X, B.Y + O.JumpHeight, Point.Z), Vector3.new(0, -(O.JumpHeight + 2.5), 0))
			if not Hit then
				Edge = true
				break
			end
		end
	end
	self.EdgeCache[Key] = Edge
	return Edge
end

-- the time a step takes, or nil when it can't be done. Second result: it needs a jump.
function BagrogiPathfinder:_StepCost(A, B)
	local O = self.Options
	local Rise = B.Y - A.Y
	if -Rise > O.MaxDrop then
		return nil
	end
	local Slope = false
	if Rise > O.MaxStep then
		-- up a walkable slope, else a jump (if it's within jump height)
		Slope = self:_Slope(A, B)
		if not Slope and Rise > O.JumpHeight - 0.3 then
			return nil
		end
	end
	if self:_InZone(B) or not self:_MoveClear(A, B) then
		return nil
	end
	local Multiplier = 1
	if O.Cost then
		local Value = O.Cost(A, B)
		if Value == false or Value == nil and O.CostNilBlocks then
			return nil
		end
		Multiplier = tonumber(Value) or 1
	end
	local Jump = Rise > O.MaxStep and not Slope
	if Jump then
		-- a jump lands only on fairly flat ground: onto the side of a steep stair ramp you slide off or
		-- hit your head on it
		local Land = self:_Ray(Vector3.new(B.X, B.Y + 1, B.Z), Vector3.new(0, -2, 0))
		if not Land or Land.Normal.Y < 0.9 then
			return nil
		end
	end
	-- keep off the very edge of a drop (unless the step goes down it on purpose)
	if O.EdgeMargin > 0 and O.EdgeCost > 1 and Rise > -O.MaxStep and self:_Edge(A, B) then
		Multiplier *= O.EdgeCost
	end
	local Time = (B - A).Magnitude / O.WalkSpeed * Multiplier + (Jump and O.JumpCost or 0)
	return Time, Jump
end

-- walk straight from A to B: ground all the way (each piece one step / jump / drop from the last), clear.
-- Returns the time and the jump points on it, or nil.
function BagrogiPathfinder:Line(A, B)
	local O = self.Options
	local Length = Flat(A, B)
	if Length < 0.5 then
		-- straight over or under (a spiral stair comes back over its own foot): only a step counts
		if math.abs(B.Y - A.Y) > O.MaxStep then
			return nil
		end
		return 0, {}
	end
	local Spacing = math.max(O.CellSize * 0.5, 1)
	local Steps = math.max(math.ceil(Length / Spacing), 1)
	local Unit = Vector3.new(B.X - A.X, 0, B.Z - A.Z).Unit
	local Last = A
	local Total, Jumps = 0, {}
	for Step = 1, Steps do
		local Along = math.min(Step * Spacing, Length)
		local X, Z = A.X + Unit.X * Along, A.Z + Unit.Z * Along
		local Levels = self:_Reach(X, Z, Last.Y)
		local Y
		local Goal = Step == Steps
		for _, Level in ipairs(Levels) do
			if not Y or math.abs(Level - (Goal and B.Y or Last.Y)) < math.abs(Y - (Goal and B.Y or Last.Y)) then
				Y = Level
			end
		end
		if not Y or Goal and math.abs(Y - B.Y) > 1 then
			return nil -- no ground, or the line ends on another level than B (under a deck, on a roof)
		end
		local Point = Vector3.new(X, Y, Z)
		local Time, Jump = self:_StepCost(Last, Point)
		if not Time then
			return nil
		end
		if Jump then
			table.insert(Jumps, Last)
		end
		Total += Time
		Last = Point
	end
	return Total, Jumps
end

-- the start of the straight line from A toward B that is safe to walk while a route is still being searched:
-- level ground (no jumps, no drops over MaxStep), nothing in the way, and every step at its plain walking
-- cost (so no water or slow ground from the Cost callback, no avoid zone, not along a drop's edge).
-- Returns the furthest such point (at most MaxLength away, at least 3 studs), or nil: also nil when B is far
-- above or below A (the route most likely starts some other way, up or down) or the first step isn't safe.
function BagrogiPathfinder:SafeStart(From, To, MaxLength)
	local O = self.Options
	self._Rays = self._Rays or 0
	self._FrameStart = self._FrameStart or os.clock()
	local Hit = self:_Ray(From + Vector3.new(0, 2, 0), Vector3.new(0, -(O.AgentHeight + O.MaxDrop + 4), 0))
	local Goal = self:_Ray(To + Vector3.new(0, 2, 0), Vector3.new(0, -(O.AgentHeight + O.MaxDrop + 4), 0))
	if not Hit then
		return nil
	end
	local A = Hit.Position
	local B = Goal and Goal.Position or To
	if math.abs(B.Y - A.Y) > O.JumpHeight then
		return nil
	end
	local Length = math.min(Flat(A, B), MaxLength or 24)
	if Length < 3 then
		return nil
	end
	local Spacing = math.max(O.CellSize * 0.5, 1)
	local Unit = Vector3.new(B.X - A.X, 0, B.Z - A.Z).Unit
	local Last, Safe = A, nil
	for Step = 1, math.floor(Length / Spacing) do
		local Along = Step * Spacing
		local X, Z = A.X + Unit.X * Along, A.Z + Unit.Z * Along
		local Y = self:_Reach(X, Z, Last.Y)[1]
		if not Y or math.abs(Y - Last.Y) > O.MaxStep then
			break
		end
		local Point = Vector3.new(X, Y, Z)
		local Time, Jump = self:_StepCost(Last, Point)
		if not Time or Jump or Time > (Point - Last).Magnitude / O.WalkSpeed * 1.01 or self:_Edge(Last, Point) then
			break
		end
		Last = Point
		if Along >= 3 then
			Safe = Point
		end
	end
	return Safe
end

function BagrogiPathfinder:_Yield(Started)
	if os.clock() - self._FrameStart > self.Options.FrameBudget then
		RunService.Heartbeat:Wait()
		self._FrameStart = os.clock()
	end
	if self.CancelFlag then
		return "Cancelled"
	end
	if os.clock() - Started > self.Options.MaxTime then
		return "Timeout"
	end
	return nil
end

local function NewPath()
	return { Status = "NoPath", Waypoints = {}, Cost = math.huge, Reason = "", Stats = {} }
end

--// saved routes

function BagrogiPathfinder:AddRoute(Name, Route)
	assert(type(Route) == "table" and type(Route.Points) == "table" and #Route.Points >= 2 and type(Route.Find) == "function",
		"AddRoute needs { Points = { at least 2 }, Find = function(Point) }")
	self.Routes[Name] = Route
end

function BagrogiPathfinder:RemoveRoute(Name)
	self.Routes[Name] = nil
end

-- the route's points in the world for that model (or CFrame), entry first
local function RoutePoints(Route, On)
	local Frame = typeof(On) == "CFrame" and On or On:GetPivot()
	local World = {}
	for _, Point in ipairs(Route.Points) do
		local Local = typeof(Point) == "Vector3" and Point or Point.Position
		table.insert(World, { Position = Frame * Local, Action = typeof(Point) == "table" and Point.Action or "Walk" })
	end
	return World, Frame
end

-- a quick check before trusting a saved route: ground under every point, nothing across each leg
function BagrogiPathfinder:_RouteClear(World)
	for Index, Point in ipairs(World) do
		local P = Point.Position
		local Hit = self:_Ray(P + Vector3.new(0, 3, 0), Vector3.new(0, -5, 0))
		if not Hit or math.abs(Hit.Position.Y - P.Y) > 1.5 then
			return false, "no ground at point " .. Index
		end
		if Index > 1 then
			-- in short pieces along the leg: one sweep at the top end's height misses things lower down a stair
			local A = World[Index - 1].Position
			local Pieces = math.max(math.ceil((P - A).Magnitude / 1.5), 1)
			for Piece = 1, Pieces do
				if not self:_MoveClear(A:Lerp(P, (Piece - 1) / Pieces), A:Lerp(P, Piece / Pieces)) then
					return false, "blocked before point " .. Index
				end
			end
		end
	end
	return true
end

function BagrogiPathfinder:Compute(From, To)
	if self._InRoute or next(self.Routes) == nil or typeof(From) ~= "Vector3" or typeof(To) ~= "Vector3" then
		return self:_ComputeOne(From, To)
	end
	-- the legs: search to the start of a saved route, follow it, search on from its end
	local Legs, Cur, Used = {}, From, {}
	local function Take(Name, Route, On, Down)
		local World = RoutePoints(Route, On)
		self._Rays = 0
		if not self:_RouteClear(World) then
			return
		end
		if Down then
			local Reversed = {}
			for Index = #World, 1, -1 do
				-- a jump marked going up is a drop going down
				table.insert(Reversed, { Position = World[Index].Position, Action = "Walk" })
			end
			World = Reversed
		end
		table.insert(Legs, { Search = true, A = Cur, B = World[1].Position })
		table.insert(Legs, { Route = Name, Points = World })
		Cur = World[#World].Position
		table.insert(Used, Name)
	end
	for Name, Route in pairs(self.Routes) do
		local Okay, StartOn = pcall(Route.Find, From)
		local Fine, GoalOn = pcall(Route.Find, To)
		StartOn, GoalOn = Okay and StartOn or nil, Fine and GoalOn or nil
		if StartOn ~= GoalOn then
			if StartOn then
				Take(Name, Route, StartOn, true)
			end
			if GoalOn then
				Take(Name, Route, GoalOn, false)
			end
		end
	end
	if #Legs == 0 then
		return self:_ComputeOne(From, To)
	end
	table.insert(Legs, { Search = true, A = Cur, B = To })
	local Path = NewPath()
	Path.Status, Path.Cost, Path.Route = "Success", 0, table.concat(Used, ",")
	local Started = os.clock()
	self._InRoute = true
	local Ok, Error = pcall(function()
		for Index, Leg in ipairs(Legs) do
			if Leg.Route then
				for _, Point in ipairs(Leg.Points) do
					table.insert(Path.Waypoints, { Position = Point.Position, Action = Point.Action, Route = Leg.Route })
				end
				local Length = 0
				for I = 2, #Leg.Points do
					Length += (Leg.Points[I].Position - Leg.Points[I - 1].Position).Magnitude
				end
				Path.Cost += Length / self.Options.WalkSpeed
			elseif Flat(Leg.A, Leg.B) > 1 or math.abs(Leg.A.Y - Leg.B.Y) > self.Options.MaxStep then
				local Part = self:_ComputeOne(Leg.A, Leg.B)
				Path.Stats.Cells = (Path.Stats.Cells or 0) + (Part.Stats.Cells or 0)
				if Part.Status ~= "Success" and not (Index == 1 and Part.Status == "Partial") then
					Path.Status, Path.Reason = Part.Status, "leg " .. Index .. ": " .. tostring(Part.Reason)
					return
				end
				for _, Waypoint in ipairs(Part.Waypoints) do
					table.insert(Path.Waypoints, Waypoint)
				end
				Path.Cost += Part.Cost or 0
				if Part.Status == "Partial" then
					-- out of time on the way to the route: walk that far and route again from there
					Path.Status, Path.Partial = "Partial", true
					return
				end
			end
		end
	end)
	self._InRoute = false
	if not Ok then
		Path.Status, Path.Reason = "NoPath", "error: " .. tostring(Error)
	end
	if Path.Status ~= "Success" and Path.Status ~= "Partial" then
		return self:_ComputeOne(From, To) -- the saved way didn't work out: the normal search
	end
	Path.Stats.Time = os.clock() - Started
	Path.Stats.Layers = self.Options.Layers
	return Path
end

function BagrogiPathfinder:_ComputeOne(From, To)
	local O = self.Options
	local Path = NewPath()
	if typeof(From) ~= "Vector3" or typeof(To) ~= "Vector3" then
		Path.Status, Path.Reason = "Invalid", "From and To must be Vector3"
		return Path
	end
	if self.Running then
		self:Cancel()
		while self.Running do
			RunService.Heartbeat:Wait()
		end
	end
	self.Running, self.CancelFlag = true, false
	if os.clock() - self.CacheTime > O.CacheLife then
		self:Flush()
	end
	self._Rays = 0
	self._FrameStart = os.clock()
	local Started = os.clock()
	local Ok, Error = pcall(function()
		self:_Search(From, To, Path, Started)
	end)
	if not Ok then
		Path.Status, Path.Reason = "NoPath", "error: " .. tostring(Error)
	end
	Path.Stats.Rays = self._Rays
	Path.Stats.Time = os.clock() - Started
	Path.Stats.Layers = O.Layers
	self.Running, self.CancelFlag = false, false
	return Path
end

function BagrogiPathfinder:_Search(From, To, Path, Started)
	local O = self.Options
	-- ground under the start and the goal
	local function Ground(Point)
		local Hit = self:_Ray(Point + Vector3.new(0, 2, 0), Vector3.new(0, -(O.AgentHeight + O.MaxDrop + 4), 0))
		return Hit and Hit.Position or Point
	end
	local Start, Goal = Ground(From), Ground(To)
	if Flat(Start, Goal) > O.MaxDistance then
		Path.Status, Path.Reason = "NoPath", "too far"
		return
	end
	-- 1) straight there. Taken at once when it costs no more than its length (no water, no edges on the
	-- way); a dearer straight line is kept in case the grid search finds nothing cheaper
	local Straight
	local function UseStraight()
		table.clear(Path.Waypoints)
		for _, Point in ipairs(Straight.Jumps) do
			table.insert(Path.Waypoints, { Position = Point, Action = "Jump" })
		end
		table.insert(Path.Waypoints, { Position = Goal, Action = "Walk" })
		Path.Status, Path.Cost, Path.Stats.Straight, Path.Reason = "Success", Straight.Time, true, ""
	end
	if O.StraightFirst then
		local Time, Jumps = self:Line(Start, Goal)
		if Time then
			Straight = { Time = Time, Jumps = Jumps }
			if Time <= ((Goal - Start).Magnitude / O.WalkSpeed + #Jumps * O.JumpCost) * 1.05 then
				Path.Stats.Cells = 0
				UseStraight()
				return
			end
		end
	end
	-- 2) A* over the grid
	local Cell = O.CellSize
	local function Snap(V)
		return math.floor(V / Cell + 0.5) * Cell
	end
	local Nodes = {}
	local function NodeKey(X, Z, Y)
		return X .. "," .. Z .. "," .. math.floor(Y + 0.5)
	end
	-- a little over the true lower bound: far fewer cells looked at, routes at most that much longer
	local Weight = math.max(tonumber(O.HeuristicWeight) or 1, 1)
	local function Heuristic(P)
		return (Goal - P).Magnitude / O.WalkSpeed * Weight
	end
	local StartNode = { P = Start, G = 0, Jump = false }
	StartNode.F = Heuristic(Start)
	Nodes[NodeKey(Snap(Start.X), Snap(Start.Z), Start.Y)] = StartNode
	local Open = { StartNode }
	local Cells, Found = 0, nil
	local Best = StartNode
	local BestH = StartNode.F
	local OutOfTime = false
	while #Open > 0 do
		local Stop = self:_Yield(Started)
		if Stop then
			Path.Stats.Cells = Cells
			Path.Stats.Closest = Best.P
			if Stop == "Timeout" and Straight then
				UseStraight() -- out of time: the dearer straight line still works
				return
			end
			if Stop == "Timeout" and O.PartialOnTimeout then
				OutOfTime = true
				break
			end
			Path.Status, Path.Reason = Stop, Stop == "Timeout" and "took too long" or "cancelled"
			return
		end
		local Node = HeapPop(Open)
		if not Node.Closed then
			Node.Closed = true
			Cells += 1
			if Cells > O.SearchLimit then
				Path.Reason = "search limit"
				break
			end
			-- close to the goal and can step onto it
			if Flat(Node.P, Goal) <= math.max(O.GoalRange, Cell * 0.75) and math.abs(Node.P.Y - Goal.Y) <= O.JumpHeight then
				Found = Node
				break
			end
			local H = Heuristic(Node.P)
			if H < BestH then
				Best, BestH = Node, H
			end
			local BaseX, BaseZ = Snap(Node.P.X), Snap(Node.P.Z)
			for _, D in ipairs(Directions) do
				if os.clock() - self._FrameStart > O.FrameBudget * 2 then
					RunService.Heartbeat:Wait() -- a slow cell (lots of parts around): don't hold the frame
					self._FrameStart = os.clock()
				end
				local X, Z = BaseX + D[1] * Cell, BaseZ + D[2] * Cell
				for _, Y in ipairs(self:_Reach(X, Z, Node.P.Y)) do
					local P = Vector3.new(X, Y, Z)
					local Key = NodeKey(X, Z, Y)
					local Next = Nodes[Key]
					if not (Next and Next.Closed) then
						local Time, Jump = self:_StepCost(Node.P, P)
						if Time then
							local G = Node.G + Time
							if not Next or G < Next.G then
								Next = Next or { P = P }
								Next.G, Next.Parent, Next.Jump = G, Node, Jump
								Next.F = G + Heuristic(P)
								Nodes[Key] = Next
								HeapPush(Open, Next)
							end
						end
					end
				end
			end
		end
	end
	Path.Stats.Cells = Cells
	if Straight and (not Found or Found.G >= Straight.Time) then
		UseStraight()
		return
	end
	-- out of time (or cells) with PartialOnTimeout: the route as far as the search got, to the explored spot
	-- closest to the goal. Walk it and ask again from there.
	local Partial = false
	if not Found and O.PartialOnTimeout and (OutOfTime or Path.Reason == "search limit") and Best ~= StartNode
		and Flat(Best.P, Start) >= Cell * 2 then
		Found, Partial = Best, true
		Path.Reason = OutOfTime and "took too long" or "search limit"
	end
	if not Found then
		if OutOfTime then
			Path.Status, Path.Reason = "Timeout", "took too long"
			return
		end
		Path.Status = "NoPath"
		Path.Reason = Path.Reason ~= "" and Path.Reason or "no way there"
		Path.Stats.Closest = Best.P
		return
	end
	-- back from the goal
	local Chain = {}
	local Node = Found
	while Node do
		table.insert(Chain, 1, Node)
		Node = Node.Parent
	end
	-- the goal itself (if it's a step away)
	if not Partial and Flat(Found.P, Goal) > 0.5 then
		local Time, Jump = self:_StepCost(Found.P, Goal)
		if Time then
			table.insert(Chain, { P = Goal, G = Found.G + Time, Jump = Jump })
		end
	end
	-- 3) string-pulling: from each kept point, the furthest point you can walk to in a straight line that
	-- isn't slower than the grid route between them. Jumps are kept.
	local Kept = { Chain[1] }
	-- the smoothing always gets at least 0.4 s of its own (a long search can use up MaxTime first)
	Started = math.max(Started, os.clock() - O.MaxTime + 0.4)
	if O.Smooth then
		local Index = 1
		while Index < #Chain do
			local Pick = Index + 1
			local Limit = Index + 1
			while Limit < #Chain and not Chain[Limit].Jump and Flat(Chain[Index].P, Chain[Limit + 1].P) <= 120 do
				Limit += 1
			end
			for Try = Limit, Index + 2, -1 do
				local Time, Jumps = self:Line(Chain[Index].P, Chain[Try].P)
				if Time and #Jumps == 0 and Time <= (Chain[Try].G - Chain[Index].G) * 1.02 then
					Pick = Try
					break
				end
				if self:_Yield(Started) then
					break
				end
			end
			table.insert(Kept, Chain[Pick])
			Index = Pick
		end
	else
		Kept = Chain
	end
	-- a "Jump" waypoint is where to jump (the take-off, as with Roblox's paths), then the top as "Walk"
	for Index, Node2 in ipairs(Chain) do
		Node2.Index = Index
	end
	for Index = 2, #Kept do
		local Node2 = Kept[Index]
		if Node2.Jump then
			local Take = Chain[(Node2.Index or 2) - 1]
			local Previous = Path.Waypoints[#Path.Waypoints]
			if Take == Kept[Index - 1] and Previous then
				Previous.Action = "Jump"
			elseif Take then
				table.insert(Path.Waypoints, { Position = Take.P, Action = "Jump" })
			end
		end
		table.insert(Path.Waypoints, { Position = Node2.P, Action = "Walk" })
	end
	Path.Status, Path.Cost = Partial and "Partial" or "Success", Kept[#Kept].G
	Path.Partial = Partial
end

return BagrogiPathfinder

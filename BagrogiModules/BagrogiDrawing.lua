--[[
	BagrogiDrawing
	Small helper around the executor Drawing lib, plus a player name ESP and a far-character loader.

	local BagrogiDrawing = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiDrawing.lua"))()
	local Visuals = BagrogiDrawing.new()

	-- raw drawings (all tracked, removed by Visuals:Destroy())
	local Line = Visuals:Create("Line", { Thickness = 2, Color = Color3.new(1, 0, 0) })

	-- player names
	Visuals:SetNames(true, {
		TextSize = 14,
		ShowDistance = true,
		ShowHealth = false,
		MaxDistance = math.huge,
		GetColor = function(Player) return Player.TeamColor.Color end, -- optional, team colour by default
		GetName = function(Player) return Player.DisplayName end,      -- optional
	})
	Visuals:UpdateNames({ TextSize = 18 }) -- change options while running

	-- keep streamed-out characters loaded (asks the server to stream around each player's last known spot)
	Visuals:SetLoader(true, { Interval = 0.15, Timeout = 15, MaxDistance = 2000 }) -- skips players further than MaxDistance

	Visuals:Destroy() -- removes every drawing and stops everything
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

local BagrogiDrawing = {}
BagrogiDrawing.__index = BagrogiDrawing

BagrogiDrawing.Supported = typeof(Drawing) == "table" and typeof(Drawing.new) == "function"

local function SafeRemove(Object)
	if Object then
		pcall(function()
			Object.Visible = false
		end)
		pcall(function()
			Object:Remove()
		end)
	end
end

function BagrogiDrawing.new()
	local self = setmetatable({}, BagrogiDrawing)
	self.Objects = {}
	self.Connections = {}
	self.Names = nil
	self.Loader = nil
	return self
end

--// Raw drawings
function BagrogiDrawing:Create(Type, Properties)
	if not BagrogiDrawing.Supported then
		return nil
	end
	local Object = Drawing.new(Type)
	for Key, Value in pairs(Properties or {}) do
		pcall(function()
			Object[Key] = Value
		end)
	end
	self.Objects[Object] = true
	return Object
end

function BagrogiDrawing:Remove(Object)
	self.Objects[Object] = nil
	SafeRemove(Object)
end

--// Helpers
local function RootOf(Character)
	return Character and (Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart)
end

local function HeadPosition(Character)
	local Head = Character:FindFirstChild("Head")
	if Head and Head:IsA("BasePart") then
		return Head.Position + Vector3.new(0, Head.Size.Y / 2 + 1, 0), true
	end
	local Root = RootOf(Character)
	if Root then
		return Root.Position + Vector3.new(0, 3.5, 0), true
	end
	-- streamed out: only the empty model is left, its pivot is where it was last loaded
	return Character:GetPivot().Position + Vector3.new(0, 3.5, 0), false
end

local function DefaultColor(Player)
	if Player.Team then
		return Player.TeamColor.Color
	end
	return Color3.fromRGB(255, 255, 255)
end

local function DefaultName(Player)
	if Player.DisplayName ~= Player.Name then
		return Player.DisplayName .. " (@" .. Player.Name .. ")"
	end
	return Player.Name
end

--// Player names
local NameDefaults = {
	TextSize = 14,
	ShowDistance = true,
	ShowHealth = false,
	ShowUnloaded = true, -- draw streamed-out players at their last known spot (dimmed, marked "last seen")
	UnloadedTimeout = 5, -- ...but only for this many seconds after they were last loaded, then hide them
	MaxDistance = math.huge,
	Font = 2,
	Outline = true,
	-- size by distance: tiny up close, full TextSize far away
	MinTextSize = 7, -- size at NearDistance or closer
	NearDistance = 10,
	FarDistance = 300, -- full TextSize from here on
	-- no overlapping: a name that would cover another one moves up above it (closest players keep their spot)
	Declutter = true,
	Spacing = 1, -- pixels between stacked names
}

function BagrogiDrawing:UpdateNames(Options)
	if not self.Names then
		return
	end
	for Key, Value in pairs(Options or {}) do
		self.Names.Options[Key] = Value
	end
end

function BagrogiDrawing:SetNames(Enabled, Options)
	if not Enabled then
		if self.Names then
			self.Names.Connection:Disconnect()
			for _, Text in pairs(self.Names.Texts) do
				self:Remove(Text)
			end
			if self.Names.Removing then
				self.Names.Removing:Disconnect()
			end
			self.Names = nil
		end
		return
	end
	if not BagrogiDrawing.Supported then
		warn("[BagrogiDrawing] this executor has no Drawing lib")
		return
	end
	if self.Names then
		self:UpdateNames(Options)
		return
	end

	local State = { Texts = {}, Options = {}, LastLive = {} }
	for Key, Value in pairs(NameDefaults) do
		State.Options[Key] = Value
	end
	for Key, Value in pairs(Options or {}) do
		State.Options[Key] = Value
	end
	self.Names = State

	local function TextFor(Player)
		local Text = State.Texts[Player]
		if not Text then
			Text = self:Create("Text", { Center = true, Outline = true, Visible = false })
			State.Texts[Player] = Text
		end
		return Text
	end

	State.Removing = Players.PlayerRemoving:Connect(function(Player)
		local Text = State.Texts[Player]
		State.LastLive[Player] = nil
		if Text then
			State.Texts[Player] = nil
			self:Remove(Text)
		end
	end)

	local function SizeFor(O, Distance)
		local Near, Far = O.NearDistance or 10, O.FarDistance or 300
		local Alpha = math.clamp((Distance - Near) / math.max(Far - Near, 1), 0, 1)
		return math.floor((O.MinTextSize or 7) + ((O.TextSize or 14) - (O.MinTextSize or 7)) * Alpha + 0.5)
	end

	local function Overlaps(A, B)
		return A.X1 < B.X2 and B.X1 < A.X2 and A.Y1 < B.Y2 and B.Y1 < A.Y2
	end

	State.Connection = RunService.RenderStepped:Connect(function()
		local O = State.Options
		local Camera = Workspace.CurrentCamera
		if not Camera then
			return
		end
		local MyCharacter = LocalPlayer.Character
		local MyPosition = (MyCharacter and RootOf(MyCharacter) and RootOf(MyCharacter).Position) or Camera.CFrame.Position
		local Entries = {}
		for _, Player in ipairs(Players:GetPlayers()) do
			if Player ~= LocalPlayer then
				local Character = Player.Character
				local Text = TextFor(Player)
				local Shown = false
				if Character and Character.Parent then
					local Position, Live = HeadPosition(Character)
					local Distance = (Position - MyPosition).Magnitude
					local Now = os.clock()
					if Live or not State.LastLive[Player] then
						State.LastLive[Player] = Now -- never seen loaded yet: the timeout starts now
					end
					local Recent = Live or (O.ShowUnloaded and Now - State.LastLive[Player] <= (O.UnloadedTimeout or math.huge))
					if Recent and Distance <= O.MaxDistance then
						local Screen, OnScreen = Camera:WorldToViewportPoint(Position)
						if OnScreen then
							local Label = (O.GetName or DefaultName)(Player)
							if O.ShowHealth and Live then
								local Humanoid = Character:FindFirstChildOfClass("Humanoid")
								if Humanoid then
									Label = Label .. (" [%d HP]"):format(math.floor(Humanoid.Health + 0.5))
								end
							end
							if O.ShowDistance then
								Label = Label .. (" [%dm]"):format(math.floor(Distance + 0.5))
							end
							if not Live then
								Label = Label .. " (last seen)"
							end
							local Ok, Color = pcall(O.GetColor or DefaultColor, Player)
							local Size = SizeFor(O, Distance)
							Text.Text = Label
							Text.Color = Ok and typeof(Color) == "Color3" and Color or Color3.new(1, 1, 1)
							Text.Size = Size
							Text.Font = O.Font
							Text.Outline = O.Outline
							Text.Transparency = Live and 1 or 0.55
							table.insert(Entries, { Text = Text, X = Screen.X, Y = Screen.Y - Size, Size = Size, Label = Label, Distance = Distance, Live = Live })
							Shown = true
						end
					end
				end
				Text.Visible = Shown
			end
		end

		-- place names: closest (and loaded) first keep their spot, anyone overlapping moves up above
		table.sort(Entries, function(A, B)
			if A.Live ~= B.Live then
				return A.Live
			end
			return A.Distance < B.Distance
		end)
		local Placed = {}
		local Gap = O.Spacing or 1
		for _, Entry in ipairs(Entries) do
			local Bounds = Entry.Text.TextBounds
			local Width = (Bounds and Bounds.X > 0) and Bounds.X or (#Entry.Label * Entry.Size * 0.5)
			local Height = (Bounds and Bounds.Y > 0) and Bounds.Y or Entry.Size
			local Box = { X1 = Entry.X - Width / 2 - 1, X2 = Entry.X + Width / 2 + 1, Y1 = Entry.Y, Y2 = Entry.Y + Height }
			if O.Declutter ~= false then
				for _ = 1, #Placed + 1 do
					local Hit
					for _, Other in ipairs(Placed) do
						if Overlaps(Box, Other) then
							Hit = Other
							break
						end
					end
					if not Hit then
						break
					end
					Box.Y2 = Hit.Y1 - Gap
					Box.Y1 = Box.Y2 - Height
				end
			end
			table.insert(Placed, Box)
			Entry.Text.Position = Vector2.new(Entry.X, Box.Y1)
		end
	end)
end

--// Far character loader
-- With StreamingEnabled, far characters are streamed out: the model stays but has no parts, and its
-- pivot is frozen at the spot it was last loaded. Asking the server to stream around that spot
-- (Player:RequestStreamAroundAsync works from the client for yourself) loads the character back in
-- if the player is still nearby; once loaded we keep asking around its live position so it stays in.
function BagrogiDrawing:SetLoader(Enabled, Options)
	if not Enabled then
		if self.Loader then
			self.Loader.Running = false
			self.Loader = nil
		end
		return
	end
	if self.Loader then
		for Key, Value in pairs(Options or {}) do
			self.Loader[Key] = Value
		end
		return
	end
	local Loader = { Running = true, Interval = 0.15, Timeout = 15, MaxDistance = math.huge }
	for Key, Value in pairs(Options or {}) do
		Loader[Key] = Value
	end
	self.Loader = Loader
	task.spawn(function()
		local Index = 0
		while Loader.Running do
			local List = Players:GetPlayers()
			if #List > 1 then
				Index = Index % #List + 1
				local Player = List[Index]
				local Character = Player ~= LocalPlayer and Player.Character
				if Character and Character.Parent then
					local Root = RootOf(Character)
					local Position = Root and Root.Position or Character:GetPivot().Position
					local Mine = LocalPlayer.Character and RootOf(LocalPlayer.Character)
					local Far = Mine and (Position - Mine.Position).Magnitude > (Loader.MaxDistance or math.huge)
					if not Far then
					-- one request at a time: they queue up, and piling them on would delay every other
					-- stream request in the game (and the hub) and leak threads
					pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, Position, Loader.Timeout)
					end
				end
			end
			task.wait(Loader.Interval)
		end
	end)
end

function BagrogiDrawing:LoadedCount()
	local Count, Total = 0, 0
	for _, Player in ipairs(Players:GetPlayers()) do
		if Player ~= LocalPlayer then
			Total += 1
			if RootOf(Player.Character) then
				Count += 1
			end
		end
	end
	return Count, Total
end

function BagrogiDrawing:Destroy()
	self:SetNames(false)
	self:SetLoader(false)
	for Object in pairs(self.Objects) do
		SafeRemove(Object)
	end
	table.clear(self.Objects)
	for _, Connection in ipairs(self.Connections) do
		Connection:Disconnect()
	end
	table.clear(self.Connections)
end

return BagrogiDrawing

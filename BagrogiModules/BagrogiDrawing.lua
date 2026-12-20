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

--// Player ESP: names, boxes, health bars, distance
local NameDefaults = {
	TextSize = 14,
	ShowNames = true, -- the name text (off = only boxes / health bars / distance)
	ShowDistance = true, -- under the character when close (CloseDistance), in the name when further
	ShowHealth = false, -- a bar on the left of the character
	ShowMaxHealth = false, -- the max number next to the top of the health (and chakra) bar
	ShowChakraText = false, -- current chakra as a number next to the bottom of the chakra bar
	ShowChakra = false, -- a blue bar on the right of the character (character attributes Chakra / MaxChakra)
	ShowBox = false, -- a box around the character
	CloseDistance = 250, -- distance shows under the character up to here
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
	BoxThickness = 1,
	HealthBarWidth = 3,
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
			for _, Extra in pairs(self.Names.Extras) do
				for _, Object in pairs(Extra) do
					self:Remove(Object)
				end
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

	local State = { Texts = {}, Extras = {}, Options = {}, LastLive = {} }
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

	-- the box, health bar and distance text of a player
	local function ExtrasFor(Player)
		local Extra = State.Extras[Player]
		if not Extra then
			Extra = {
				BoxOutline = self:Create("Square", { Filled = false, Color = Color3.new(0, 0, 0), Thickness = 3, Visible = false }),
				Box = self:Create("Square", { Filled = false, Thickness = 1, Visible = false }),
				HealthBack = self:Create("Square", { Filled = true, Color = Color3.new(0, 0, 0), Transparency = 0.6, Visible = false }),
				HealthFill = self:Create("Square", { Filled = true, Visible = false }),
				MaxHealth = self:Create("Text", { Center = false, Outline = true, Visible = false }),
				ChakraBack = self:Create("Square", { Filled = true, Color = Color3.new(0, 0, 0), Transparency = 0.6, Visible = false }),
				ChakraFill = self:Create("Square", { Filled = true, Color = Color3.fromRGB(70, 150, 255), Visible = false }),
				MaxChakra = self:Create("Text", { Center = false, Outline = true, Visible = false }),
				ChakraNow = self:Create("Text", { Center = false, Outline = true, Visible = false }),
				Distance = self:Create("Text", { Center = true, Outline = true, Visible = false }),
			}
			State.Extras[Player] = Extra
		end
		return Extra
	end

	local function HideExtras(Player)
		local Extra = State.Extras[Player]
		if Extra then
			for _, Object in pairs(Extra) do
				Object.Visible = false
			end
		end
	end

	State.Removing = Players.PlayerRemoving:Connect(function(Player)
		local Text = State.Texts[Player]
		State.LastLive[Player] = nil
		if Text then
			State.Texts[Player] = nil
			self:Remove(Text)
		end
		local Extra = State.Extras[Player]
		if Extra then
			State.Extras[Player] = nil
			for _, Object in pairs(Extra) do
				self:Remove(Object)
			end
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

	-- the character's box on screen: from the root part's frame, about 4 wide and from feet to head top
	local function ScreenBox(Camera, Character)
		local Root = Character:FindFirstChild("HumanoidRootPart")
		local Head = Character:FindFirstChild("Head")
		if not (Root and Head) then
			return nil
		end
		local Up = Root.CFrame.UpVector
		local Top = Head.Position + Up * (Head.Size.Y / 2 + 0.3)
		local Scale = Root.Size.Y / 2 -- R6 root is 2 tall at full size
		local Bottom = Root.Position - Up * (3 * Scale)
		local Half = 1.6 * Scale
		local Right = Camera.CFrame.RightVector * Half
		local MinX, MinY, MaxX, MaxY = math.huge, math.huge, -math.huge, -math.huge
		for _, Point in ipairs({ Top + Right, Top - Right, Bottom + Right, Bottom - Right }) do
			local Screen, OnScreen = Camera:WorldToViewportPoint(Point)
			if Screen.Z <= 0 then
				return nil
			end
			MinX, MaxX = math.min(MinX, Screen.X), math.max(MaxX, Screen.X)
			MinY, MaxY = math.min(MinY, Screen.Y), math.max(MaxY, Screen.Y)
		end
		return MinX, MinY, MaxX, MaxY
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
				local Shown, ExtrasShown = false, false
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
							local Ok, Color = pcall(O.GetColor or DefaultColor, Player)
							Color = Ok and typeof(Color) == "Color3" and Color or Color3.new(1, 1, 1)
							local Size = SizeFor(O, Distance)
							local DistanceText = ("%dm"):format(math.floor(Distance + 0.5))

							-- box, health bar and close-range distance (loaded characters only)
							local X1, Y1, X2, Y2
							local Close = O.ShowDistance and Live and Distance <= (O.CloseDistance or 250)
							if Live and (O.ShowBox or O.ShowHealth or O.ShowChakra or Close) then
								X1, Y1, X2, Y2 = ScreenBox(Camera, Character)
							end
							if X1 then
								local Extra = ExtrasFor(Player)
								ExtrasShown = true
								local BoxPos, BoxSize = Vector2.new(X1, Y1), Vector2.new(X2 - X1, Y2 - Y1)
								Extra.Box.Visible = O.ShowBox == true
								Extra.BoxOutline.Visible = O.ShowBox == true
								if O.ShowBox then
									Extra.Box.Position, Extra.Box.Size = BoxPos, BoxSize
									Extra.Box.Color = Color
									Extra.Box.Thickness = O.BoxThickness or 1
									Extra.BoxOutline.Position, Extra.BoxOutline.Size = BoxPos, BoxSize
									Extra.BoxOutline.Thickness = (O.BoxThickness or 1) + 2
								end
								local Humanoid = Character:FindFirstChildOfClass("Humanoid")
								local ShowBar = O.ShowHealth and Humanoid ~= nil
								Extra.HealthBack.Visible = ShowBar
								Extra.HealthFill.Visible = ShowBar
								if ShowBar then
									local Health = math.clamp(Humanoid.Health / math.max(Humanoid.MaxHealth, 1), 0, 1)
									local W = O.HealthBarWidth or 3
									local BarX = X1 - W - 3
									Extra.HealthBack.Position = Vector2.new(BarX - 1, Y1 - 1)
									Extra.HealthBack.Size = Vector2.new(W + 2, (Y2 - Y1) + 2)
									local FillHeight = (Y2 - Y1) * Health
									Extra.HealthFill.Position = Vector2.new(BarX, Y2 - FillHeight)
									Extra.HealthFill.Size = Vector2.new(W, FillHeight)
									Extra.HealthFill.Color = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 90), Health)
								end
								local ShowMax = ShowBar and O.ShowMaxHealth == true
								Extra.MaxHealth.Visible = ShowMax
								if ShowMax then
									local MaxText = Extra.MaxHealth
									MaxText.Text = tostring(math.floor(Humanoid.MaxHealth + 0.5))
									MaxText.Size = math.max(Size - 2, 7)
									MaxText.Font = O.Font
									MaxText.Color = Color3.fromRGB(70, 230, 90)
									-- right next to the top of the bar, on its left
									local Bounds = MaxText.TextBounds
									MaxText.Position = Vector2.new(X1 - (O.HealthBarWidth or 3) - 7 - Bounds.X, Y1 - 1)
								end
								local Chakra, MaxChakra = tonumber(Character:GetAttribute("Chakra")), tonumber(Character:GetAttribute("MaxChakra"))
								local ShowChakra = O.ShowChakra == true and Chakra ~= nil and MaxChakra ~= nil
								Extra.ChakraBack.Visible = ShowChakra
								Extra.ChakraFill.Visible = ShowChakra
								Extra.MaxChakra.Visible = ShowChakra and O.ShowMaxHealth == true
								Extra.ChakraNow.Visible = ShowChakra and O.ShowChakraText == true
								if ShowChakra then
									local Fill = math.clamp(Chakra / math.max(MaxChakra, 1), 0, 1)
									local W = O.HealthBarWidth or 3
									local BarX = X2 + 3
									Extra.ChakraBack.Position = Vector2.new(BarX - 1, Y1 - 1)
									Extra.ChakraBack.Size = Vector2.new(W + 2, (Y2 - Y1) + 2)
									local FillHeight = (Y2 - Y1) * Fill
									Extra.ChakraFill.Position = Vector2.new(BarX, Y2 - FillHeight)
									Extra.ChakraFill.Size = Vector2.new(W, FillHeight)
									if O.ShowMaxHealth then
										local MaxText = Extra.MaxChakra
										MaxText.Text = tostring(math.floor(MaxChakra + 0.5))
										MaxText.Size = math.max(Size - 2, 7)
										MaxText.Font = O.Font
										MaxText.Color = Color3.fromRGB(70, 150, 255)
										MaxText.Position = Vector2.new(BarX + W + 4, Y1 - 1)
									end
									if O.ShowChakraText then
										local NowText = Extra.ChakraNow
										NowText.Text = tostring(math.floor(Chakra + 0.5))
										NowText.Size = math.max(Size - 2, 7)
										NowText.Font = O.Font
										NowText.Color = Color3.fromRGB(150, 200, 255)
										-- bottom of the bar, so it never covers the max number at the top
										NowText.Position = Vector2.new(BarX + W + 4, Y2 - NowText.TextBounds.Y + 1)
										-- a far (short) character: no room for two numbers, show "now/max" once at the top
										if O.ShowMaxHealth and (Y2 - Y1) < NowText.TextBounds.Y * 2 + 2 then
											Extra.MaxChakra.Visible = false
											NowText.Text = ("%d/%d"):format(math.floor(Chakra + 0.5), math.floor(MaxChakra + 0.5))
											NowText.Position = Vector2.new(BarX + W + 4, Y1 - 1)
										end
									end
								end
								Extra.Distance.Visible = Close == true
								if Close then
									Extra.Distance.Text = DistanceText
									Extra.Distance.Size = math.max(Size - 1, 7)
									Extra.Distance.Color = Color
									Extra.Distance.Font = O.Font
									Extra.Distance.Position = Vector2.new((X1 + X2) / 2, Y2 + 2)
								end
							end

							local Label = (O.GetName or DefaultName)(Player)
							if O.ShowDistance and not (Close and X1) then
								Label = Label .. (" [%s]"):format(DistanceText)
							end
							if not Live then
								Label = Label .. " (last seen)"
							end
							Text.Text = Label
							Text.Color = Color
							Text.Size = Size
							Text.Font = O.Font
							Text.Outline = O.Outline
							Text.Transparency = Live and 1 or 0.55
							-- the name sits just above the box when there is one, else above the head
							local AnchorY = (X1 and O.ShowBox) and (Y1 - Size - 2) or (Screen.Y - Size)
							local AnchorX = X1 and (X1 + X2) / 2 or Screen.X
							if O.ShowNames ~= false then
								table.insert(Entries, { Text = Text, X = AnchorX, Y = AnchorY, Size = Size, Label = Label, Distance = Distance, Live = Live })
								Shown = true
							end
						end
					end
				end
				Text.Visible = Shown
				if not ExtrasShown then
					HideExtras(Player)
				end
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

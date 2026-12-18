local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local GuiParent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")

local MyRepo = "https://raw.githubusercontent.com/DespiseBlockier/RobloxScripts/refs/heads/main/BagrogiModules"
local SoundsOk, BagrogiSounds = pcall(function()
	return loadstring(game:HttpGet(MyRepo .. "/BagrogiSounds.lua"))()
end)

local function PlaySound(Name)
	if SoundsOk and BagrogiSounds then
		pcall(BagrogiSounds.PlaySound, Name)
	end
end

--// Config (pixel values are at a 1920x1080 reference; UIScale handles everything else)
local Config = {
	Width = 320,
	Margin = 16,
	Gap = 8,
	MaxVisible = 5,
	DefaultDuration = 4,
	MinScale = 0.85,
	MaxScale = 1.3,

	-- Where notifications stack on screen:
	-- "TopLeft", "TopCenter", "TopRight", "BottomLeft", "BottomCenter", "BottomRight"
	Position = "BottomRight",

	-- Which side they slide in from:
	-- "Auto" (from the nearest screen edge), "Left", "Right", "Top", "Bottom" or "None" (fade only)
	SlideFrom = "Auto",
	SlideDistance = 40,

	-- Tilt of each card in degrees (0 = straight)
	Rotation = 0,
	-- Extra degrees a card starts at and spins out of when it appears (0 = no spin)
	EnterRotation = 0,
}

-- Anchor for each position: X 0 = left, 0.5 = center, 1 = right; Y 0 = top, 1 = bottom
local Positions = {
	TopLeft = Vector2.new(0, 0),
	TopCenter = Vector2.new(0.5, 0),
	TopRight = Vector2.new(1, 0),
	BottomLeft = Vector2.new(0, 1),
	BottomCenter = Vector2.new(0.5, 1),
	BottomRight = Vector2.new(1, 1),
}

local SlideOffsets = {
	Left = Vector2.new(-1, 0),
	Right = Vector2.new(1, 0),
	Top = Vector2.new(0, -1),
	Bottom = Vector2.new(0, 1),
	None = Vector2.zero,
}

local function GetAnchor()
	local Anchor = Positions[Config.Position]
	assert(Anchor, "Invalid Config.Position: " .. tostring(Config.Position))
	return Anchor
end

-- Offset (in pixels) a card sits at while hidden
local function GetSlideOffset()
	local Direction
	if Config.SlideFrom == "Auto" then
		local Anchor = GetAnchor()
		if Anchor.X == 0 then
			Direction = SlideOffsets.Left
		elseif Anchor.X == 1 then
			Direction = SlideOffsets.Right
		else
			Direction = Anchor.Y == 0 and SlideOffsets.Top or SlideOffsets.Bottom
		end
	else
		Direction = SlideOffsets[Config.SlideFrom]
		assert(Direction, "Invalid Config.SlideFrom: " .. tostring(Config.SlideFrom))
	end
	return Direction * Config.SlideDistance
end

local Theme = {
	Background = Color3.fromRGB(30, 24, 33),
	Stroke = Color3.fromRGB(72, 56, 76),
	Title = Color3.fromRGB(255, 255, 255),
	Text = Color3.fromRGB(206, 192, 208),
	Muted = Color3.fromRGB(150, 132, 152),
}

local Accents = {
	Default = Color3.fromRGB(255, 134, 163),
	Info = Color3.fromRGB(110, 170, 255),
	Success = Color3.fromRGB(95, 215, 140),
	Warning = Color3.fromRGB(255, 195, 90),
	Error = Color3.fromRGB(255, 95, 95),
}

local BagrogiNotifier = {}
BagrogiNotifier.__index = BagrogiNotifier

local ScreenGui, Container, Scaler = nil, nil, nil
local Active = {}
local OrderCounter = 0

local function MakeInstance(ClassName, Properties, Children)
	local Inst = Instance.new(ClassName)
	local Parent = Properties.Parent
	Properties.Parent = nil

	for Property, Value in Properties do
		Inst[Property] = Value
	end
	for _, Child in Children or {} do
		Child.Parent = Inst
	end

	Inst.Parent = Parent
	return Inst
end

local function Corner(Radius)
	return MakeInstance("UICorner", { CornerRadius = Radius or UDim.new(0, 10) })
end

--// Responsive scaling + positioning
local function UpdateLayout()
	if not (ScreenGui and Container and Scaler) then
		return
	end

	local Anchor = GetAnchor()
	Container.AnchorPoint = Anchor
	Container.Position = UDim2.new(
		Anchor.X,
		Config.Margin * (1 - 2 * Anchor.X),
		Anchor.Y,
		Config.Margin * (1 - 2 * Anchor.Y)
	)
	Container.UIListLayout.VerticalAlignment = Anchor.Y == 0 and Enum.VerticalAlignment.Top
		or Enum.VerticalAlignment.Bottom

	local Viewport = ScreenGui.AbsoluteSize
	if Viewport.X <= 0 or Viewport.Y <= 0 then
		return
	end

	local Scale = math.clamp(math.min(Viewport.X / 1920, Viewport.Y / 1080), Config.MinScale, Config.MaxScale)
	Scaler.Scale = Scale

	-- Never wider than the screen (phones in portrait), never taller than the screen
	local Width = math.min(Config.Width, (Viewport.X - Config.Margin * 2) / Scale)
	local Height = (Viewport.Y - Config.Margin * 2) / Scale
	Container.Size = UDim2.fromOffset(Width, Height)
end

local function Init()
	if Container and Container.Parent then
		return
	end

	ScreenGui = GuiParent:FindFirstChild("BagrogiNotifications")
	if not ScreenGui then
		ScreenGui = MakeInstance("ScreenGui", {
			Name = "BagrogiNotifications",
			IgnoreGuiInset = true,
			ResetOnSpawn = false,
			DisplayOrder = 999,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			Parent = GuiParent,
		})

		MakeInstance("Frame", {
			Name = "Container",
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -Config.Margin, 1, -Config.Margin),
			Size = UDim2.fromOffset(Config.Width, 500),
			Parent = ScreenGui,
		}, {
			MakeInstance("UIScale", { Name = "Scaler" }),
			MakeInstance("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Bottom,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				Padding = UDim.new(0, 0), -- the gap lives inside each holder so it collapses smoothly
			}),
		})
	end

	Container = ScreenGui.Container
	Scaler = Container.Scaler

	ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateLayout)
	UpdateLayout()
end

local function MakeUi(Accent)
	local Fill = MakeInstance("Frame", {
		Name = "Fill",
		BackgroundColor3 = Accent,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
	}, { Corner(UDim.new(1, 0)) })

	local Track = MakeInstance("Frame", {
		Name = "Progress",
		BackgroundColor3 = Accent,
		BackgroundTransparency = 0.8,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 14, 1, -6),
		Size = UDim2.new(1, -28, 0, 3),
	}, { Corner(UDim.new(1, 0)), Fill })

	local Title = MakeInstance("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextColor3 = Theme.Title,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Size = UDim2.new(1, 0, 0, 18),
		LayoutOrder = 1,
		Text = "Title",
	})

	local Message = MakeInstance("TextLabel", {
		Name = "Message",
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 14,
		LineHeight = 1.1,
		TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true,
		RichText = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = 2,
		Text = "Message",
	})

	local Content = MakeInstance("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
	}, {
		MakeInstance("UIPadding", {
			PaddingLeft = UDim.new(0, 20),
			PaddingRight = UDim.new(0, 36),
			PaddingTop = UDim.new(0, 11),
			PaddingBottom = UDim.new(0, 16),
		}),
		MakeInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 3),
		}),
		Title,
		Message,
	})

	local AccentBar = MakeInstance("Frame", {
		Name = "Accent",
		BackgroundColor3 = Accent,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		Size = UDim2.new(0, 3, 1, -22),
	}, { Corner(UDim.new(1, 0)) })

	local Close = MakeInstance("TextButton", {
		Name = "Close",
		AutoButtonColor = false,
		BackgroundColor3 = Theme.Title,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -8, 0, 8),
		Size = UDim2.fromOffset(22, 22),
		Font = Enum.Font.GothamBold,
		TextSize = 18,
		TextColor3 = Theme.Muted,
		Text = "×",
	}, { Corner(UDim.new(1, 0)) })

	local Stroke = MakeInstance("UIStroke", {
		Color = Theme.Stroke,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})

	local Card = MakeInstance("TextButton", {
		Name = "Card",
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
	}, { Corner(), Stroke, Content, AccentBar, Close, Track })

	-- Newest notification always sits closest to the screen edge
	OrderCounter += 1
	local AtTop = GetAnchor().Y == 0
	Card.AnchorPoint = Vector2.new(0, AtTop and 0 or 1)
	Card.Position = UDim2.fromScale(0, AtTop and 0 or 1)
	Card.Rotation = Config.Rotation

	local Holder = MakeInstance("Frame", {
		Name = "NotifFrame",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = AtTop and -OrderCounter or OrderCounter,
	}, { Card })

	return {
		Holder = Holder,
		Card = Card,
		Stroke = Stroke,
		Title = Title,
		Message = Message,
		Accent = AccentBar,
		Close = Close,
		Track = Track,
		Fill = Fill,
	}
end

local function New(Data)
	assert(type(Data) == "table", "Notification data must be a table")
	assert(Data.Message, "Notification contains no message")
	Init()

	local self = setmetatable({}, BagrogiNotifier)
	self.Data = Data
	self.Accent = Data.Color or Accents[Data.Type or "Default"] or Accents.Default
	self.Gui = MakeUi(self.Accent)
	self.Connections = {}

	local Ui = self.Gui
	-- Every element that fades, with its resting transparency
	self.Fades = {
		{ Ui.Card, "BackgroundTransparency", 0.04 },
		{ Ui.Stroke, "Transparency", 0.2 },
		{ Ui.Title, "TextTransparency", 0 },
		{ Ui.Message, "TextTransparency", 0 },
		{ Ui.Accent, "BackgroundTransparency", 0 },
		{ Ui.Close, "TextTransparency", 0 },
		{ Ui.Track, "BackgroundTransparency", 0.8 },
		{ Ui.Fill, "BackgroundTransparency", 0 },
	}

	return self
end

function BagrogiNotifier:_SetAlpha(Alpha, Info)
	for _, Entry in self.Fades do
		local Inst, Property, Base = Entry[1], Entry[2], Entry[3]
		local Target = Base + (1 - Base) * Alpha
		if Info then
			TweenService:Create(Inst, Info, { [Property] = Target }):Play()
		else
			Inst[Property] = Target
		end
	end
end

function BagrogiNotifier:_TargetHeight()
	local Scale = Scaler and Scaler.Scale or 1
	return self.Gui.Card.AbsoluteSize.Y / Scale + Config.Gap
end

function BagrogiNotifier:_Connect(Signal, Callback)
	local Connection = Signal:Connect(Callback)
	table.insert(self.Connections, Connection)
	return Connection
end

function BagrogiNotifier:Send(Time)
	if self.Sent or self.Closing or not self.Gui then
		return self
	end
	self.Sent = true

	local Ui = self.Gui
	local Duration = Time or self.Data.Duration or Config.DefaultDuration
	local Timed = Duration > 0 and Duration ~= math.huge

	Ui.Title.Text = self.Data.Title or "Notification"
	Ui.Message.Text = tostring(self.Data.Message)
	Ui.Track.Visible = Timed

	-- Too many on screen? Drop the oldest
	if #Active >= Config.MaxVisible then
		Active[1]:Destroy()
	end
	table.insert(Active, self)

	-- Remember where the card rests, then start it hidden and offset
	self.RestPosition = Ui.Card.Position
	local Slide = GetSlideOffset()
	self.HiddenPosition = self.RestPosition + UDim2.fromOffset(Slide.X, Slide.Y)
	self.RestRotation = Config.Rotation
	self.HiddenRotation = Config.Rotation + Config.EnterRotation

	self:_SetAlpha(1)
	Ui.Card.Position = self.HiddenPosition
	Ui.Card.Rotation = self.HiddenRotation
	Ui.Holder.Parent = Container

	-- Keep the holder height in sync with the card (text wrap, screen resize, etc.)
	self:_Connect(Ui.Card:GetPropertyChangedSignal("AbsoluteSize"), function()
		if not self.Animating and not self.Closing then
			Ui.Holder.Size = UDim2.new(1, 0, 0, self:_TargetHeight())
		end
	end)

	-- Hover: highlight + pause the timer
	self:_Connect(Ui.Card.MouseEnter, function()
		self.Hovered = true
		TweenService:Create(Ui.Stroke, TweenInfo.new(0.15), { Color = self.Accent }):Play()
	end)
	self:_Connect(Ui.Card.MouseLeave, function()
		self.Hovered = false
		TweenService:Create(Ui.Stroke, TweenInfo.new(0.15), { Color = Theme.Stroke }):Play()
	end)
	self:_Connect(Ui.Close.MouseEnter, function()
		TweenService:Create(Ui.Close, TweenInfo.new(0.15), { TextColor3 = Theme.Title, BackgroundTransparency = 0.9 }):Play()
	end)
	self:_Connect(Ui.Close.MouseLeave, function()
		TweenService:Create(Ui.Close, TweenInfo.new(0.15), { TextColor3 = Theme.Muted, BackgroundTransparency = 1 }):Play()
	end)

	-- Click anywhere (or the ×) to dismiss
	self:_Connect(Ui.Card.Activated, function()
		self:Destroy()
	end)
	self:_Connect(Ui.Close.Activated, function()
		self:Destroy()
	end)

	PlaySound("UiPop")

	task.spawn(function()
		-- Wait one frame so AutomaticSize can measure the text
		RunService.Heartbeat:Wait()
		if self.Closing or not self.Gui then
			return
		end

		self.Animating = true
		local Grow = TweenService:Create(
			Ui.Holder,
			TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Size = UDim2.new(1, 0, 0, self:_TargetHeight()) }
		)
		Grow:Play()

		local Enter = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		TweenService:Create(Ui.Card, Enter, { Position = self.RestPosition, Rotation = self.RestRotation }):Play()
		self:_SetAlpha(0, Enter)

		Grow.Completed:Wait()
		self.Animating = false
		if self.Gui and not self.Closing then
			Ui.Holder.Size = UDim2.new(1, 0, 0, self:_TargetHeight())
		end
	end)

	-- Countdown (pauses while hovered)
	if Timed then
		local Remaining = Duration
		self:_Connect(RunService.Heartbeat, function(DeltaTime)
			if self.Hovered or self.Closing then
				return
			end
			Remaining -= DeltaTime
			Ui.Fill.Size = UDim2.fromScale(math.max(Remaining / Duration, 0), 1)
			if Remaining <= 0 then
				self:Destroy()
			end
		end)
	end

	return self
end

function BagrogiNotifier:Destroy()
	if self.Closing or not self.Gui then
		return
	end
	self.Closing = true

	local Index = table.find(Active, self)
	if Index then
		table.remove(Active, Index)
	end

	for _, Connection in self.Connections do
		Connection:Disconnect()
	end
	table.clear(self.Connections)

	local Ui = self.Gui
	local function Cleanup()
		Ui.Holder:Destroy()
		self.Gui = nil
	end

	if not self.Sent then
		Cleanup()
		return
	end

	PlaySound("UiPop2")
	Ui.Card.Interactable = false

	local Exit = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	self:_SetAlpha(1, Exit)
	local Slide = TweenService:Create(Ui.Card, Exit, { Position = self.HiddenPosition, Rotation = self.HiddenRotation })
	Slide:Play()

	Slide.Completed:Once(function()
		local Collapse = TweenService:Create(
			Ui.Holder,
			TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Size = UDim2.fromScale(1, 0) }
		)
		Collapse:Play()
		Collapse.Completed:Once(Cleanup)
	end)
end

-- Shortcut: Notifier.Notify({ Title = "Hi", Message = "Hello", Type = "Success" }, 5)
local function Notify(Data, Time)
	return New(Data):Send(Time)
end

return {
	Init = Init,
	New = New,
	Notify = Notify,
	Config = Config,
	Theme = Theme,
	Accents = Accents,
	Refresh = UpdateLayout, -- call after changing Config.Position at runtime
}

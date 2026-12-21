--[[
	rbimgui-2
	version 1.2
	by Singularity
        https://v3rmillion.net/member.php?action=profile&uid=947830
        Singularity#5490

    Modified by @dblockier
    switched to merriweather font
    follows a pink color theme
--]]

repeat
	task.wait()
until game:GetService("Players").LocalPlayer
if game:GetService("CoreGui"):FindFirstChild("BagrogiImGui") then
	game:GetService("CoreGui"):FindFirstChild("BagrogiImGui"):Destroy()
end
-- the previous run's input connections (they're on UserInputService, so destroying the gui doesn't end them)
if getgenv().BagrogiUiConnections then
	for _, connection in ipairs(getgenv().BagrogiUiConnections) do
		pcall(function()
			connection:Disconnect()
		end)
	end
end
getgenv().BagrogiUiConnections = {}

if getgenv().Connections and getgenv().Connections["ClearConnectionsFunction"] then
	getgenv().Connections["ClearConnectionsFunction"]()
end

do -- Load items
	local imgui2 = Instance.new("ScreenGui")
	local Presets = Instance.new("Frame")
	local Label = Instance.new("TextLabel")
	local TabButton = Instance.new("TextButton")
	local Folder = Instance.new("Frame")
	local Folder_2 = Instance.new("ImageLabel")
	local Expand = Instance.new("ImageButton")
	local Title = Instance.new("TextLabel")
	local Items = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")
	local Tab = Instance.new("Frame")
	local Items_2 = Instance.new("ScrollingFrame")
	local UIListLayout_2 = Instance.new("UIListLayout")
	local Padding = Instance.new("Frame")
	local Main = Instance.new("ImageLabel")
	local Frame = Instance.new("Frame")
	local Frame_2 = Instance.new("Frame")
	local Content = Instance.new("ImageLabel")
	local Frame_3 = Instance.new("Frame")
	local Message = Instance.new("ImageLabel")
	local Expand_2 = Instance.new("ImageButton")
	local Title_2 = Instance.new("TextLabel")
	local Shadow = Instance.new("ImageLabel")
	local Tabs = Instance.new("Frame")
	local Items_3 = Instance.new("Frame")
	local UIListLayout_3 = Instance.new("UIListLayout")
	local Frame_4 = Instance.new("Frame")
	local Layer = Instance.new("ImageLabel")
	local Dock = Instance.new("Frame")
	local UIListLayout_4 = Instance.new("UIListLayout")
	local Switch = Instance.new("Frame")
	local Button = Instance.new("TextButton")
	local ImageLabel = Instance.new("ImageLabel")
	local Layer_2 = Instance.new("ImageLabel")
	local Check = Instance.new("ImageLabel")
	local Text = Instance.new("TextLabel")
	local Slider = Instance.new("Frame")
	local Outer = Instance.new("ImageLabel")
	local Inner = Instance.new("ImageLabel")
	local Slider_2 = Instance.new("Frame")
	local Value = Instance.new("TextLabel")
	local Text_2 = Instance.new("TextLabel")
	local Button_2 = Instance.new("TextButton")
	local ImageLabel_2 = Instance.new("ImageLabel")
	local Layer_3 = Instance.new("ImageLabel")
	local Card = Instance.new("ImageLabel")
	local UIGradient = Instance.new("UIGradient")
	local ImageLabel_3 = Instance.new("ImageLabel")
	local Roundify = Instance.new("ImageLabel")
	local heading = Instance.new("TextLabel")
	local Frame_5 = Instance.new("ImageLabel")
	local SubHeading = Instance.new("TextLabel")
	local ColorPicker = Instance.new("Frame")
	local Button_3 = Instance.new("TextButton")
	local ImageLabel_4 = Instance.new("ImageLabel")
	local ImageLabel_5 = Instance.new("ImageLabel")
	local Layer_4 = Instance.new("ImageLabel")
	local Text_3 = Instance.new("TextLabel")
	local DropdownOption = Instance.new("TextButton")
	local ImageLabel_6 = Instance.new("ImageLabel")
	local DropdownWindow = Instance.new("ImageLabel")
	local Frame_6 = Instance.new("Frame")
	local Frame_7 = Instance.new("Frame")
	local Title_3 = Instance.new("TextLabel")
	local Shadow_2 = Instance.new("ImageLabel")
	local Layer_5 = Instance.new("ImageLabel")
	local Content_2 = Instance.new("ImageLabel")
	local Items_4 = Instance.new("ScrollingFrame")
	local UIListLayout_5 = Instance.new("UIListLayout")
	local Search = Instance.new("Frame")
	local Outer_2 = Instance.new("ImageLabel")
	local Inner_2 = Instance.new("ImageLabel")
	local ImageLabel_7 = Instance.new("ImageLabel")
	local TextBox = Instance.new("TextLabel")
	local Selected = Instance.new("TextLabel")
	local Expand_3 = Instance.new("ImageButton")
	local Cache = Instance.new("Frame")
	local ColorPickerWindow = Instance.new("ImageLabel")
	local Frame_8 = Instance.new("Frame")
	local Frame_9 = Instance.new("Frame")
	local Title_4 = Instance.new("TextLabel")
	local Shadow_3 = Instance.new("ImageLabel")
	local Layer_6 = Instance.new("ImageLabel")
	local Expand_4 = Instance.new("ImageButton")
	local Content_3 = Instance.new("ImageLabel")
	local Palette = Instance.new("ImageLabel")
	local Indicator = Instance.new("ImageLabel")
	local Saturation = Instance.new("ImageLabel")
	local Indicator_2 = Instance.new("Frame")
	local FinalColor = Instance.new("ImageLabel")
	local SaturationColor = Instance.new("ImageLabel")
	local PaletteColor = Instance.new("ImageLabel")
	local TextLabel = Instance.new("TextLabel")
	local Dropdown = Instance.new("Frame")
	local Outer_3 = Instance.new("ImageLabel")
	local Inner_3 = Instance.new("ImageButton")
	local ImageLabel_8 = Instance.new("ImageLabel")
	local Value_2 = Instance.new("TextLabel")
	local Text_4 = Instance.new("TextLabel")
	local Cache_2 = Instance.new("Frame")

	imgui2.Name = "BagrogiImGui"
	imgui2.Parent = game:GetService("CoreGui")

	Presets.Name = "Presets"
	Presets.Parent = imgui2
	Presets.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Presets.Size = UDim2.new(0, 100, 0, 100)
	Presets.Visible = false

	Label.Name = "Label"
	Label.Parent = Presets
	Label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Label.BackgroundTransparency = 1.000
	Label.Size = UDim2.new(0, 91, 0, 15)
	Label.Font = Enum.Font.Merriweather
	Label.Text = "Hello, World!"
	Label.TextColor3 = Color3.fromRGB(255, 255, 255)
	Label.TextSize = 14.000
	Label.TextXAlignment = Enum.TextXAlignment.Left

	TabButton.Name = "TabButton"
	TabButton.Parent = Presets
	TabButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabButton.BackgroundTransparency = 1.000
	TabButton.Size = UDim2.new(0, 32, 1, 0)
	TabButton.Font = Enum.Font.Merriweather
	TabButton.Text = "Menu"
	TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TabButton.TextSize = 16.000

	Folder.Name = "Folder"
	Folder.Parent = Presets
	Folder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Folder.BackgroundTransparency = 1.000
	Folder.ClipsDescendants = true
	Folder.Size = UDim2.new(1, 0, 0, 100)

	Folder_2.Name = "Folder"
	Folder_2.Parent = Folder
	Folder_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Folder_2.BackgroundTransparency = 1.000
	Folder_2.Size = UDim2.new(1, 0, 0, 20)
	Folder_2.Image = "rbxassetid://3570695787"
	Folder_2.ImageColor3 = Color3.fromRGB(41, 74, 122)
	Folder_2.ScaleType = Enum.ScaleType.Slice
	Folder_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Folder_2.SliceScale = 0.050

	Expand.Name = "Expand"
	Expand.Parent = Folder_2
	Expand.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Expand.BackgroundTransparency = 1.000
	Expand.Position = UDim2.new(0, 6, 0, 2)
	Expand.Size = UDim2.new(0, 16, 0, 16)
	Expand.ZIndex = 4
	Expand.Image = "rbxassetid://7671465363"

	Title.Name = "Title"
	Title.Parent = Folder_2
	Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Title.BackgroundTransparency = 1.000
	Title.Position = UDim2.new(0, 30, 0, 0)
	Title.Size = UDim2.new(1, -30, 1, 0)
	Title.Font = Enum.Font.Merriweather
	Title.Text = "Folder"
	Title.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title.TextSize = 14.000
	Title.TextXAlignment = Enum.TextXAlignment.Left

	Items.Name = "Items"
	Items.Parent = Folder
	Items.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Items.BackgroundTransparency = 1.000
	Items.Position = UDim2.new(0, 10, 0, 25)
	Items.Size = UDim2.new(1, -10, 1, -25)

	UIListLayout.Parent = Items
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)

	Tab.Name = "Tab"
	Tab.Parent = Presets
	Tab.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Tab.BackgroundTransparency = 1.000
	Tab.Position = UDim2.new(0, 0, 0, 30)
	Tab.Size = UDim2.new(1, 0, 1, -30)

	Items_2.Name = "Items"
	Items_2.Parent = Tab
	Items_2.Active = true
	Items_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Items_2.BackgroundTransparency = 1.000
	Items_2.BorderSizePixel = 0
	Items_2.Position = UDim2.new(0, 10, 0, 0)
	Items_2.Size = UDim2.new(1, -20, 1, 0)
	Items_2.CanvasSize = UDim2.new(0, 0, 0, 0)
	Items_2.ScrollBarThickness = 6

	UIListLayout_2.Parent = Items_2
	UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_2.Padding = UDim.new(0, 5)

	Padding.Name = "Padding"
	Padding.Parent = Items_2
	Padding.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Padding.BackgroundTransparency = 1.000

	Main.Name = "Main"
	Main.Parent = Presets
	Main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Main.BackgroundTransparency = 1.000
	Main.Position = UDim2.new(0.309293151, 0, 0.41276595, 0)
	Main.Size = UDim2.new(0, 300, 0, 22)
	Main.ZIndex = 4
	Main.Image = "rbxassetid://3570695787"
	Main.ImageColor3 = Color3.fromRGB(10, 10, 10)
	Main.ScaleType = Enum.ScaleType.Slice
	Main.SliceCenter = Rect.new(100, 100, 100, 100)
	Main.SliceScale = 0.050

	Frame.Parent = Main
	Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(0, 0, 1, -10)
	Frame.Size = UDim2.new(1, 0, 0, 10)
	Frame.ZIndex = 4

	Frame_2.Parent = Frame
	Frame_2.BackgroundColor3 = Color3.fromRGB(59, 59, 68)
	Frame_2.BorderSizePixel = 0
	Frame_2.Position = UDim2.new(0, 0, 1, 0)
	Frame_2.Size = UDim2.new(1, 0, 0, 2)
	Frame_2.ZIndex = 2

	Content.Name = "Content"
	Content.Parent = Main
	Content.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Content.BackgroundTransparency = 1.000
	Content.ClipsDescendants = true
	Content.Position = UDim2.new(0, 0, 1, 0)
	Content.Size = UDim2.new(1, 0, 0, 200)
	Content.Image = "rbxassetid://3570695787"
	Content.ImageColor3 = Color3.fromRGB(54, 36, 52)
	Content.ScaleType = Enum.ScaleType.Slice
	Content.SliceCenter = Rect.new(100, 100, 100, 100)
	Content.SliceScale = 0.050

	Frame_3.Parent = Content
	Frame_3.BackgroundColor3 = Color3.fromRGB(54, 36, 52)
	Frame_3.BorderSizePixel = 0
	Frame_3.Size = UDim2.new(1, 0, 0, 10)

	Message.Name = "Message"
	Message.Parent = Content
	Message.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Message.BackgroundTransparency = 1.000
	Message.Position = UDim2.new(0, 0, 0, -22)
	Message.Size = UDim2.new(1, 0, 1, 22)
	Message.ZIndex = 3
	Message.Image = "rbxassetid://3570695787"
	Message.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Message.ImageTransparency = 1.000
	Message.ScaleType = Enum.ScaleType.Slice
	Message.SliceCenter = Rect.new(100, 100, 100, 100)
	Message.SliceScale = 0.050

	Expand_2.Name = "Expand"
	Expand_2.Parent = Main
	Expand_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Expand_2.BackgroundTransparency = 1.000
	Expand_2.Position = UDim2.new(0, 6, 0, 2)
	Expand_2.Rotation = 90.000
	Expand_2.Size = UDim2.new(0, 18, 0, 18)
	Expand_2.ZIndex = 4
	Expand_2.Image = "rbxassetid://7671465363"

	Title_2.Name = "Title"
	Title_2.Parent = Main
	Title_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Title_2.BackgroundTransparency = 1.000
	Title_2.Position = UDim2.new(0, 30, 0, 0)
	Title_2.Size = UDim2.new(1, -30, 1, 0)
	Title_2.ZIndex = 4
	Title_2.Font = Enum.Font.Merriweather
	Title_2.Text = "ImGui Demo"
	Title_2.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title_2.TextSize = 16.000
	Title_2.TextWrapped = true
	Title_2.TextXAlignment = Enum.TextXAlignment.Left

	Shadow.Name = "Shadow"
	Shadow.Parent = Main
	Shadow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Shadow.BackgroundTransparency = 1.000
	Shadow.Position = UDim2.new(0, 10, 0, 10)
	Shadow.Size = UDim2.new(1, 0, 10.090909, 0)
	Shadow.ZIndex = 0
	Shadow.Image = "rbxassetid://3570695787"
	Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Shadow.ImageTransparency = 0.500
	Shadow.ScaleType = Enum.ScaleType.Slice
	Shadow.SliceCenter = Rect.new(100, 100, 100, 100)
	Shadow.SliceScale = 0.050

	Tabs.Name = "Tabs"
	Tabs.Parent = Main
	Tabs.BackgroundColor3 = Color3.fromRGB(90, 50, 80)
	Tabs.BorderSizePixel = 0
	Tabs.ClipsDescendants = true
	Tabs.Position = UDim2.new(0, 0, 1, 2)
	Tabs.Size = UDim2.new(1, 0, 0, 28)

	Items_3.Name = "Items"
	Items_3.Parent = Tabs
	Items_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Items_3.BackgroundTransparency = 1.000
	Items_3.Position = UDim2.new(0, 15, 0, 0)
	Items_3.Size = UDim2.new(1, -15, 1, -2)

	UIListLayout_3.Parent = Items_3
	UIListLayout_3.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_3.Padding = UDim.new(0, 15)

	Frame_4.Parent = Tabs
	Frame_4.BackgroundColor3 = Color3.fromRGB(78, 37, 46)
	Frame_4.BorderSizePixel = 0
	Frame_4.Position = UDim2.new(0, 0, 1, -2)
	Frame_4.Size = UDim2.new(1, 0, 0, 2)
	Frame_4.ZIndex = 2

	Layer.Name = "Layer"
	Layer.Parent = Main
	Layer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer.BackgroundTransparency = 1.000
	Layer.Position = UDim2.new(0, 2, 0, 2)
	Layer.Size = UDim2.new(1, 0, 10.090909, 0)
	Layer.ZIndex = 0
	Layer.Image = "rbxassetid://3570695787"
	Layer.ImageColor3 = Color3.fromRGB(10, 10, 11)
	Layer.ScaleType = Enum.ScaleType.Slice
	Layer.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer.SliceScale = 0.050

	Dock.Name = "Dock"
	Dock.Parent = Presets
	Dock.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Dock.BackgroundTransparency = 1.000
	Dock.ClipsDescendants = true
	Dock.Size = UDim2.new(1, 0, 0, 22)

	UIListLayout_4.Parent = Dock
	UIListLayout_4.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout_4.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_4.Padding = UDim.new(0, 5)

	Switch.Name = "Switch"
	Switch.Parent = Presets
	Switch.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Switch.BackgroundTransparency = 1.000
	Switch.Size = UDim2.new(0, 70, 0, 20)

	Button.Name = "Button"
	Button.Parent = Switch
	Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Button.BackgroundTransparency = 1.000
	Button.BorderSizePixel = 0
	Button.Size = UDim2.new(0, 20, 0, 20)
	Button.ZIndex = 3
	Button.Font = Enum.Font.Merriweather
	Button.Text = ""
	Button.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button.TextSize = 14.000

	ImageLabel.Parent = Button
	ImageLabel.Active = true
	ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel.BackgroundTransparency = 1.000
	ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.Selectable = true
	ImageLabel.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel.ZIndex = 2
	ImageLabel.Image = "rbxassetid://3570695787"
	ImageLabel.ImageColor3 = Color3.fromRGB(41, 74, 122)
	ImageLabel.ScaleType = Enum.ScaleType.Slice
	ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
	ImageLabel.SliceScale = 0.050

	Layer_2.Name = "Layer"
	Layer_2.Parent = Button
	Layer_2.Active = true
	Layer_2.AnchorPoint = Vector2.new(0.5, 0.5)
	Layer_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer_2.BackgroundTransparency = 1.000
	Layer_2.Position = UDim2.new(0.5, 2, 0.5, 2)
	Layer_2.Selectable = true
	Layer_2.Size = UDim2.new(1, 0, 1, 0)
	Layer_2.Image = "rbxassetid://3570695787"
	Layer_2.ImageColor3 = Color3.fromRGB(21, 38, 63)
	Layer_2.ScaleType = Enum.ScaleType.Slice
	Layer_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer_2.SliceScale = 0.050

	Check.Name = "Check"
	Check.Parent = Button
	Check.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Check.BackgroundTransparency = 1.000
	Check.Position = UDim2.new(0, 3, 0, 3)
	Check.Size = UDim2.new(1, -6, 1, -6)
	Check.ZIndex = 2
	Check.Image = "rbxassetid://7710220183"

	Text.Name = "Text"
	Text.Parent = Switch
	Text.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text.BackgroundTransparency = 1.000
	Text.Position = UDim2.new(0, 28, 0, 0)
	Text.Size = UDim2.new(0, 42, 1, 0)
	Text.Font = Enum.Font.Merriweather
	Text.Text = "Switch"
	Text.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text.TextSize = 14.000
	Text.TextXAlignment = Enum.TextXAlignment.Left

	Slider.Name = "Slider"
	Slider.Parent = Presets
	Slider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Slider.BackgroundTransparency = 1.000
	Slider.Size = UDim2.new(0, 150, 0, 20)

	Outer.Name = "Outer"
	Outer.Parent = Slider
	Outer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Outer.BackgroundTransparency = 1.000
	Outer.Size = UDim2.new(0, 150, 1, 0)
	Outer.Image = "rbxassetid://3570695787"
	Outer.ImageColor3 = Color3.fromRGB(59, 59, 68)
	Outer.ScaleType = Enum.ScaleType.Slice
	Outer.SliceCenter = Rect.new(100, 100, 100, 100)
	Outer.SliceScale = 0.050

	Inner.Name = "Inner"
	Inner.Parent = Outer
	Inner.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Inner.BackgroundTransparency = 1.000
	Inner.Position = UDim2.new(0, 2, 0, 2)
	Inner.Size = UDim2.new(1, -4, 1, -4)
	Inner.Image = "rbxassetid://3570695787"
	Inner.ImageColor3 = Color3.fromRGB(124, 53, 70)
	Inner.ScaleType = Enum.ScaleType.Slice
	Inner.SliceCenter = Rect.new(100, 100, 100, 100)
	Inner.SliceScale = 0.050

	Slider_2.Name = "Slider"
	Slider_2.Parent = Inner
	Slider_2.BackgroundColor3 = Color3.fromRGB(49, 88, 146)
	Slider_2.BorderSizePixel = 0
	Slider_2.Position = UDim2.new(0, 10, 0, 0)
	Slider_2.Size = UDim2.new(0, 5, 1, 0)

	Value.Name = "Value"
	Value.Parent = Inner
	Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Value.BackgroundTransparency = 1.000
	Value.Size = UDim2.new(1, 0, 1, 0)
	Value.Font = Enum.Font.Merriweather
	Value.Text = "6.00"
	Value.TextColor3 = Color3.fromRGB(255, 255, 255)
	Value.TextSize = 14.000

	Text_2.Name = "Text"
	Text_2.Parent = Slider
	Text_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text_2.BackgroundTransparency = 1.000
	Text_2.Position = UDim2.new(0, 158, 0, 0)
	Text_2.Size = UDim2.new(0, 42, 1, 0)
	Text_2.Font = Enum.Font.Merriweather
	Text_2.Text = "Slider"
	Text_2.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text_2.TextSize = 14.000
	Text_2.TextXAlignment = Enum.TextXAlignment.Left

	Button_2.Name = "Button"
	Button_2.Parent = Presets
	Button_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Button_2.BackgroundTransparency = 1.000
	Button_2.BorderSizePixel = 0
	Button_2.Size = UDim2.new(0, 72, 0, 20)
	Button_2.ZIndex = 3
	Button_2.Font = Enum.Font.Merriweather
	Button_2.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button_2.TextSize = 14.000

	ImageLabel_2.Parent = Button_2
	ImageLabel_2.Active = true
	ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_2.BackgroundTransparency = 1.000
	ImageLabel_2.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel_2.Selectable = true
	ImageLabel_2.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel_2.ZIndex = 2
	ImageLabel_2.Image = "rbxassetid://3570695787"
	ImageLabel_2.ImageColor3 = Color3.fromRGB(41, 74, 122)
	ImageLabel_2.ScaleType = Enum.ScaleType.Slice
	ImageLabel_2.SliceCenter = Rect.new(100, 100, 100, 100)
	ImageLabel_2.SliceScale = 0.050

	Layer_3.Name = "Layer"
	Layer_3.Parent = Button_2
	Layer_3.Active = true
	Layer_3.AnchorPoint = Vector2.new(0.5, 0.5)
	Layer_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer_3.BackgroundTransparency = 1.000
	Layer_3.Position = UDim2.new(0.5, 2, 0.5, 2)
	Layer_3.Selectable = true
	Layer_3.Size = UDim2.new(1, 0, 1, 0)
	Layer_3.Image = "rbxassetid://3570695787"
	Layer_3.ImageColor3 = Color3.fromRGB(21, 38, 63)
	Layer_3.ScaleType = Enum.ScaleType.Slice
	Layer_3.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer_3.SliceScale = 0.050

	Card.Name = "Card"
	Card.Parent = Presets
	Card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Card.BackgroundTransparency = 1.000
	Card.Size = UDim2.new(1, 0, 0, 100)
	Card.Image = "rbxassetid://3570695787"
	Card.ScaleType = Enum.ScaleType.Slice
	Card.SliceCenter = Rect.new(100, 100, 100, 100)
	Card.SliceScale = 0.120

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(0, 129, 167)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 160, 168)),
	})
	UIGradient.Rotation = 30
	UIGradient.Parent = Card

	ImageLabel_3.Parent = Card
	ImageLabel_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_3.BorderSizePixel = 0
	ImageLabel_3.Position = UDim2.new(0, 24, 0, 24)
	ImageLabel_3.Size = UDim2.new(0, 52, 1, -48)
	ImageLabel_3.ZIndex = 3
	ImageLabel_3.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"

	Roundify.Name = "Roundify"
	Roundify.Parent = ImageLabel_3
	Roundify.AnchorPoint = Vector2.new(0.5, 0.5)
	Roundify.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Roundify.BackgroundTransparency = 1.000
	Roundify.Position = UDim2.new(0.5, 0, 0.5, 0)
	Roundify.Size = UDim2.new(1, 24, 1, 24)
	Roundify.ZIndex = 3
	Roundify.Image = "rbxassetid://3570695787"
	Roundify.ImageColor3 = Color3.fromRGB(200, 200, 200)
	Roundify.ScaleType = Enum.ScaleType.Slice
	Roundify.SliceCenter = Rect.new(100, 100, 100, 100)
	Roundify.SliceScale = 0.120

	heading.Name = "heading"
	heading.Parent = Card
	heading.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	heading.BackgroundTransparency = 1.000
	heading.Position = UDim2.new(0, 100, 0, 24)
	heading.Size = UDim2.new(1, -100, 0, 50)
	heading.ZIndex = 3
	heading.Font = Enum.Font.Merriweather
	heading.Text = "welcome, singularity"
	heading.TextColor3 = Color3.fromRGB(255, 255, 255)
	heading.TextSize = 14.000
	heading.TextXAlignment = Enum.TextXAlignment.Left
	heading.TextYAlignment = Enum.TextYAlignment.Top

	Frame_5.Name = "Frame"
	Frame_5.Parent = Card
	Frame_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame_5.BackgroundTransparency = 1.000
	Frame_5.Size = UDim2.new(1, 0, 1, 0)
	Frame_5.ZIndex = 2
	Frame_5.Image = "rbxassetid://3570695787"
	Frame_5.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Frame_5.ImageTransparency = 0.500
	Frame_5.ScaleType = Enum.ScaleType.Slice
	Frame_5.SliceCenter = Rect.new(100, 100, 100, 100)
	Frame_5.SliceScale = 0.120

	SubHeading.Name = "SubHeading"
	SubHeading.Parent = Card
	SubHeading.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SubHeading.BackgroundTransparency = 1.000
	SubHeading.Position = UDim2.new(0, 100, 0, 44)
	SubHeading.Size = UDim2.new(1, -100, 0, 50)
	SubHeading.ZIndex = 3
	SubHeading.Font = Enum.Font.Merriweather
	SubHeading.Text = "subheading"
	SubHeading.TextColor3 = Color3.fromRGB(255, 255, 255)
	SubHeading.TextSize = 14.000
	SubHeading.TextXAlignment = Enum.TextXAlignment.Left
	SubHeading.TextYAlignment = Enum.TextYAlignment.Top

	ColorPicker.Name = "ColorPicker"
	ColorPicker.Parent = Presets
	ColorPicker.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorPicker.BackgroundTransparency = 1.000
	ColorPicker.Size = UDim2.new(0, 112, 0, 20)

	Button_3.Name = "Button"
	Button_3.Parent = ColorPicker
	Button_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Button_3.BackgroundTransparency = 1.000
	Button_3.BorderSizePixel = 0
	Button_3.Size = UDim2.new(0, 20, 0, 20)
	Button_3.ZIndex = 3
	Button_3.Font = Enum.Font.Merriweather
	Button_3.Text = ""
	Button_3.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button_3.TextSize = 14.000

	ImageLabel_4.Parent = Button_3
	ImageLabel_4.Active = true
	ImageLabel_4.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_4.BackgroundTransparency = 1.000
	ImageLabel_4.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel_4.Selectable = true
	ImageLabel_4.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel_4.ZIndex = 2
	ImageLabel_4.Image = "rbxassetid://3570695787"
	ImageLabel_4.ImageColor3 = Color3.fromRGB(255, 0, 0)
	ImageLabel_4.ScaleType = Enum.ScaleType.Slice
	ImageLabel_4.SliceCenter = Rect.new(100, 100, 100, 100)
	ImageLabel_4.SliceScale = 0.050

	ImageLabel_5.Parent = ImageLabel_4
	ImageLabel_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_5.BackgroundTransparency = 1.000
	ImageLabel_5.Position = UDim2.new(0, 4, 0, 4)
	ImageLabel_5.Size = UDim2.new(1, -8, 1, -8)
	ImageLabel_5.ZIndex = 2
	ImageLabel_5.Image = "rbxassetid://11144378537"

	Layer_4.Name = "Layer"
	Layer_4.Parent = Button_3
	Layer_4.Active = true
	Layer_4.AnchorPoint = Vector2.new(0.5, 0.5)
	Layer_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer_4.BackgroundTransparency = 1.000
	Layer_4.Position = UDim2.new(0.5, 2, 0.5, 2)
	Layer_4.Selectable = true
	Layer_4.Size = UDim2.new(1, 0, 1, 0)
	Layer_4.Image = "rbxassetid://3570695787"
	Layer_4.ImageColor3 = Color3.fromRGB(127, 0, 0)
	Layer_4.ScaleType = Enum.ScaleType.Slice
	Layer_4.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer_4.SliceScale = 0.050

	Text_3.Name = "Text"
	Text_3.Parent = ColorPicker
	Text_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text_3.BackgroundTransparency = 1.000
	Text_3.Position = UDim2.new(0, 28, 0, 0)
	Text_3.Size = UDim2.new(0, 84, 1, 0)
	Text_3.Font = Enum.Font.Merriweather
	Text_3.Text = "Color Picker"
	Text_3.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text_3.TextSize = 14.000
	Text_3.TextXAlignment = Enum.TextXAlignment.Left

	DropdownOption.Name = "DropdownOption"
	DropdownOption.Parent = Presets
	DropdownOption.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	DropdownOption.BackgroundTransparency = 1.000
	DropdownOption.BorderSizePixel = 0
	DropdownOption.Size = UDim2.new(1, 0, 0, 20)
	DropdownOption.ZIndex = 3
	DropdownOption.Font = Enum.Font.Merriweather
	DropdownOption.Text = "  Option"
	DropdownOption.TextColor3 = Color3.fromRGB(255, 255, 255)
	DropdownOption.TextSize = 14.000
	DropdownOption.TextXAlignment = Enum.TextXAlignment.Left

	ImageLabel_6.Parent = DropdownOption
	ImageLabel_6.Active = true
	ImageLabel_6.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_6.BackgroundTransparency = 1.000
	ImageLabel_6.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel_6.Selectable = true
	ImageLabel_6.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel_6.ZIndex = 2
	ImageLabel_6.Image = "rbxassetid://3570695787"
	ImageLabel_6.ImageColor3 = Color3.fromRGB(42, 44, 46)
	ImageLabel_6.ScaleType = Enum.ScaleType.Slice
	ImageLabel_6.SliceCenter = Rect.new(100, 100, 100, 100)
	ImageLabel_6.SliceScale = 0.050

	DropdownWindow.Name = "DropdownWindow"
	DropdownWindow.Parent = Presets
	DropdownWindow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	DropdownWindow.BackgroundTransparency = 1.000
	DropdownWindow.Position = UDim2.new(0.496228397, 0, 0.411765426, 0)
	DropdownWindow.Size = UDim2.new(0, 200, 0, 22)
	DropdownWindow.ZIndex = 4
	DropdownWindow.Image = "rbxassetid://3570695787"
	DropdownWindow.ImageColor3 = Color3.fromRGB(255, 133, 162)
	DropdownWindow.ScaleType = Enum.ScaleType.Slice
	DropdownWindow.SliceCenter = Rect.new(100, 100, 100, 100)
	DropdownWindow.SliceScale = 0.050

	Frame_6.Parent = DropdownWindow
	Frame_6.BackgroundColor3 = Color3.fromRGB(255, 133, 162)
	Frame_6.BorderSizePixel = 0
	Frame_6.Position = UDim2.new(0, 0, 1, -10)
	Frame_6.Size = UDim2.new(1, 0, 0, 10)
	Frame_6.ZIndex = 4

	Frame_7.Parent = Frame_6
	Frame_7.BackgroundColor3 = Color3.fromRGB(59, 59, 68)
	Frame_7.BorderSizePixel = 0
	Frame_7.Position = UDim2.new(0, 0, 1, 0)
	Frame_7.Size = UDim2.new(1, 0, 0, 2)
	Frame_7.ZIndex = 2

	Title_3.Name = "Title"
	Title_3.Parent = DropdownWindow
	Title_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Title_3.BackgroundTransparency = 1.000
	Title_3.Position = UDim2.new(0, 30, 0, 0)
	Title_3.Size = UDim2.new(1, -30, 1, 0)
	Title_3.ZIndex = 4
	Title_3.Font = Enum.Font.Merriweather
	Title_3.Text = "Dropdown"
	Title_3.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title_3.TextSize = 16.000
	Title_3.TextWrapped = true
	Title_3.TextXAlignment = Enum.TextXAlignment.Left

	Shadow_2.Name = "Shadow"
	Shadow_2.Parent = DropdownWindow
	Shadow_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Shadow_2.BackgroundTransparency = 1.000
	Shadow_2.Position = UDim2.new(0, 10, 0, 10)
	Shadow_2.Size = UDim2.new(1, 0, 8.72700024, 10)
	Shadow_2.ZIndex = 0
	Shadow_2.Image = "rbxassetid://3570695787"
	Shadow_2.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Shadow_2.ImageTransparency = 0.500
	Shadow_2.ScaleType = Enum.ScaleType.Slice
	Shadow_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Shadow_2.SliceScale = 0.050

	Layer_5.Name = "Layer"
	Layer_5.Parent = DropdownWindow
	Layer_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer_5.BackgroundTransparency = 1.000
	Layer_5.Position = UDim2.new(0, 2, 0, 2)
	Layer_5.Size = UDim2.new(1, 0, 9, 2)
	Layer_5.ZIndex = 0
	Layer_5.Image = "rbxassetid://3570695787"
	Layer_5.ImageColor3 = Color3.fromRGB(10, 10, 11)
	Layer_5.ScaleType = Enum.ScaleType.Slice
	Layer_5.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer_5.SliceScale = 0.050

	Content_2.Name = "Content"
	Content_2.Parent = DropdownWindow
	Content_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Content_2.BackgroundTransparency = 1.000
	Content_2.ClipsDescendants = true
	Content_2.Position = UDim2.new(0, 0, 1, 0)
	Content_2.Size = UDim2.new(1, 0, 0, 178)
	Content_2.Image = "rbxassetid://3570695787"
	Content_2.ImageColor3 = Color3.fromRGB(54, 36, 52)
	Content_2.ScaleType = Enum.ScaleType.Slice
	Content_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Content_2.SliceScale = 0.050

	Items_4.Name = "Items"
	Items_4.Parent = Content_2
	Items_4.Active = true
	Items_4.BackgroundColor3 = Color3.fromRGB(54, 36, 52)
	Items_4.BorderSizePixel = 0
	Items_4.Position = UDim2.new(0, 10, 0, 30)
	Items_4.Size = UDim2.new(1, -20, 1, -60)
	Items_4.CanvasSize = UDim2.new(0, 0, 0, 0)
	Items_4.ScrollBarThickness = 6
	Items_4.ScrollBarImageColor3 = Color3.fromRGB(255, 133, 162)

	UIListLayout_5.Parent = Items_4
	UIListLayout_5.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_5.Padding = UDim.new(0, 2)

	Search.Name = "Search"
	Search.Parent = Content_2
	Search.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Search.BackgroundTransparency = 1.000
	Search.Position = UDim2.new(0, 5, 0, 6)
	Search.Size = UDim2.new(1, -10, 0, 20)

	Outer_2.Name = "Outer"
	Outer_2.Parent = Search
	Outer_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Outer_2.BackgroundTransparency = 1.000
	Outer_2.Size = UDim2.new(1, 0, 1, 0)
	Outer_2.Image = "rbxassetid://3570695787"
	Outer_2.ImageColor3 = Color3.fromRGB(97, 59, 80)
	Outer_2.ScaleType = Enum.ScaleType.Slice
	Outer_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Outer_2.SliceScale = 0.050

	Inner_2.Name = "Inner"
	Inner_2.Parent = Outer_2
	Inner_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Inner_2.BackgroundTransparency = 1.000
	Inner_2.Position = UDim2.new(0, 2, 0, 2)
	Inner_2.Size = UDim2.new(1, -4, 1, -4)
	Inner_2.Image = "rbxassetid://3570695787"
	Inner_2.ImageColor3 = Color3.fromRGB(124, 53, 70)
	Inner_2.ScaleType = Enum.ScaleType.Slice
	Inner_2.SliceCenter = Rect.new(100, 100, 100, 100)
	Inner_2.SliceScale = 0.050

	ImageLabel_7.Parent = Inner_2
	ImageLabel_7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_7.BackgroundTransparency = 1.000
	ImageLabel_7.Position = UDim2.new(0, 5, 1, -16)
	ImageLabel_7.Size = UDim2.new(0, 16, 0, 16)
	ImageLabel_7.Image = "rbxassetid://11146003594"

	TextBox.Name = "TextBox"
	TextBox.Parent = Inner_2
	TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextBox.BackgroundTransparency = 1.000
	TextBox.Position = UDim2.new(0, 30, 0, 0)
	TextBox.Size = UDim2.new(1, -30, 1, 0)
	TextBox.Font = Enum.Font.Merriweather
	TextBox.Text = "Search ..."
	TextBox.TextColor3 = Color3.fromRGB(178, 178, 178)
	TextBox.TextSize = 14.000
	TextBox.TextXAlignment = Enum.TextXAlignment.Left

	Selected.Name = "Selected"
	Selected.Parent = Content_2
	Selected.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Selected.BackgroundTransparency = 1.000
	Selected.Position = UDim2.new(0, 10, 1, -30)
	Selected.Size = UDim2.new(1, -10, 0, 30)
	Selected.Font = Enum.Font.Merriweather
	Selected.Text = "Selected: [...]"
	Selected.TextColor3 = Color3.fromRGB(178, 178, 178)
	Selected.TextSize = 12.000
	Selected.TextXAlignment = Enum.TextXAlignment.Left

	Expand_3.Name = "Expand"
	Expand_3.Parent = DropdownWindow
	Expand_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Expand_3.BackgroundTransparency = 1.000
	Expand_3.Position = UDim2.new(0, 6, 0, 2)
	Expand_3.Rotation = 90.000
	Expand_3.Size = UDim2.new(0, 18, 0, 18)
	Expand_3.ZIndex = 4
	Expand_3.Image = "rbxassetid://7671465363"

	Cache.Name = "Cache"
	Cache.Parent = DropdownWindow
	Cache.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Cache.Size = UDim2.new(0, 100, 0, 100)
	Cache.Visible = false

	ColorPickerWindow.Name = "ColorPickerWindow"
	ColorPickerWindow.Parent = Presets
	ColorPickerWindow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorPickerWindow.BackgroundTransparency = 1.000
	ColorPickerWindow.Position = UDim2.new(0.712284446, 0, 0.110530853, 0)
	ColorPickerWindow.Size = UDim2.new(0, 200, 0, 22)
	ColorPickerWindow.ZIndex = 4
	ColorPickerWindow.Image = "rbxassetid://3570695787"
	ColorPickerWindow.ImageColor3 = Color3.fromRGB(10, 10, 10)
	ColorPickerWindow.ScaleType = Enum.ScaleType.Slice
	ColorPickerWindow.SliceCenter = Rect.new(100, 100, 100, 100)
	ColorPickerWindow.SliceScale = 0.050

	Frame_8.Parent = ColorPickerWindow
	Frame_8.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	Frame_8.BorderSizePixel = 0
	Frame_8.Position = UDim2.new(0, 0, 1, -10)
	Frame_8.Size = UDim2.new(1, 0, 0, 10)
	Frame_8.ZIndex = 4

	Frame_9.Parent = Frame_8
	Frame_9.BackgroundColor3 = Color3.fromRGB(59, 59, 68)
	Frame_9.BorderSizePixel = 0
	Frame_9.Position = UDim2.new(0, 0, 1, 0)
	Frame_9.Size = UDim2.new(1, 0, 0, 2)
	Frame_9.ZIndex = 2

	Title_4.Name = "Title"
	Title_4.Parent = ColorPickerWindow
	Title_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Title_4.BackgroundTransparency = 1.000
	Title_4.Position = UDim2.new(0, 30, 0, 0)
	Title_4.Size = UDim2.new(1, -30, 1, 0)
	Title_4.ZIndex = 4
	Title_4.Font = Enum.Font.Merriweather
	Title_4.Text = "Color Picker"
	Title_4.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title_4.TextSize = 16.000
	Title_4.TextWrapped = true
	Title_4.TextXAlignment = Enum.TextXAlignment.Left

	Shadow_3.Name = "Shadow"
	Shadow_3.Parent = ColorPickerWindow
	Shadow_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Shadow_3.BackgroundTransparency = 1.000
	Shadow_3.Position = UDim2.new(0, 10, 0, 10)
	Shadow_3.Size = UDim2.new(1, 0, 8.72700024, 10)
	Shadow_3.ZIndex = 0
	Shadow_3.Image = "rbxassetid://3570695787"
	Shadow_3.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Shadow_3.ImageTransparency = 0.500
	Shadow_3.ScaleType = Enum.ScaleType.Slice
	Shadow_3.SliceCenter = Rect.new(100, 100, 100, 100)
	Shadow_3.SliceScale = 0.050

	Layer_6.Name = "Layer"
	Layer_6.Parent = ColorPickerWindow
	Layer_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Layer_6.BackgroundTransparency = 1.000
	Layer_6.Position = UDim2.new(0, 2, 0, 2)
	Layer_6.Size = UDim2.new(1, 0, 9, 2)
	Layer_6.ZIndex = 0
	Layer_6.Image = "rbxassetid://3570695787"
	Layer_6.ImageColor3 = Color3.fromRGB(10, 10, 11)
	Layer_6.ScaleType = Enum.ScaleType.Slice
	Layer_6.SliceCenter = Rect.new(100, 100, 100, 100)
	Layer_6.SliceScale = 0.050

	Expand_4.Name = "Expand"
	Expand_4.Parent = ColorPickerWindow
	Expand_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Expand_4.BackgroundTransparency = 1.000
	Expand_4.Position = UDim2.new(0, 6, 0, 2)
	Expand_4.Rotation = 90.000
	Expand_4.Size = UDim2.new(0, 18, 0, 18)
	Expand_4.ZIndex = 4
	Expand_4.Image = "rbxassetid://7671465363"

	Content_3.Name = "Content"
	Content_3.Parent = ColorPickerWindow
	Content_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Content_3.BackgroundTransparency = 1.000
	Content_3.ClipsDescendants = true
	Content_3.Position = UDim2.new(0, 0, 1, 0)
	Content_3.Size = UDim2.new(1, 0, 0, 178)
	Content_3.Image = "rbxassetid://3570695787"
	Content_3.ImageColor3 = Color3.fromRGB(54, 36, 52)
	Content_3.ScaleType = Enum.ScaleType.Slice
	Content_3.SliceCenter = Rect.new(100, 100, 100, 100)
	Content_3.SliceScale = 0.050

	Palette.Name = "Palette"
	Palette.Parent = Content_3
	Palette.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Palette.BackgroundTransparency = 1.000
	Palette.Position = UDim2.new(0, 10, 0, 10)
	Palette.Size = UDim2.new(1, -45, 1, -45)
	Palette.Image = "rbxassetid://698052001"

	Indicator.Name = "Indicator"
	Indicator.Parent = Palette
	Indicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Indicator.BackgroundTransparency = 1.000
	Indicator.Size = UDim2.new(0, 5, 0, 5)
	Indicator.Image = "rbxassetid://2851926732"

	Saturation.Name = "Saturation"
	Saturation.Parent = Content_3
	Saturation.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Saturation.BackgroundTransparency = 1.000
	Saturation.Position = UDim2.new(1, -25, 0, 10)
	Saturation.Size = UDim2.new(0, 15, 1, -45)
	Saturation.Image = "rbxassetid://3641079629"

	Indicator_2.Name = "Indicator"
	Indicator_2.Parent = Saturation
	Indicator_2.BackgroundColor3 = Color3.fromRGB(49, 88, 146)
	Indicator_2.BorderSizePixel = 0
	Indicator_2.Size = UDim2.new(1, 0, 0, 2)

	FinalColor.Name = "FinalColor"
	FinalColor.Parent = Content_3
	FinalColor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	FinalColor.BackgroundTransparency = 1.000
	FinalColor.Position = UDim2.new(1, -25, 1, -25)
	FinalColor.Size = UDim2.new(0, 15, 0, 15)
	FinalColor.Image = "rbxassetid://3570695787"
	FinalColor.ScaleType = Enum.ScaleType.Slice
	FinalColor.SliceCenter = Rect.new(100, 100, 100, 100)
	FinalColor.SliceScale = 0.800

	SaturationColor.Name = "SaturationColor"
	SaturationColor.Parent = Content_3
	SaturationColor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SaturationColor.BackgroundTransparency = 1.000
	SaturationColor.Position = UDim2.new(1, -50, 1, -25)
	SaturationColor.Size = UDim2.new(0, 15, 0, 15)
	SaturationColor.Image = "rbxassetid://3570695787"
	SaturationColor.ScaleType = Enum.ScaleType.Slice
	SaturationColor.SliceCenter = Rect.new(100, 100, 100, 100)
	SaturationColor.SliceScale = 0.800

	PaletteColor.Name = "PaletteColor"
	PaletteColor.Parent = Content_3
	PaletteColor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	PaletteColor.BackgroundTransparency = 1.000
	PaletteColor.Position = UDim2.new(1, -75, 1, -25)
	PaletteColor.Size = UDim2.new(0, 15, 0, 15)
	PaletteColor.Image = "rbxassetid://3570695787"
	PaletteColor.ScaleType = Enum.ScaleType.Slice
	PaletteColor.SliceCenter = Rect.new(100, 100, 100, 100)
	PaletteColor.SliceScale = 0.800

	TextLabel.Parent = Content_3
	TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.BackgroundTransparency = 1.000
	TextLabel.Position = UDim2.new(0, 10, 1, -35)
	TextLabel.Size = UDim2.new(1, -10, 0, 35)
	TextLabel.Font = Enum.Font.Merriweather
	TextLabel.Text = "Selected:"
	TextLabel.TextColor3 = Color3.fromRGB(178, 178, 178)
	TextLabel.TextSize = 12.000
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	Dropdown.Name = "Dropdown"
	Dropdown.Parent = Presets
	Dropdown.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Dropdown.BackgroundTransparency = 1.000
	Dropdown.Size = UDim2.new(0, 150, 0, 20)

	Outer_3.Name = "Outer"
	Outer_3.Parent = Dropdown
	Outer_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Outer_3.BackgroundTransparency = 1.000
	Outer_3.Size = UDim2.new(1, 0, 1, 0)
	Outer_3.Image = "rbxassetid://3570695787"
	Outer_3.ImageColor3 = Color3.fromRGB(59, 59, 68)
	Outer_3.ScaleType = Enum.ScaleType.Slice
	Outer_3.SliceCenter = Rect.new(100, 100, 100, 100)
	Outer_3.SliceScale = 0.050

	Inner_3.Name = "Inner"
	Inner_3.Parent = Outer_3
	Inner_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Inner_3.BackgroundTransparency = 1.000
	Inner_3.Position = UDim2.new(0, 2, 0, 2)
	Inner_3.Size = UDim2.new(1, -4, 1, -4)
	Inner_3.Image = "rbxassetid://3570695787"
	Inner_3.ImageColor3 = Color3.fromRGB(124, 53, 70)
	Inner_3.ScaleType = Enum.ScaleType.Slice
	Inner_3.SliceCenter = Rect.new(100, 100, 100, 100)
	Inner_3.SliceScale = 0.050

	ImageLabel_8.Parent = Inner_3
	ImageLabel_8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel_8.BackgroundTransparency = 1.000
	ImageLabel_8.Position = UDim2.new(1, -26, 1, -16)
	ImageLabel_8.Size = UDim2.new(0, 16, 0, 16)
	ImageLabel_8.Image = "rbxassetid://11145100810"

	Value_2.Name = "Value"
	Value_2.Parent = Inner_3
	Value_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Value_2.BackgroundTransparency = 1.000
	Value_2.Position = UDim2.new(0, 10, 0, 0)
	Value_2.Size = UDim2.new(1, -10, 1, 0)
	Value_2.Font = Enum.Font.Merriweather
	Value_2.Text = "Selected"
	Value_2.TextColor3 = Color3.fromRGB(255, 255, 255)
	Value_2.TextSize = 14.000
	Value_2.TextXAlignment = Enum.TextXAlignment.Left

	Text_4.Name = "Text"
	Text_4.Parent = Dropdown
	Text_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text_4.BackgroundTransparency = 1.000
	Text_4.Position = UDim2.new(0, 158, 0, 0)
	Text_4.Size = UDim2.new(0, 56, 1, 0)
	Text_4.Font = Enum.Font.Merriweather
	Text_4.Text = "Dropdown"
	Text_4.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text_4.TextSize = 14.000
	Text_4.TextXAlignment = Enum.TextXAlignment.Left

	Cache_2.Name = "Cache"
	Cache_2.Parent = imgui2
	Cache_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Cache_2.Size = UDim2.new(0, 100, 0, 100)
	Cache_2.Visible = false
end

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local ScreenGui = CoreGui:FindFirstChild("BagrogiImGui")
local Presets = ScreenGui:FindFirstChild("Presets")
local ScreenGuiCache = ScreenGui:FindFirstChild("Cache")

local colorpicking = false
local sliding = false

local event = {}
do
	function event.new()
		local event
		event = setmetatable({
			Alive = true,
		}, {
			__tostring = function()
				return "Event"
			end,
			__call = function(...)
				event:Fire(...)
			end,
		})
		local BindableEvent = Instance.new("BindableEvent")

		function event:Connect(callback)
			local c = {}
			local Connection = BindableEvent.Event:Connect(callback)
			c.Connected = true
			function c:Disconnect()
				Connection:Disconnect()
				c.Connected = false
			end

			return c
		end

		function event:Fire(...)
			BindableEvent:Fire(...)
		end

		function event:Destroy()
			event.Alive = false
			BindableEvent:Destroy()
		end

		return event
	end
end

local mouse = {}
do
	mouse.held = false
	mouse.InputBegan = event.new()
	mouse.InputEnded = event.new()
	table.insert(getgenv().BagrogiUiConnections, UserInputService.InputBegan:Connect(function(inputObject)
		if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
			mouse.held = true
			mouse.InputBegan:Fire()
		end
	end))
	table.insert(getgenv().BagrogiUiConnections, UserInputService.InputEnded:Connect(function(inputObject)
		if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
			mouse.held = false
			mouse.InputEnded:Fire()
		end
	end))
end

-- mouse position in the same space as AbsolutePosition (removes the top bar inset,
-- which is 58px with the current Roblox top bar instead of the old 36)
local GuiService = game:GetService("GuiService")
local function getMouse()
	local location = UserInputService:GetMouseLocation()
	if ScreenGui.IgnoreGuiInset then
		return location
	end
	local inset = GuiService:GetGuiInset()
	return Vector2.new(location.X - inset.X, location.Y - inset.Y)
end

-- true while `object` is on screen: every ancestor is visible and `box` isn't clipped away
-- by a collapsed folder/window (those shrink and clip instead of going invisible)
local function guiShown(object, box)
	local boxPos, boxSize = box.AbsolutePosition, box.AbsoluteSize
	while object and object ~= ScreenGui do
		if object:IsA("GuiObject") then
			if not object.Visible then
				return false
			end
			if object.ClipsDescendants then
				local pos, size = object.AbsolutePosition, object.AbsoluteSize
				if boxPos.Y + boxSize.Y > pos.Y + size.Y + 1 or boxPos.Y < pos.Y - 1
					or boxPos.X + boxSize.X > pos.X + size.X + 1 or boxPos.X < pos.X - 1 then
					return false
				end
			end
		end
		object = object.Parent
	end
	return object == ScreenGui
end

--// Themes
-- Every built-in color the lib uses for its theme comes from these three defaults.
-- Theme.apply swaps them on existing instances, new instances and tweens.
local HttpService = game:GetService("HttpService")
local Theme = {}
do
	local function key(c)
		return string.format("%d,%d,%d", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
	end
	Theme.key = key

	Theme.Default = {
		Accent = Color3.fromRGB(255, 133, 162),
		Element = Color3.fromRGB(124, 53, 70),
		Board = Color3.fromRGB(54, 36, 52),
		Outline = Color3.fromRGB(97, 59, 80), -- search box border
		Tabs = Color3.fromRGB(90, 50, 80), -- tab bar
		TabsLine = Color3.fromRGB(78, 37, 46), -- line under the tab bar
	}
	Theme.Current = {
		Accent = Theme.Default.Accent,
		Element = Theme.Default.Element,
		Board = Theme.Default.Board,
		Outline = Theme.Default.Outline,
		Tabs = Theme.Default.Tabs,
		TabsLine = Theme.Default.TabsLine,
	}
	Theme.Builtin = {
		Pink = Theme.Default,
		Blue = { Accent = Color3.fromRGB(110, 170, 255), Element = Color3.fromRGB(45, 75, 130), Board = Color3.fromRGB(30, 36, 54), Outline = Color3.fromRGB(50, 62, 95), Tabs = Color3.fromRGB(40, 60, 100) },
		Purple = { Accent = Color3.fromRGB(180, 130, 255), Element = Color3.fromRGB(85, 55, 130), Board = Color3.fromRGB(40, 32, 56), Outline = Color3.fromRGB(72, 58, 98), Tabs = Color3.fromRGB(70, 50, 105) },
		Green = { Accent = Color3.fromRGB(120, 220, 150), Element = Color3.fromRGB(45, 110, 70), Board = Color3.fromRGB(30, 46, 38), Outline = Color3.fromRGB(52, 80, 64), Tabs = Color3.fromRGB(40, 85, 55) },
		Red = { Accent = Color3.fromRGB(255, 100, 100), Element = Color3.fromRGB(130, 40, 40), Board = Color3.fromRGB(54, 30, 30), Outline = Color3.fromRGB(95, 52, 52), Tabs = Color3.fromRGB(100, 40, 40) },
		Mono = { Accent = Color3.fromRGB(220, 220, 220), Element = Color3.fromRGB(80, 80, 80), Board = Color3.fromRGB(35, 35, 35), Outline = Color3.fromRGB(70, 70, 70), Tabs = Color3.fromRGB(60, 60, 60) },
	}
	Theme.BuiltinOrder = { "Pink", "Blue", "Purple", "Green", "Red", "Mono" }

	-- the line under the tab bar is the tab color darkened 15% unless a theme gives its own
	function Theme.withDerived(t)
		if typeof(t.Tabs) == "Color3" and typeof(t.TabsLine) ~= "Color3" then
			t.TabsLine = t.Tabs:Lerp(Color3.new(0, 0, 0), 0.15)
		end
		return t
	end
	for _, t in next, Theme.Builtin do
		Theme.withDerived(t)
	end

	-- the lib also uses darker (tint) and lighter (bleach) versions of these colors
	local variants = {
		function(c)
			return c
		end,
		function(c)
			return Color3.new(c.R * 0.5, c.G * 0.5, c.B * 0.5)
		end,
		function(c)
			return Color3.new(c.R * 1.2, c.G * 1.2, c.B * 1.2)
		end,
	}
	-- key of every variant of every color in palette -> { name, variant }
	local function lookup(palette)
		local map = {}
		for name, col in next, palette do
			for i, f in ipairs(variants) do
				local k = key(f(col))
				if map[k] == nil then
					map[k] = { name, i }
				end
			end
		end
		return map
	end
	local function resolve(entry)
		return variants[entry[2]](Theme.Current[entry[1]])
	end

	-- default color -> current theme color (used by tweens and new instances)
	function Theme.translate(c)
		if typeof(c) ~= "Color3" then
			return c
		end
		local entry = lookup(Theme.Default)[key(c)]
		return entry and resolve(entry) or c
	end

	local props = { "ImageColor3", "BackgroundColor3", "ScrollBarImageColor3" }
	local function recolor(inst, from)
		for _, prop in ipairs(props) do
			local ok, value = pcall(function()
				return inst[prop]
			end)
			if ok and typeof(value) == "Color3" then
				local entry = from[key(value)]
				if entry then
					inst[prop] = resolve(entry)
				end
			end
		end
	end

	function Theme.isDefault()
		for name, col in next, Theme.Default do
			if key(col) ~= key(Theme.Current[name]) then
				return false
			end
		end
		return true
	end

	function Theme.apply(newTheme, root)
		local given = {}
		for name, col in next, newTheme do
			given[name] = col
		end
		newTheme = Theme.withDerived(given)
		local from = lookup(Theme.Current)
		for name in next, Theme.Default do
			if typeof(newTheme[name]) == "Color3" then
				Theme.Current[name] = newTheme[name]
			end
		end
		for _, inst in ipairs(root:GetDescendants()) do
			recolor(inst, from)
		end
		-- second pass for colors that were mid-tween during the first one
		task.delay(0.25, function()
			for _, inst in ipairs(root:GetDescendants()) do
				recolor(inst, from)
			end
		end)
	end

	-- instances made after a theme change still get built with default colors
	ScreenGui.DescendantAdded:Connect(function(inst)
		if Theme.isDefault() then
			return
		end
		task.defer(function()
			recolor(inst, lookup(Theme.Default))
		end)
	end)

	function Theme.encode(t)
		local out = {}
		for name, col in next, t do
			out[name] = { math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5) }
		end
		return HttpService:JSONEncode(out)
	end

	function Theme.decode(json)
		local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
		if not ok or type(data) ~= "table" then
			return nil
		end
		local t = {}
		for name in next, Theme.Default do
			local c = data[name]
			if type(c) == "table" and #c == 3 then
				t[name] = Color3.fromRGB(c[1], c[2], c[3])
			end
		end
		-- older theme files have no tab colors
		if t.Tabs == nil then
			t.Tabs = Theme.Default.Tabs
			t.TabsLine = Theme.Default.TabsLine
		end
		return Theme.withDerived(t)
	end
end

local function resize(part, new, _delay)
	for prop, value in next, new do
		if typeof(value) == "Color3" then
			new[prop] = Theme.translate(value)
		end
	end
	_delay = _delay or 0.5
	local tweenInfo = TweenInfo.new(_delay, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local tween = game:GetService("TweenService"):Create(part, tweenInfo, new)
	tween:Play()
end

local windowHistory = {}
local windowCache = {}
local mouseCache = {}
local browsingWindow = {}

local function updateWindowHistory()
	for i, v in next, windowHistory do
		local offset = 9e3 - v * 100
		i.ZIndex = rawget(windowCache[i], i) + offset
		for i2, v2 in next, i:GetDescendants() do
			if pcall(function()
				return v2.ZIndex
			end) then
				if rawget(windowCache[i], v2) then
					v2.ZIndex = rawget(windowCache[i], v2) + offset
				end
			end
		end
	end
end

local function cacheWindowHistory(window)
	rawset(windowCache, window, {})
	rawset(windowCache[window], window, window.ZIndex)
	for i, v in next, window:GetDescendants() do
		if pcall(function()
			return v.ZIndex
		end) then
			rawset(windowCache[window], v, v.ZIndex)
		end
	end
	window.DescendantAdded:Connect(function(descendant)
		if pcall(function()
			return descendant.ZIndex
		end) then
			rawset(windowCache[window], descendant, descendant.ZIndex)
			updateWindowHistory()
		end
	end)
end

local function setTopMost(window)
	local copy = {}
	local n = 2
	for i, v in next, windowHistory do
		if i ~= window then
			windowHistory[i] = v + 1
		end
	end
	windowHistory[window] = 1
	updateWindowHistory()
end

local function isTopMost(window)
	return rawget(windowHistory, window) == 1
end

local function isBrowsing(window)
	return not not (rawget(browsingWindow, window) or rawget(mouseCache, window))
end

local function findBrowsingTopMost()
	local copy = {}
	for i, v in next, windowHistory do
		if isBrowsing(i) then
			copy[i] = v
		end
	end
	local level, result = math.huge
	for i, v in next, copy do
		if v < level then
			level = v
			result = i
		end
	end
	return result
end

local dragger = {}
do
	local draggerCache = {}
	local draggerDisabled = {}

	function dragger.setEnabled(frame, enabled)
		draggerDisabled[frame] = not enabled
	end

	function dragger.new(frame)
		local held = false
		frame.Active = true

		frame.MouseLeave:connect(function()
			draggerCache[frame] = false
		end)

		frame.MouseEnter:connect(function()
			draggerCache[frame] = true
		end)

		mouse.InputBegan:Connect(function()
			if findBrowsingTopMost() == frame then
				if (not colorpicking) and not sliding and rawget(draggerCache, frame) and not draggerDisabled[frame] then
					local objectPosition =
						Vector2.new(getMouse().X - frame.AbsolutePosition.X, getMouse().Y - frame.AbsolutePosition.Y)
					while mouse.held do
						pcall(function()
							resize(frame, {
								Position = UDim2.new(
									0,
									getMouse().X - objectPosition.X + (frame.Size.X.Offset * frame.AnchorPoint.X),
									0,
									getMouse().Y - objectPosition.Y + (frame.Size.Y.Offset * frame.AnchorPoint.Y)
								),
							}, 0.1)
						end)
						RunService.Heartbeat:Wait()
					end
				end
			end
		end)
	end
end

local function betweenOpenInterval(n, n1, n2)
	return n <= n2 and n >= n1
end

local function betweenClosedInterval(n, n1, n2)
	return n < n2 and n > n1
end

local function rgbtohsv(color)
	local r = color.r
	local g = color.g
	local b = color.b
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local h, s, v
	v = max

	local d = max - min
	if max == 0 then
		s = 0
	else
		s = d / max
	end

	if max == min then
		h = 0
	else
		if max == r then
			h = (g - b) / d
			if g < b then
				h = h + 6
			end
		elseif max == g then
			h = (b - r) / d + 2
		elseif max == b then
			h = (r - g) / d + 4
		end
		h = h / 6
	end

	return h, s, v
end

local function new(n)
	return Presets:FindFirstChild(n):Clone()
end

local function tint(c)
	return Color3.new(c.R * 0.5, c.G * 0.5, c.B * 0.5)
end

local function bleach(c)
	return Color3.new(c.R * 1.2, c.G * 1.2, c.B * 1.2)
end

local function hoverColor(object)
	local originalColor = object.ImageColor3
	object.MouseEnter:Connect(function()
		object.ImageColor3 = tint(Theme.translate(originalColor))
	end)
	object.MouseLeave:Connect(function()
		object.ImageColor3 = Theme.translate(originalColor)
	end)
end

local settings = {
	new = function(default)
		local function l(r)
			return tostring(r):lower()
		end
		return {
			handle = function(options)
				local self = {}
				options = typeof(options) == "table" and options or {}
				for i, v in next, default do
					self[l(i)] = v
				end
				for i, v in next, options do
					if typeof(default[l(i)]) == typeof(options[l(i)]) then
						self[l(i)] = v
					end
				end
				return self
			end,
		}
	end,
}

local library
library = {
	-- hide/show every window of the lib (the hide key in Settings calls this)
	setHidden = function(hidden)
		if ScreenGui and ScreenGui.Parent then
			ScreenGui.Enabled = not hidden
		end
	end,
	isHidden = function()
		return ScreenGui ~= nil and ScreenGui.Parent ~= nil and not ScreenGui.Enabled
	end,
	-- removes the whole UI and its input connections
	terminate = function()
		for _, connection in ipairs(getgenv().BagrogiUiConnections or {}) do
			pcall(function()
				connection:Disconnect()
			end)
		end
		getgenv().BagrogiUiConnections = {}
		if ScreenGui then
			pcall(function()
				ScreenGui:Destroy()
			end)
		end
	end,
	new = function(options)
		local cache = {}
		local self = {
			isopen = true,
		}

		options = settings
			.new({
				text = "New Window",
				size = Vector2.new(300, 200),
				shadow = 10,
				transparency = 0.2,
				color = Color3.fromRGB(255, 133, 162),
				boardcolor = Color3.fromRGB(54, 36, 52),
				rounding = 5,
				animation = 0.1,
				position = UDim2.new(0, 100, 0, 100),
			})
			.handle(options)

		--// Saveable elements (switch, slider, dropdown). Pass save = false in an element's options to skip it,
		-- or flag = "Name" to give it a fixed config key (default key is "Tab/Folder/Text").
		local window = self
		local registry = {}
		local function register(o, rawOptions, path)
			if type(rawOptions) == "table" and rawOptions.save == false then
				return
			end
			if o.type ~= "switch" and o.type ~= "slider" and o.type ~= "dropdown" and o.type ~= "textbox" then
				return
			end
			local k = (type(rawOptions) == "table" and type(rawOptions.flag) == "string" and rawOptions.flag)
				or (tostring(path) .. "/" .. tostring(type(rawOptions) == "table" and rawOptions.text or o.type))
			registry[k] = o
			rawget(o, "event"):Connect(function()
				if window._onChanged then
					window._onChanged()
				end
			end)
		end
		self.registry = registry

		local main = new("Main")
		main.Parent = ScreenGui
		local content = main:FindFirstChild("Content")
		local tabs = main:FindFirstChild("Tabs")
		local shadow = main:FindFirstChild("Shadow")
		local layer = main:FindFirstChild("Layer")
		local expand = main:FindFirstChild("Expand")

		main.Position = options.position
		content.ImageTransparency = options.transparency
		layer.ImageTransparency = options.transparency
		shadow.ImageTransparency = 0.6 * (options.transparency + 1)

		expand.MouseButton1Click:Connect(function()
			if self.isopen then
				self.close()
			else
				self.open()
			end
		end)

		dragger.new(main)
		main:FindFirstChild("Title").Text = options.text
		main.ImageColor3 = options.color
		main:FindFirstChild("Frame").BackgroundColor3 = options.color
		main.Size = UDim2.new(0, options.size.X, 0, main.Size.Y.Offset)
		main.SliceScale = options.rounding / 100

		content.ImageColor3 = options.boardcolor
		content.Size = UDim2.new(1, 0, 0, options.size.Y)
		content.SliceScale = options.rounding / 100

		function cache.update_layers(y)
			shadow.Position = UDim2.new(0, options.shadow, 0, options.shadow)
			shadow.Size = UDim2.new(1, 0, 0, y)
			shadow.SliceScale = options.rounding / 100
			layer.Size = UDim2.new(1, 0, 0, y)
			layer.SliceScale = options.rounding / 100
		end
		cache.update_layers(main.AbsoluteSize.Y + content.AbsoluteSize.Y)

		content:GetPropertyChangedSignal("Size"):Connect(function()
			cache.update_layers(main.AbsoluteSize.Y + content.AbsoluteSize.Y)
		end)

		function self.new(tabOptions)
			local self = {}
			tabOptions = settings
				.new({
					text = "New Tab",
				})
				.handle(tabOptions)

			local tabbutton = new("TabButton")
			local tabbuttons = tabs:FindFirstChild("Items")
			tabbutton.Parent = tabbuttons
			tabbutton.Text = tabOptions.text
			tabbutton.Size = UDim2.new(0, tabbutton.TextBounds.X, 1, 0)
			tabbutton.TextColor3 = Color3.new(0.4, 0.4, 0.4)
			tabbutton.MouseButton1Click:Connect(function()
				self.show()
			end)

			local tab = new("Tab")
			tab.Parent = content
			local items = tab:FindFirstChild("Items")
			tab.Visible = false

			local function countSize(o, horizontal)
				if not o:FindFirstChildOfClass("UIListLayout") then
					return
				end
				local padding = o:FindFirstChildOfClass("UIListLayout").Padding.Offset
				local X, Y = 0, 0
				local _horizontal = 0
				for i, v in next, o:GetChildren() do
					if not v:IsA("UIListLayout") then
						Y = Y + v.AbsoluteSize.Y + padding
						if v.AbsoluteSize.X > X then
							X = v.AbsoluteSize.X
						end
						_horizontal = _horizontal + v.AbsoluteSize.X + padding
					end
				end
				if horizontal then
					return Vector2.new(_horizontal, 0)
				end
				return Vector2.new(X, Y)
			end

			local function updateCanvas()
				local XY = countSize(items)
				if XY then
					items.CanvasSize = UDim2.new(0, XY.X, 0, XY.Y)
				end
			end

			items.ScrollBarImageColor3 = Color3.fromRGB(255, 133, 162)
			items.ChildAdded:Connect(updateCanvas)
			items.ChildRemoved:Connect(updateCanvas)

			local types = {}
			do
				function types.label(labelOptions)
					local self = {}

					labelOptions = settings
						.new({
							text = "New Label",
							color = Color3.new(1, 1, 1),
						})
						.handle(labelOptions)

					local label = new("Label")
					label.Parent = items
					label.Text = labelOptions.text
					label.Size = UDim2.new(0, label.TextBounds.X, 0, label.Size.Y.Offset)
					label.TextColor3 = labelOptions.color

					function self.setText(text)
						label.Text = text
						label.Size = UDim2.new(0, label.TextBounds.X, 0, label.Size.Y.Offset)
					end

					function self.setColor(color)
						label.TextColor3 = color
					end

					function self:Destroy()
						label:Destroy()
					end

					self.self = label
					return self
				end

				function types.button(buttonOptions)
					local self = {}
					self.eventBlock = false

					buttonOptions = settings
						.new({
							text = "New Button",
							color = options.color,
							rounding = options.rounding,
						})
						.handle(buttonOptions)

					local button = new("Button")
					button.Parent = items
					button.Text = buttonOptions.text
					button.Size = UDim2.new(0, button.TextBounds.X + 20, 0, 20)
					button.MouseButton1Click:Connect(function()
						if not self.eventBlock then
							self.event:Fire()
						end
					end)

					local ImageLabel = button:FindFirstChild("ImageLabel")
					local Layer = button:FindFirstChild("Layer")
					ImageLabel.ImageColor3 = buttonOptions.color
					Layer.ImageColor3 = tint(buttonOptions.color)
					ImageLabel.SliceScale = buttonOptions.rounding / 100
					Layer.SliceScale = buttonOptions.rounding / 100
					hoverColor(ImageLabel)

					function self.setColor(color)
						ImageLabel.ImageColor3 = color
						Layer.ImageColor3 = tint(color)
					end

					function self.getColor()
						return ImageLabel.ImageColor3
					end

					function self.setText(text)
						button.Text = text
						button.Size = UDim2.new(0, button.TextBounds.X + 20, 0, 20)
					end

					function self:Destroy()
						button:Destroy()
					end

					self.options = buttonOptions
					self.self = button
					self.event = event.new()
					return self
				end

				-- text box: { text = label, value = starting text, placeholder = grey hint, hidden = show dots unless focused,
				-- width = box width }; event fires with the text when you press enter or click away; set(text) changes it
				function types.textbox(textboxOptions)
					local self = {}
					self.eventBlock = false

					textboxOptions = settings
						.new({
							text = "Text",
							value = "",
							placeholder = "type here",
							hidden = false,
							width = 150,
							color = options.color,
							rounding = options.rounding,
						})
						.handle(textboxOptions)

					local holder = new("Button")
					holder.Parent = items
					holder.AutoButtonColor = false
					holder.Text = "  " .. textboxOptions.text .. ":"
					holder.TextXAlignment = Enum.TextXAlignment.Left
					local labelWidth = holder.TextBounds.X + 14
					holder.Size = UDim2.new(0, labelWidth + textboxOptions.width + 6, 0, 20)

					local ImageLabel = holder:FindFirstChild("ImageLabel")
					local Layer = holder:FindFirstChild("Layer")
					ImageLabel.ImageColor3 = tint(textboxOptions.color)
					Layer.ImageColor3 = tint(tint(textboxOptions.color))
					ImageLabel.SliceScale = textboxOptions.rounding / 100
					Layer.SliceScale = textboxOptions.rounding / 100

					local box = Instance.new("TextBox")
					box.Name = "Input"
					box.Parent = holder
					box.BackgroundColor3 = Color3.fromRGB(20, 22, 20)
					box.BackgroundTransparency = 0.25
					box.BorderSizePixel = 0
					box.Position = UDim2.new(0, labelWidth, 0, 2)
					box.Size = UDim2.new(0, textboxOptions.width, 1, -4)
					box.ZIndex = holder.ZIndex + 3
					box.Font = holder.Font
					box.TextSize = holder.TextSize
					box.TextColor3 = Color3.fromRGB(235, 235, 235)
					box.PlaceholderText = textboxOptions.placeholder
					box.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
					box.TextXAlignment = Enum.TextXAlignment.Left
					box.ClearTextOnFocus = false
					box.ClipsDescendants = true
					box.TextTruncate = Enum.TextTruncate.AtEnd
					local corner = Instance.new("UICorner")
					corner.CornerRadius = UDim.new(0, 3)
					corner.Parent = box
					local padding = Instance.new("UIPadding")
					padding.PaddingLeft = UDim.new(0, 4)
					padding.Parent = box

					self.value = tostring(textboxOptions.value or "")
					local function show()
						if textboxOptions.hidden and not box:IsFocused() and self.value ~= "" then
							box.Text = string.rep("•", math.min(#self.value, 16))
						else
							box.Text = self.value
						end
					end
					show()
					box.Focused:Connect(function()
						box.Text = self.value
					end)
					box.FocusLost:Connect(function()
						local changed = box.Text ~= self.value
						self.value = box.Text
						show()
						if changed and not self.eventBlock then
							self.event:Fire(self.value)
						end
					end)

					function self.set(text)
						text = tostring(text or "")
						local changed = text ~= self.value
						self.value = text
						show()
						if changed and not self.eventBlock then
							self.event:Fire(self.value)
						end
					end

					function self.setText(text)
						holder.Text = "  " .. tostring(text) .. ":"
						labelWidth = holder.TextBounds.X + 14
						box.Position = UDim2.new(0, labelWidth, 0, 2)
						holder.Size = UDim2.new(0, labelWidth + textboxOptions.width + 6, 0, 20)
					end

					function self:Destroy()
						holder:Destroy()
					end

					self.options = textboxOptions
					self.self = holder
					self.event = event.new()
					return self
				end

				function types.switch(switchOptions)
					local self = {}
					self.on = false

					switchOptions = settings
						.new({
							text = "New Switch",
							on = false,
							color = options.color,
							rounding = options.rounding,
							animation = options.animation,
						})
						.handle(switchOptions)
					self.on = switchOptions.on
					self.eventBlock = false

					local switch = new("Switch")
					switch.Parent = items
					local button = switch:FindFirstChild("Button")
					local text = switch:FindFirstChild("Text")
					local check = button:FindFirstChild("Check")
					local ImageLabel = button:FindFirstChild("ImageLabel")
					local layer = button:FindFirstChild("Layer")
					ImageLabel.ImageColor3 = switchOptions.color
					layer.ImageColor3 = tint(switchOptions.color)
					ImageLabel.SliceScale = switchOptions.rounding / 100
					layer.SliceScale = switchOptions.rounding / 100

					text:GetPropertyChangedSignal("Text"):Connect(function()
						switch.Size = UDim2.new(0, 28 + text.TextBounds.X, 0, 20)
					end)

					text.Text = switchOptions.text
					check.ImageTransparency = self.on and 0 or 1

					button.MouseButton1Click:Connect(function()
						self.switch()
					end)

					function self.switch()
						self.set(not self.on)
					end

					function self.set(boolean)
						if (not not boolean) == self.on then
							return
						end
						self.on = not not boolean
						resize(check, { ImageTransparency = self.on and 0 or 1 }, switchOptions.animation)
						if not self.eventBlock then
							self.event:Fire(self.on)
						end
					end

					function self.setColor(color)
						ImageLabel.ImageColor3 = switchOptions.color
						Layer.ImageColor3 = tint(switchOptions.color)
					end

					function self.getColor()
						return ImageLabel.ImageColor3
					end

					function self:Destroy()
						switch:Destroy()
					end

					self.options = switchOptions
					self.self = switch
					self.event = event.new()
					return self
				end

				function types.slider(sliderOptions)
					local self = {}

					sliderOptions = settings
						.new({
							text = "New Slider",
							size = 150,
							min = 0,
							max = 100,
							value = 0,
							color = options.color,
							barcolor = bleach(options.color),
							rounding = options.rounding,
							animation = options.animation,
						})
						.handle(sliderOptions)
					self.value = sliderOptions.value
					self.event = event.new()
					self.eventBlock = false

					local function round(x, n)
						local a = tostring(x * 10 ^ n)
						return a:sub(1, -(n + 1)) .. "." .. a:sub(-n)
					end

					local slider = new("Slider")
					slider.Parent = items

					local text = slider:FindFirstChild("Text")
					local outer = slider:FindFirstChild("Outer")
					local inner = outer:FindFirstChild("Inner")
					local _slider = inner:FindFirstChild("Slider")
					local value = inner:FindFirstChild("Value")
					inner.ClipsDescendants = true

					outer.SliceScale = sliderOptions.rounding / 100
					inner.SliceScale = sliderOptions.rounding / 100
					inner.ImageColor3 = sliderOptions.color
					_slider.BackgroundColor3 = sliderOptions.barcolor

					function self.setColor(color)
						inner.ImageColor3 = color
						_slider.BackgroundColor3 = bleach(color)
					end

					function self.getColor(color)
						return inner.ImageColor3
					end

					text.Text = sliderOptions.text
					outer.Size = UDim2.new(0, sliderOptions.size, 0, 20)
					text.Position = UDim2.new(0, sliderOptions.size + 8, 0, 0)
					slider.Size = UDim2.new(0, sliderOptions.size + 8 + text.TextBounds.X, 0, 20)

					local function set(p)
						resize(_slider, { Position = UDim2.new(p, -2.5, 0, 0) }, sliderOptions.animation)
					end

					value.Text = round(self.value, 2)
					local old

					function self.set(n)
						assert(typeof(n) == "number", "invalid type")
						local min, max
						if sliderOptions.max > sliderOptions.min then
							max = sliderOptions.max
							min = sliderOptions.min
							n = math.clamp(n, sliderOptions.min, sliderOptions.max)
						else
							max = sliderOptions.min
							min = sliderOptions.max
							n = math.clamp(n, sliderOptions.max, sliderOptions.min)
						end
						self.value = n
						if self.value ~= old then
							if not self.eventBlock then
								self.event:Fire(self.value)
							end
						end
						old = self.value
						value.Text = round(self.value, 2)
						local d = math.abs(max - min)
						local p = (n - min) / d
						set(p)
					end
					self.set(self.value)

					local inside = false
					inner.MouseEnter:Connect(function()
						inside = true
					end)
					inner.MouseLeave:Connect(function()
						inside = false
					end)

					mouse.InputBegan:Connect(function()
						spawn(function()
							if inside and findBrowsingTopMost() == main then
								while mouse.held do
									sliding = true
									local p = getMouse()
									local x =
										math.floor(math.clamp(p.X - inner.AbsolutePosition.X, 0, sliderOptions.size))
									local m = sliderOptions.size / math.abs(sliderOptions.max - sliderOptions.min)
									local v = math.floor(x / m)
									self.set(
										v
											+ (
												sliderOptions.min < sliderOptions.max and sliderOptions.min
												or sliderOptions.max
											)
									)
									RunService.Heartbeat:Wait()
								end
							end
						end)
					end)
					mouse.InputEnded:Connect(function()
						sliding = false
					end)

					function self:Destroy()
						slider:Destroy()
					end

					updateCanvas()
					self.options = sliderOptions
					self.self = slider
					return self
				end

				function types.color(colorOptions)
					local self = {}
					self.event = event.new()
					self.isopen = true
					self.visible = false
					self.eventBlock = false

					colorOptions = settings
						.new({
							text = "New Color Picker",
							color = Color3.new(1, 0, 0),
							position = UDim2.new(0, 100, 0, 100),
							detached = false, -- false: opens under the button and follows the main window; true: its own draggable window
						})
						.handle(colorOptions)
					self.detached = colorOptions.detached

					local colorPickerButton = new("ColorPicker")
					colorPickerButton.Parent = items
					local colorPicker = new("ColorPickerWindow")
					colorPicker.Parent = ScreenGui
					colorPicker.Visible = self.visible
					dragger.new(colorPicker)

					local text = colorPickerButton:FindFirstChild("Text")
					local button = colorPickerButton:FindFirstChild("Button")
					local ImageLabel = button:FindFirstChild("ImageLabel")
					local layer = button:FindFirstChild("Layer")

					text:GetPropertyChangedSignal("Text"):Connect(function()
						colorPickerButton.Size = UDim2.new(0, 28 + text.TextBounds.X, 0, 20)
						colorPicker:FindFirstChild("Title").Text = text.Text
					end)

					text.Text = colorOptions.text

					-- attached (normal) color picker helpers, same behaviour as attached dropdowns
					local attachConnection
					local hoveringButton = false
					button.MouseEnter:Connect(function()
						hoveringButton = true
					end)
					button.MouseLeave:Connect(function()
						hoveringButton = false
					end)

					local function attachedPosition()
						return UDim2.new(0, button.AbsolutePosition.X, 0, button.AbsolutePosition.Y + button.AbsoluteSize.Y + 2)
					end

					local function stopFollowing()
						if attachConnection then
							attachConnection:Disconnect()
							attachConnection = nil
						end
					end

					function self.hide()
						self.visible = false
						colorPicker.Visible = false
						stopFollowing()
					end

					local function startFollowing()
						stopFollowing()
						attachConnection = RunService.RenderStepped:Connect(function()
							if not colorPicker.Parent or not guiShown(colorPickerButton, button) then
								self.hide()
								return
							end
							colorPicker.Position = attachedPosition()
							if not isTopMost(colorPicker) then
								setTopMost(colorPicker)
							end
						end)
					end

					button.MouseButton1Click:Connect(function()
						self.visible = not self.visible
						colorPicker.Visible = self.visible
						if self.visible then
							if self.detached then
								colorPicker.Position = UDim2.new(
									0,
									colorPickerButton.AbsolutePosition.X + colorPickerButton.AbsoluteSize.X,
									0,
									colorPickerButton.AbsolutePosition.Y
								)
							else
								colorPicker.Position = attachedPosition()
								startFollowing()
							end
							self.open()
							setTopMost(colorPicker)
						else
							stopFollowing()
						end
					end)

					-- attached pickers close when you click outside both the picker and its main window
					-- (picking a color doesn't close it; releasing a drag isn't a click)
					mouse.InputBegan:Connect(function()
						if self.visible and not self.detached and not hoveringButton and not colorpicking and colorPicker.Parent then
							local topMost = findBrowsingTopMost()
							if topMost ~= colorPicker and topMost ~= main then
								self.hide()
							end
						end
					end)

					function self.setDetached(detached)
						self.detached = detached and true or false
						dragger.setEnabled(colorPicker, self.detached)
						if self.visible then
							if self.detached then
								stopFollowing()
							else
								startFollowing()
							end
						end
					end
					dragger.setEnabled(colorPicker, self.detached)

					local colorCache = {}
					function self.close()
						if not self.isopen then
							return
						end
						self.isopen = false

						resize(colorPicker:FindFirstChild("Expand"), { Rotation = 0 }, options.animation)
						colorCache.content_size = 200
						colorCache.tabs_size = tabs.Size.Y.Offset
						resize(
							colorPicker:FindFirstChild("Content"),
							{ Size = UDim2.new(1, 0, 0, 0) },
							options.animation
						)
					end

					function self.open()
						if self.isopen then
							return
						end
						self.isopen = true

						resize(colorPicker:FindFirstChild("Expand"), { Rotation = 90 }, options.animation)
						resize(
							colorPicker:FindFirstChild("Content"),
							{ Size = UDim2.new(1, 0, 0, colorCache.content_size) },
							options.animation
						)
					end

					function colorCache.update_layers(y)
						colorPicker:FindFirstChild("Shadow").Position = UDim2.new(0, options.shadow, 0, options.shadow)
						colorPicker:FindFirstChild("Shadow").Size = UDim2.new(1, 0, 0, y)
						colorPicker:FindFirstChild("Shadow").SliceScale = options.rounding / 100
						colorPicker:FindFirstChild("Layer").Size = UDim2.new(1, 0, 0, y)
						colorPicker:FindFirstChild("Layer").SliceScale = options.rounding / 100
					end
					colorCache.update_layers(
						colorPicker.AbsoluteSize.Y + colorPicker:FindFirstChild("Content").AbsoluteSize.Y
					)

					colorPicker:FindFirstChild("Content"):GetPropertyChangedSignal("Size"):Connect(function()
						colorCache.update_layers(
							main.AbsoluteSize.Y + colorPicker:FindFirstChild("Content").AbsoluteSize.Y
						)
					end)

					do -- Start closed, then open
						local old = options.animation
						options.animation = 0
						self.open()
						options.animation = old
					end

					colorPicker:FindFirstChild("Expand").MouseButton1Click:Connect(function()
						if self.isopen then
							self.close()
						else
							self.open()
						end
					end)

					do -- color picking
						local content = colorPicker:FindFirstChild("Content")
						local palette = content:FindFirstChild("Palette")
						local saturation = content:FindFirstChild("Saturation")

						local paletteIndicator = palette:FindFirstChild("Indicator")
						local saturationIndicator = saturation:FindFirstChild("Indicator")

						local h = 0
						local s = 1
						local v = 1

						function self.get()
							return Color3.fromHSV(h, s, v)
						end

						local function update()
							local color = self.get()
							button:FindFirstChild("ImageLabel").ImageColor3 = color
							button:FindFirstChild("Layer").ImageColor3 = tint(color)
							content:FindFirstChild("FinalColor").ImageColor3 = color
							content:FindFirstChild("PaletteColor").ImageColor3 = Color3.fromHSV(h, s, 1)
							content:FindFirstChild("SaturationColor").ImageColor3 = Color3.fromHSV(0, 0, v)
							local v2 = v < 0.5 and 1 or 0
							ImageLabel:FindFirstChild("ImageLabel").ImageColor3 = Color3.fromHSV(0, 0, v2)
							if not self.eventBlock then
								self.event:Fire(color)
							end
						end

						local Entered1, Entered2 = false, false
						palette.MouseEnter:Connect(function()
							Entered1 = true
						end)
						palette.MouseLeave:Connect(function()
							Entered1 = false
						end)
						saturation.MouseEnter:Connect(function()
							Entered2 = true
						end)
						saturation.MouseLeave:Connect(function()
							Entered2 = false
						end)

						mouse.InputBegan:Connect(function()
							if Entered1 and findBrowsingTopMost() == colorPicker then
								spawn(function()
									colorpicking = true
									while mouse.held do -- palette
										local p = getMouse()
										local x1 =
											math.clamp(p.X - palette.AbsolutePosition.X, 0, palette.AbsoluteSize.X)
										local v1 = x1 / palette.AbsoluteSize.X
										local x2 =
											math.clamp(p.Y - palette.AbsolutePosition.Y, 0, palette.AbsoluteSize.Y)
										local v2 = x2 / palette.AbsoluteSize.Y
										h = 1 - v1
										s = 1 - v2

										local sv1 =
											math.clamp(v1, 0, (palette.AbsoluteSize.X - 6) / palette.AbsoluteSize.X)
										local sv2 =
											math.clamp(v2, 0, (palette.AbsoluteSize.Y - 6) / palette.AbsoluteSize.Y)
										resize(
											paletteIndicator,
											{ Position = UDim2.new(sv1, 0, sv2, 0) },
											options.animation
										)

										update()
										RunService.Heartbeat:Wait()
									end
								end)
							end
							if Entered2 and findBrowsingTopMost() == colorPicker then
								spawn(function()
									colorpicking = true
									while mouse.held do -- saturation
										local p = getMouse()
										local x1 = math.clamp(
											p.Y - saturation.AbsolutePosition.Y,
											0,
											saturation.AbsoluteSize.Y
										)
										local v1 = x1 / saturation.AbsoluteSize.Y
										v = 1 - v1

										local sv1 =
											math.clamp(v1, 0, (palette.AbsoluteSize.Y - 2) / palette.AbsoluteSize.Y)
										resize(
											saturationIndicator,
											{ Position = UDim2.new(0, 0, sv1, 0) },
											options.animation
										)

										update()
										RunService.Heartbeat:Wait()
									end
								end)
							end
						end)

						mouse.InputEnded:Connect(function()
							colorpicking = false
						end)

						function self.set(color)
							local h2, s2, v2 = rgbtohsv(color)
							h = h2
							s = s2
							v = v2

							local hx = math.clamp(1 - h, 0, (palette.AbsoluteSize.X - 6) / palette.AbsoluteSize.X)
							local sx = math.clamp(1 - s, 0, (palette.AbsoluteSize.Y - 6) / palette.AbsoluteSize.Y)
							local vx = math.clamp(1 - v, 0, (saturation.AbsoluteSize.Y - 2) / saturation.AbsoluteSize.Y)
							resize(paletteIndicator, { Position = UDim2.new(hx, 0, sx, 0) }, options.animation)
							resize(saturationIndicator, { Position = UDim2.new(0, 0, vx, 0) }, options.animation)

							update()
						end

						update()
					end

					function self.setPosition(position)
						colorPicker.Position = position
					end

					function self:Destroy()
						stopFollowing()
						colorPickerButton:Destroy()
						colorPicker:Destroy()
					end

					self.self = colorPickerButton
					if colorOptions.color ~= Color3.new(1, 0, 0) then
						self.set(colorOptions.color)
					end
					self.close()
					return self
				end

				function types.dropdown(dropdownOptions)
					local self = {}
					self.isopen = true
					self.visible = false
					self.selected = nil
					self.event = event.new()
					self.eventBlock = false

					dropdownOptions = settings
						.new({
							text = "New Dropdown",
							size = 300,
							color = Color3.fromRGB(124, 53, 70),
							rounding = options.rounding,
							selectioncolor = Color3.fromRGB(124, 53, 70),
							detached = false, -- false: opens to the right of the main window (top lined up) and follows it; true: its own draggable window
							multi = false, -- true: pick several options; selected/event give an array of names
						})
						.handle(dropdownOptions)
					self.detached = dropdownOptions.detached
					self.multi = dropdownOptions.multi

					local dropdownButton = new("Dropdown")
					local dropdownWindow = new("DropdownWindow")
					dropdownWindow.Parent = ScreenGui
					dropdownWindow.Visible = self.visible
					dragger.new(dropdownWindow)
					dropdownButton.Parent = items

					local text = dropdownButton:FindFirstChild("Text")
					local outer = dropdownButton:FindFirstChild("Outer")
					local inner = outer:FindFirstChild("Inner")
					inner.ImageColor3 = dropdownOptions.color
					outer.SliceScale = dropdownOptions.rounding / 100
					inner.SliceScale = dropdownOptions.rounding / 100
					inner:FindFirstChild("Value").Text = "[...]"

					text.Text = dropdownOptions.text
					dropdownWindow:FindFirstChild("Title").Text = dropdownOptions.text
					outer.Size = UDim2.new(0, dropdownOptions.size, 0, 20)
					text.Position = UDim2.new(0, dropdownOptions.size + 8, 0, 0)

					-- attached (normal) dropdown helpers
					local attachConnection
					local hoveringButton = false
					inner.MouseEnter:Connect(function()
						hoveringButton = true
					end)
					inner.MouseLeave:Connect(function()
						hoveringButton = false
					end)

					local function buttonShown()
						return guiShown(dropdownButton, outer)
					end

					-- beside the main window (right edge, tops lined up) so it never covers the window's own
					-- buttons (clicks used to go through the list to whatever was under it). If there's no
					-- room on the right of the screen it goes on the left instead.
					local function attachedPosition()
						local gap = 6
						local x = main.AbsolutePosition.X + main.AbsoluteSize.X + gap
						local screenWidth = ScreenGui.AbsoluteSize.X
						if screenWidth > 0 and x + dropdownWindow.AbsoluteSize.X > screenWidth then
							x = main.AbsolutePosition.X - dropdownWindow.AbsoluteSize.X - gap
						end
						return UDim2.new(0, x, 0, main.AbsolutePosition.Y)
					end

					local function stopFollowing()
						if attachConnection then
							attachConnection:Disconnect()
							attachConnection = nil
						end
					end

					function self.hide()
						self.visible = false
						dropdownWindow.Visible = false
						stopFollowing()
					end

					-- Smooth: glide from where it is to its spot beside the main window (eased, ~0.3s), then follow
					local function startFollowing(Smooth)
						stopFollowing()
						local glideFrom = Smooth and dropdownWindow.AbsolutePosition or nil
						local glideStart = os.clock()
						local glideTime = 0.3
						attachConnection = RunService.RenderStepped:Connect(function()
							if not dropdownWindow.Parent or not buttonShown() then
								self.hide()
								return
							end
							local target = attachedPosition()
							if glideFrom then
								local alpha = math.clamp((os.clock() - glideStart) / glideTime, 0, 1)
								alpha = 1 - (1 - alpha) ^ 3 -- ease out
								if alpha >= 1 then
									glideFrom = nil
								else
									target = UDim2.new(
										0,
										glideFrom.X + (target.X.Offset - glideFrom.X) * alpha,
										0,
										glideFrom.Y + (target.Y.Offset - glideFrom.Y) * alpha
									)
								end
							end
							dropdownWindow.Position = target
							if not isTopMost(dropdownWindow) then
								setTopMost(dropdownWindow)
							end
						end)
					end

					inner.MouseButton1Click:Connect(function()
						self.visible = not self.visible
						dropdownWindow.Visible = self.visible
						if self.visible then
							if self.detached then
								dropdownWindow.Position = UDim2.new(
									0,
									dropdownButton.AbsolutePosition.X + dropdownButton.AbsoluteSize.X,
									0,
									dropdownButton.AbsolutePosition.Y
								)
							else
								dropdownWindow.Position = attachedPosition()
								startFollowing()
							end
							self.open()
							setTopMost(dropdownWindow)
						else
							stopFollowing()
						end
					end)

					-- attached dropdowns close when you click outside both the dropdown and its main window
					mouse.InputBegan:Connect(function()
						if self.visible and not self.detached and not hoveringButton then
							local topMost = findBrowsingTopMost()
							if topMost ~= dropdownWindow and topMost ~= main then
								self.hide()
							end
						end
					end)

					-- "Detach"/"Attach" button in the dropdown's title bar: per dropdown, switch between following
					-- the main window and being its own draggable window
					local detachButton = Instance.new("TextButton")
					detachButton.Name = "Detach"
					detachButton.BackgroundTransparency = 1
					detachButton.AnchorPoint = Vector2.new(1, 0)
					detachButton.Position = UDim2.new(1, -6, 0, 2)
					detachButton.Size = UDim2.new(0, 50, 0, 18)
					detachButton.ZIndex = 5
					detachButton.Font = Enum.Font.Merriweather
					detachButton.TextSize = 12
					detachButton.TextColor3 = Color3.fromRGB(255, 255, 255)
					detachButton.TextXAlignment = Enum.TextXAlignment.Right
					detachButton.Parent = dropdownWindow
					dropdownWindow:FindFirstChild("Title").Size = UDim2.new(1, -86, 1, 0)

					local hoveringDetach = false
					function self.setDetached(detached)
						self.detached = detached and true or false
						dragger.setEnabled(dropdownWindow, self.detached and not hoveringDetach)
						detachButton.Text = self.detached and "Attach" or "Detach"
						if self.visible then
							if self.detached then
								stopFollowing()
							else
								startFollowing(true)
							end
						end
					end
					dragger.setEnabled(dropdownWindow, self.detached)
					-- pressing the button must not also start dragging the window (that drag kept tweening
					-- after the click and fought the attach, which made it shake)
					detachButton.MouseEnter:Connect(function()
						hoveringDetach = true
						dragger.setEnabled(dropdownWindow, false)
					end)
					detachButton.MouseLeave:Connect(function()
						hoveringDetach = false
						dragger.setEnabled(dropdownWindow, self.detached)
					end)
					detachButton.Text = self.detached and "Attach" or "Detach"
					detachButton.MouseButton1Click:Connect(function()
						self.setDetached(not self.detached)
					end)

					dropdownWindow:FindFirstChild("Expand").MouseButton1Click:Connect(function()
						if self.isopen then
							self.close()
						else
							self.open()
						end
					end)

					local dropdownCache = {}
					function self.close()
						if not self.isopen then
							return
						end
						self.isopen = false

						resize(dropdownWindow:FindFirstChild("Expand"), { Rotation = 0 }, options.animation)
						dropdownCache.content_size = 200
						dropdownCache.tabs_size = tabs.Size.Y.Offset
						resize(
							dropdownWindow:FindFirstChild("Content"),
							{ Size = UDim2.new(1, 0, 0, 0) },
							options.animation
						)
					end

					function self.open()
						if self.isopen then
							return
						end
						self.isopen = true

						resize(dropdownWindow:FindFirstChild("Expand"), { Rotation = 90 }, options.animation)
						resize(
							dropdownWindow:FindFirstChild("Content"),
							{ Size = UDim2.new(1, 0, 0, dropdownCache.content_size) },
							options.animation
						)
					end

					function dropdownCache.update_layers(y)
						dropdownWindow:FindFirstChild("Shadow").Position =
							UDim2.new(0, options.shadow, 0, options.shadow)
						dropdownWindow:FindFirstChild("Shadow").Size = UDim2.new(1, 0, 0, y)
						dropdownWindow:FindFirstChild("Shadow").SliceScale = options.rounding / 100
						dropdownWindow:FindFirstChild("Layer").Size = UDim2.new(1, 0, 0, y)
						dropdownWindow:FindFirstChild("Layer").SliceScale = options.rounding / 100
					end
					dropdownCache.update_layers(
						dropdownWindow.AbsoluteSize.Y + dropdownWindow:FindFirstChild("Content").AbsoluteSize.Y
					)

					dropdownWindow:FindFirstChild("Content"):GetPropertyChangedSignal("Size"):Connect(function()
						dropdownCache.update_layers(
							main.AbsoluteSize.Y + dropdownWindow:FindFirstChild("Content").AbsoluteSize.Y
						)
					end)

					local dropdownItems = dropdownWindow:FindFirstChild("Content"):FindFirstChild("Items")
					local function updateCanvas()
						local XY = countSize(dropdownItems)
						if XY then
							dropdownItems.CanvasSize = UDim2.new(0, 0, 0, XY.Y)
						end
					end

					dropdownItems.ScrollBarImageColor3 = Color3.fromRGB(255, 133, 162)
					dropdownItems.ChildAdded:Connect(updateCanvas)
					dropdownItems.ChildRemoved:Connect(updateCanvas)

					local dropdownObjects = {}
					local optionOrder = {} -- names in the order they were added

					--// multi select
					local multiSet = {} -- name -> true
					local function setValueText(str)
						if #str > 40 then
							str = str:sub(1, 37) .. "..."
						end
						inner:FindFirstChild("Value").Text = str
						dropdownWindow:FindFirstChild("Content"):FindFirstChild("Selected").Text = str
					end
					local function applyMulti()
						local list = {}
						for _, optionName in ipairs(optionOrder) do
							local dropdownObject = rawget(dropdownObjects, optionName)
							local on = multiSet[optionName] == true
							if dropdownObject then
								dropdownObject.selected = on
								resize(
									dropdownObject.object:GetChildren()[1],
									{ ImageColor3 = on and dropdownOptions.selectioncolor or Color3.fromRGB(42, 46, 42) },
									0.1
								)
							end
							if on then
								table.insert(list, optionName)
							end
						end
						self.selected = list
						setValueText(#list > 0 and string.format("[ %s ]", table.concat(list, ", ")) or "[ None ]")
						if not self.eventBlock then
							self.event:Fire(table.clone(list))
						end
					end
					-- "Any" means no filter: picking it clears the rest, picking anything else clears it
					local function toggleMulti(name)
						local hasAny = rawget(dropdownObjects, "Any") ~= nil
						if name == "Any" then
							table.clear(multiSet)
							multiSet.Any = true
						else
							multiSet[name] = not multiSet[name] or nil
							multiSet.Any = nil
							if next(multiSet) == nil and hasAny then
								multiSet.Any = true
							end
						end
						applyMulti()
					end
					local function setMulti(value)
						local names = {}
						if type(value) == "table" then
							names = value
						elseif type(value) == "string" then
							for part in value:gmatch("[^,]+") do
								table.insert(names, (part:gsub("^%s+", ""):gsub("%s+$", "")))
							end
						end
						table.clear(multiSet)
						for _, name in ipairs(names) do
							if rawget(dropdownObjects, name) then
								multiSet[name] = true
							end
						end
						if multiSet.Any or (next(multiSet) == nil and rawget(dropdownObjects, "Any")) then
							table.clear(multiSet)
							if rawget(dropdownObjects, "Any") then
								multiSet.Any = true
							end
						end
						applyMulti()
					end

					-- name; for multi dropdowns also an array of names or "A,B"
					function self.set(name)
						if self.multi then
							setMulti(name)
							return
						end
						local dropdownObject = rawget(dropdownObjects, name)
						if dropdownObject then
							dropdownObject.Select()
						end
					end

					function self.new(name)
						local dropdownObject = {}
						dropdownObject.selected = false
						dropdownObject.name = name
						assert(
							rawget(dropdownObjects, name) == nil,
							string.format("object already exists in dropdown '%s'", dropdownOptions.text)
						)
						rawset(dropdownObjects, name, dropdownObject)
						table.insert(optionOrder, name)

						local dropdownOption = new("DropdownOption")
						dropdownObject.object = dropdownOption
						local content = dropdownWindow:FindFirstChild("Content")
						dropdownOption.Parent = dropdownItems
						dropdownOption.Text = "  " .. name
						dropdownOption.TextColor3 = Color3.fromRGB(178, 178, 178)
						dropdownOption.MouseButton1Click:Connect(function()
							if findBrowsingTopMost() == dropdownWindow then
								dropdownObject:Select()
							end
						end)

						function dropdownObject.Select()
							if self.multi then
								toggleMulti(name) -- multi dropdowns stay open while picking
								return
							end
							self.selected = name
							for i, v in next, dropdownObjects do
								v.selected = false
								resize(v.object:GetChildren()[1], { ImageColor3 = Color3.fromRGB(42, 46, 42) }, 0.1)
							end
							dropdownObjects[name].selected = true
							resize(
								dropdownOption:GetChildren()[1],
								{ ImageColor3 = dropdownOptions.selectioncolor },
								0.1
							)
							inner:FindFirstChild("Value").Text = string.format("[ %s ]", name)
							dropdownWindow:FindFirstChild("Content"):FindFirstChild("Selected").Text =
								string.format("[ %s ]", name)
							if not self.eventBlock then
								self.event:Fire(name)
							end
							if not self.detached and self.visible then
								self.hide()
							end
						end

						function dropdownObject.TextColor(NewColor3)
							if NewColor3 then
								dropdownOption.TextColor3 = NewColor3
							end
						end

						function dropdownObject.Destroy()
							if rawget(dropdownObject, name) then
								inner:FindFirstChild("Value").Text = "[...]"
								dropdownWindow:FindFirstChild("Content"):FindFirstChild("Selected").Text = "[...]"
							end
							self.selected = nil
							rawset(dropdownObject, name, nil)
						end

						function dropdownObject.Remove()
							if rawget(dropdownObject, name) then
								inner:FindFirstChild("Value").Text = "[...]"
								dropdownWindow:FindFirstChild("Content"):FindFirstChild("Selected").Text = "[...]"
							end
							self.selected = nil
							dropdownOption:Destroy()
							table.clear(dropdownObject)
							rawset(dropdownObject, name, nil)
							rawset(dropdownObjects, name, nil)
							local index = table.find(optionOrder, name)
							if index then
								table.remove(optionOrder, index)
							end
							multiSet[name] = nil
						end

						return dropdownObject
					end

					function self.search(key)
						for name, dropdownObject in next, dropdownObjects do
							dropdownObject.object.Parent = dropdownWindow:FindFirstChild("Cache")
							if dropdownObject.name:match(key) then
								dropdownObject.object.Parent = dropdownItems
							end
						end
					end

					do -- search bar
						local TextBox = dropdownWindow
							:FindFirstChild("Content")
							:FindFirstChild("Search")
							:FindFirstChild("Outer")
							:FindFirstChild("Inner")
							:FindFirstChild("TextBox")
						local inTextBox = false
						TextBox.MouseEnter:Connect(function()
							inTextBox = true
						end)
						TextBox.MouseLeave:Connect(function()
							inTextBox = false
						end)

						local lastTick = tick()
						local lastTickN = 1
						local text = ""
						local canSearch = false
						local shift = false
						local backspace = false
						local function updateTextBox()
							lastTick = tick()
							lastTickN = 1
							self.search(text)
						end

						mouse.InputBegan:Connect(function()
							if findBrowsingTopMost() == dropdownWindow then
								canSearch = inTextBox
							else
								canSearch = false
							end
							if canSearch then
								TextBox.TextColor3 = Color3.new(1, 1, 1)
								spawn(function()
									while canSearch do
										TextBox.Text = text .. (lastTickN == 1 and "|" or "")
										if (tick() - lastTick) >= 0.5 then
											lastTick = tick()
											lastTickN = 1 - lastTickN
										end
										RunService.Heartbeat:Wait()
									end
									lastTickN = 0
									TextBox.Text = text .. (lastTickN == 1 and "|" or "")
									TextBox.TextColor3 = Color3.fromRGB(178, 178, 178)
									if text == "" then
										TextBox.Text = "Search ..."
									end
								end)
							end
						end)

						UserInputService.InputBegan:Connect(function(inputObject)
							local keycode = inputObject.KeyCode
							if keycode == Enum.KeyCode.LeftShift then
								shift = true
							end
							if canSearch then
								if keycode == Enum.KeyCode.Backspace then
									backspace = true
									text = text:sub(1, -2)
									updateTextBox()

									local backspaceTick = tick()
									local backspaceN = 0.5
									spawn(function()
										while backspace do
											if (tick() - backspaceTick) >= backspaceN then
												backspaceN = 0.05
												backspaceTick = tick()
												text = text:sub(1, -2)
												updateTextBox()
											end
											RunService.Heartbeat:Wait()
										end
										backspaceN = 0.5
									end)
								elseif keycode == Enum.KeyCode.Space then
									text = text .. " "
									updateTextBox()
								end
								if betweenOpenInterval(keycode.Value, 48, 57) then -- 0-9
									local name = rawget({
										Zero = 0,
										One = 1,
										Two = 2,
										Three = 3,
										Four = 4,
										Five = 5,
										Six = 6,
										Seven = 7,
										Eight = 8,
										Nine = 9,
									}, keycode.Name)
									-- if shift then
									--     name = rawget({ "=", "!", '"', "#", "¤", "%", "&", "/", "(", ")" }, name + 1)
									-- end
									text = text .. name
									updateTextBox()
								end
								if betweenOpenInterval(keycode.Value, 97, 122) then -- A-Z
									local name = (not shift) and keycode.Name:lower() or keycode.Name
									text = text .. name
									updateTextBox()
								end
							end
						end)
						UserInputService.InputEnded:Connect(function(inputObject)
							if inputObject.KeyCode == Enum.KeyCode.LeftShift then
								shift = false
							elseif inputObject.KeyCode == Enum.KeyCode.Backspace then
								backspace = false
							end
						end)
					end

					function self.setPosition(position)
						dropdownWindow.Position = position
					end

					function self:Destroy()
						stopFollowing()
						dropdownButton:Destroy()
						dropdownWindow:Destroy()
					end

					self.self = dropdownButton
					self.close()
					return self
				end

				function types.dock(dockOptions)
					local self = {}

					dockOptions = settings.new({}).handle(dockOptions)

					local dock = new("Dock")
					dock.Parent = items

					dock.ChildAdded:Connect(function()
						local size = countSize(dock, true).X
						dock.Size = UDim2.new(0, size, 0, 22)
						updateCanvas()
					end)

					function self.new(type, typeOptions)
						assert(typeof(type) == "string", "expected string as #1 argument")
						type = type:lower()
						assert(type ~= "folder", "illegal type")

						local p = rawget(types, type)
						assert(p, "invalid type")
						local o = p(typeOptions)
						o.type = type
						o.self.Parent = self.self
						register(o, typeOptions, self.path) -- docked switches/sliders/dropdowns save like any other

						return o
					end

					self.updated = event.new()
					dock.ChildAdded:Connect(function()
						self.updated:Fire()
					end)
					dock.ChildRemoved:Connect(function()
						self.updated:Fire()
					end)

					function self:Destroy()
						dock:Destroy()
					end

					self.options = dockOptions
					self.self = dock
					return self
				end

				function types.folder(folderOptions)
					local self = {}
					self.isopen = false

					folderOptions = settings
						.new({
							text = "New Folder",
							isopen = false,
							color = options.color,
							rounding = options.rounding,
							animation = options.animation,
						})
						.handle(folderOptions)
					self.isopen = folderOptions.isopen

					local folder = new("Folder")
					folder.Parent = items

					local _folder = folder:FindFirstChild("Folder")
					local folderItems = folder:FindFirstChild("Items")
					_folder.SliceScale = folderOptions.rounding / 100
					_folder.ImageColor3 = folderOptions.color

					function self.setColor(color)
						_folder.ImageColor3 = color
					end

					function self.getColor()
						return _folder.ImageColor3
					end

					local title = _folder:FindFirstChild("Title")
					local expand = _folder:FindFirstChild("Expand")
					title.Text = folderOptions.text

					function self.close()
						resize(folder, { Size = UDim2.new(1, 0, 0, 20) }, folderOptions.animation)
						resize(expand, { Rotation = 0 }, folderOptions.animation)
						self.isopen = false
					end

					function self.open()
						local size = countSize(folderItems, true).X
						resize(
							folder,
							{ Size = UDim2.new(1, 0, 0, 20 + countSize(folderItems).Y + 2) },
							folderOptions.animation
						)
						resize(expand, { Rotation = 90 }, folderOptions.animation)
						self.isopen = true
					end

					function self.switch()
						if self.isopen then
							self.close()
						else
							self.open()
						end
					end

					expand.MouseButton1Click:Connect(function()
						self.switch()
					end)

					local folderCache = {}
					function self.new(type, typeOptions)
						assert(typeof(type) == "string", "expected string as #1 argument")
						type = type:lower()
						local p = rawget(types, type)
						assert(p, "invalid type")
						local o = p(typeOptions)
						table.insert(folderCache, o)
						o.type = type
						o.self.Parent = folderItems
						if o.type == "folder" then
							o.path = tostring(self.path) .. "/" .. tostring(o.options.text)
						elseif o.type == "dock" then
							o.path = self.path
						end
						register(o, typeOptions, self.path)

						if self.isopen then
							self.open()
						end

						if o.type == "folder" then
							o.updated:Connect(function()
								if self.isopen then
									self.open()
								end
							end)
						end

						if o.type == "dock" then
							o.updated:Connect(function()
								if self.isopen then
									self.open()
								end
							end)
						end

						return o
					end

					self.updated = folder:GetPropertyChangedSignal("Size")

					function self:Destroy()
						for i, v in next, folderCache do
							v:Destroy()
						end
						folder:Destroy()
					end

					self.close()
					if self.isopen then
						self.open()
					end
					self.options = folderOptions
					self.self = folder
					return self
				end
			end

			function self.new(type, typeOptions)
				assert(typeof(type) == "string", "expected string as #1 argument")
				type = type:lower()

				local p = rawget(types, type)
				assert(p, "invalid type")
				local o = p(typeOptions)
				o.type = type

				if o.type == "folder" then
					o.updated:Connect(updateCanvas)
					o.path = tostring(tabOptions.text) .. "/" .. tostring(o.options.text)
				elseif o.type == "dock" then
					o.path = tabOptions.text
				end
				register(o, typeOptions, tabOptions.text)

				return setmetatable(o, {
					__index = function(self, idx)
						return rawget(rawget(self, "event"), idx)
					end,
					__newindex = rawset, -- the element itself still needs to set new fields (e.g. a dropdown's first selection)
				})
			end

			function self.show()
				for i, v in next, tabbuttons:GetChildren() do
					if not v:IsA("UIListLayout") then
						resize(v, { TextColor3 = Color3.new(0.4, 0.4, 0.4) }, options.animation)
					end
				end
				for i, v in next, content:GetChildren() do
					if v.Name == "Tab" then
						v.Visible = false
					end
				end
				resize(tabbutton, { TextColor3 = Color3.new(1, 1, 1) }, options.animation)
				tab.Visible = true
			end

			self.show()
			return self
		end

		function self.close()
			if not self.isopen then
				return
			end
			self.isopen = false

			resize(expand, { Rotation = 0 }, options.animation)
			cache.content_size = content.Size.Y.Offset
			cache.tabs_size = tabs.Size.Y.Offset
			resize(content, { Size = UDim2.new(1, 0, 0, 0) }, options.animation)
			resize(tabs, { Size = UDim2.new(1, 0, 0, 0) }, options.animation)
		end

		function self.open()
			if self.isopen then
				return
			end
			self.isopen = true

			resize(expand, { Rotation = 90 }, options.animation)
			resize(content, { Size = UDim2.new(1, 0, 0, cache.content_size) }, options.animation)
			resize(tabs, { Size = UDim2.new(1, 0, 0, cache.tabs_size) }, options.animation)
		end

		function self.setPosition(pos)
			main.Position = pos
		end

		--// Settings tab (opt-in): Window.newSettings({ text = "Settings", folder = "Bagrogi", name = "<hub name>", values = <table> })
		-- Call it after all your other elements exist so saved configs can find them.
		function self.newSettings(settingsOptions)
			settingsOptions = settings
				.new({
					text = "Settings",
					folder = "Bagrogi",
					name = options.text,
					values = {}, -- your script's values table; saved/loaded as the config
					onTerminate = function() end, -- your script's own shutdown, run by the Terminate button before the UI goes (key is lowercased by settings.handle)
				})
				.handle(settingsOptions)

			local canFiles = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"
			local function safeName(str)
				return (tostring(str):gsub("[^%w%-_ ]", ""))
			end
			local rootFolder = safeName(settingsOptions.folder)
			local hubFolder = rootFolder .. "/" .. safeName(settingsOptions.name)
			local configFolder = hubFolder .. "/configs"
			local themeFolder = rootFolder .. "/themes"
			local metaFile = hubFolder .. "/settings.json"

			local function ensureFolder(path)
				if canFiles and typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(path) then
					pcall(makefolder, path)
				end
			end
			ensureFolder(rootFolder)
			ensureFolder(hubFolder)
			ensureFolder(configFolder)
			ensureFolder(themeFolder)

			local function readJson(path)
				if not canFiles or not isfile(path) then
					return nil
				end
				local ok, data = pcall(function()
					return HttpService:JSONDecode(readfile(path))
				end)
				return ok and data or nil
			end
			local function writeJson(path, data)
				if canFiles then
					pcall(writefile, path, HttpService:JSONEncode(data))
				end
			end

			local meta = readJson(metaFile) or {}
			meta.theme = meta.theme or "Pink"
			meta.config = meta.config or "Slot 1"
			local function saveMeta()
				writeJson(metaFile, meta)
			end

			local tab = self.new({ text = settingsOptions.text })

			--// Interface: hide key + terminate
			local interfaceUi = tab.new("folder", { text = "Interface" })
			local hideKeyButton = interfaceUi.new("button", { text = "Hide Key: " .. tostring(meta.hideKey or "RightShift") })
			local terminateButton = interfaceUi.new("button", { text = "Terminate Script" })
			meta.hideKey = meta.hideKey or "RightShift"
			local waitingForKey = false
			hideKeyButton.event:Connect(function()
				waitingForKey = true
				hideKeyButton.setText("Hide Key: press a key... (Esc = cancel)")
			end)
			table.insert(getgenv().BagrogiUiConnections, UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Keyboard then
					return
				end
				if waitingForKey then
					waitingForKey = false
					if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
						meta.hideKey = input.KeyCode.Name
						saveMeta()
					end
					hideKeyButton.setText("Hide Key: " .. meta.hideKey)
					return
				end
				-- not while typing in a text box (chat, search fields)
				if UserInputService:GetFocusedTextBox() then
					return
				end
				if input.KeyCode.Name == meta.hideKey then
					library.setHidden(not library.isHidden())
				end
			end))
			local confirmUntil = 0
			terminateButton.event:Connect(function()
				if os.clock() > confirmUntil then
					confirmUntil = os.clock() + 3
					terminateButton.setText("Click again to terminate")
					task.delay(3, function()
						if os.clock() >= confirmUntil then
							pcall(terminateButton.setText, "Terminate Script")
						end
					end)
					return
				end
				if typeof(settingsOptions.onterminate) == "function" then
					pcall(settingsOptions.onterminate)
				end
				library.terminate()
			end)

			--// Theme
			local themeFolderUi = tab.new("folder", { text = "Theme" })
			local themeDropdown = themeFolderUi.new("dropdown", { text = "Theme", save = false })
			local accentPicker = themeFolderUi.new("color", { text = "Accent", color = Theme.Current.Accent })
			local elementPicker = themeFolderUi.new("color", { text = "Element", color = Theme.Current.Element })
			local boardPicker = themeFolderUi.new("color", { text = "Background", color = Theme.Current.Board })
			local tabsPicker = themeFolderUi.new("color", { text = "Tabs", color = Theme.Current.Tabs })
			local saveThemeButton = themeFolderUi.new("button", { text = "Save As Custom Theme" })

			local themes = {}
			for name, t in next, Theme.Builtin do
				themes[name] = t
			end
			local function addThemeOption(name)
				if rawget(themes, name) == nil then
					return
				end
				pcall(themeDropdown.new, name)
			end
			for _, name in ipairs(Theme.BuiltinOrder) do
				themeDropdown.new(name)
			end
			if canFiles and typeof(listfiles) == "function" then
				local ok, files = pcall(listfiles, themeFolder)
				if ok then
					for _, file in ipairs(files) do
						local name = tostring(file):match("([^/\\]+)%.json$")
						if name and not themes[name] then
							local t = Theme.decode(readfile(file))
							if t then
								themes[name] = t
								addThemeOption(name)
							end
						end
					end
				end
			end

			local syncingPickers = false
			local function applyTheme(name)
				local t = themes[name]
				if not t then
					return
				end
				Theme.apply(t, ScreenGui)
				syncingPickers = true
				pcall(accentPicker.set, Theme.Current.Accent)
				pcall(elementPicker.set, Theme.Current.Element)
				pcall(boardPicker.set, Theme.Current.Board)
				pcall(tabsPicker.set, Theme.Current.Tabs)
				task.delay(0.2, function()
					syncingPickers = false
				end)
				meta.theme = name
				saveMeta()
			end

			themeDropdown.event:Connect(applyTheme)
			local function pickerChanged(part)
				return function(color)
					if syncingPickers or typeof(color) ~= "Color3" then
						return
					end
					Theme.apply({ [part] = color }, ScreenGui)
				end
			end
			accentPicker.event:Connect(pickerChanged("Accent"))
			elementPicker.event:Connect(pickerChanged("Element"))
			boardPicker.event:Connect(pickerChanged("Board"))
			tabsPicker.event:Connect(pickerChanged("Tabs")) -- Theme.apply derives TabsLine

			saveThemeButton.event:Connect(function()
				local custom = {
					Accent = Theme.Current.Accent,
					Element = Theme.Current.Element,
					Board = Theme.Current.Board,
					Outline = Theme.Current.Outline,
					Tabs = Theme.Current.Tabs,
					TabsLine = Theme.Current.TabsLine,
				}
				local isNew = themes["Custom"] == nil
				themes["Custom"] = custom
				if canFiles then
					pcall(writefile, themeFolder .. "/Custom.json", Theme.encode(custom))
				end
				if isNew then
					addThemeOption("Custom")
				end
				meta.theme = "Custom"
				saveMeta()
			end)

			--// Config
			local configFolderUi = tab.new("folder", { text = "Config" })
			local slotDropdown = configFolderUi.new("dropdown", { text = "Config", save = false })
			local saveButton = configFolderUi.new("button", { text = "Save Config" })
			local loadButton = configFolderUi.new("button", { text = "Load Config" })
			local autoSaveSwitch = configFolderUi.new("switch", { text = "Auto Save", save = false })
			local autoLoadSwitch = configFolderUi.new("switch", { text = "Auto Load", save = false })
			local statusLabel = configFolderUi.new("label", { text = canFiles and "" or "Saving needs writefile/readfile" })

			local function configPath(slot)
				return configFolder .. "/" .. safeName(slot) .. ".json"
			end

			local function getValue(o)
				if o.type == "switch" then
					return o.on
				elseif o.type == "slider" then
					return o.value
				elseif o.type == "dropdown" then
					return o.selected
				elseif o.type == "textbox" then
					return o.value
				end
			end
			local function setValue(o, value)
				if value == nil then
					return
				end
				if o.type == "switch" and type(value) == "boolean" then
					o.set(value)
				elseif o.type == "slider" and type(value) == "number" then
					o.set(value)
				elseif o.type == "dropdown" and o.set and (type(value) == "string" or (type(value) == "table" and rawget(o, "multi"))) then
					o.set(value)
				elseif o.type == "textbox" and type(value) == "string" then
					o.set(value)
				end
			end

			local loading = false
			-- With a values table: that table is the config, and elements whose flag matches a key get updated on load.
			-- Without one: every saveable element's current value is saved.
			local values = settingsOptions.values
			local useValues = next(values) ~= nil

			function self.saveConfig(slot)
				slot = slot or meta.config
				local data = {}
				if useValues then
					for k, v in next, values do
						local t = typeof(v)
						if t == "boolean" or t == "number" or t == "string" then
							data[k] = v
						end
					end
				else
					for k, o in next, registry do
						data[k] = getValue(o)
					end
				end
				writeJson(configPath(slot), data)
				statusLabel.setText("Saved " .. slot)
			end

			function self.loadConfig(slot)
				slot = slot or meta.config
				local data = readJson(configPath(slot))
				if not data then
					statusLabel.setText("No save in " .. slot)
					return false
				end
				loading = true
				for k, value in next, data do
					if useValues and values[k] ~= nil and typeof(values[k]) == typeof(value) then
						values[k] = value
					end
					local o = registry[k]
					if o then
						pcall(setValue, o, value)
					end
				end
				task.delay(0.2, function()
					loading = false
				end)
				statusLabel.setText("Loaded " .. slot)
				return true
			end

			local pendingSave = false
			window._onChanged = function()
				if not meta.autoSave or loading or pendingSave then
					return
				end
				pendingSave = true
				task.delay(1, function()
					pendingSave = false
					self.saveConfig()
				end)
			end

			slotDropdown.event:Connect(function(slot)
				meta.config = slot
				saveMeta()
			end)
			saveButton.event:Connect(function()
				self.saveConfig()
			end)
			loadButton.event:Connect(function()
				self.loadConfig()
			end)
			autoSaveSwitch.event:Connect(function(on)
				meta.autoSave = on
				saveMeta()
			end)
			autoLoadSwitch.event:Connect(function(on)
				meta.autoLoad = on
				saveMeta()
			end)

			for i = 1, 5 do
				slotDropdown.new("Slot " .. i)
			end

			-- restore last session
			local startAutoLoad = meta.autoLoad
			local startAutoSave = meta.autoSave
			slotDropdown.set(meta.config)
			themeDropdown.set(themes[meta.theme] and meta.theme or "Pink")
			autoSaveSwitch.set(startAutoSave == true)
			autoLoadSwitch.set(startAutoLoad == true)
			if startAutoLoad then
				task.defer(self.loadConfig, meta.config)
			end

			return tab
		end

		do -- Start closed, then open
			local old = options.animation
			options.animation = 0
			self.close()
			options.animation = old
		end

		return self
	end,
}

do -- window history zindex
	ScreenGui.ChildAdded:Connect(function(window)
		local content = window:FindFirstChild("Content")
		if content then
			window.MouseEnter:Connect(function()
				mouseCache[window] = true
			end)
			content.MouseEnter:Connect(function()
				browsingWindow[window] = true
			end)
			window.MouseLeave:Connect(function()
				mouseCache[window] = false
			end)
			content.MouseLeave:Connect(function()
				browsingWindow[window] = false
			end)

			cacheWindowHistory(window)
			for i, v in next, windowHistory do
				windowHistory[i] = windowHistory[i] + 1
			end
			windowHistory[window] = 1
			updateWindowHistory()
		end
	end)

	mouse.InputBegan:Connect(function()
		wait()
		if (not colorpicking) and not sliding then
			local lastZIndex, focused = math.huge
			for i, v in next, mouseCache do
				if v and windowHistory[i] < lastZIndex then
					lastZIndex = windowHistory[i]
					focused = i
				end
			end
			if focused then
				setTopMost(focused)
			end
		end
	end)
end

return library

--[[
	Bagrogi Obsidian adapter
	Gives the Obsidian UI library (https://docs.mspaint.cc/obsidian) the same API the hub uses with the
	ImGui lib (MainPink), so one hub script works with either:

		local Window = Engine.new({ text = "Title" })
		local Tab = Window.new({ text = "Main" })
		local Folder = Tab.new("folder", { text = "Things" })
		local Switch = Folder.new("switch", { text = "On", flag = "SomeValue", on = true, save = false })
		Switch.event:Connect(function(Value) end) ; Switch.set(true)
		-- also "slider" (min/max/value), "button", "label" (setText), "dropdown" (multi, new(option) -> {Select, Remove}),
		-- "dock" (one row in ImGui; here just more lines in the same box), "color" (color),
		-- "textbox" (value, placeholder; event fires with the text, set(text))
		Window.newSettings({ text = "Settings", folder = "Bagrogi", name = "Game", values = Values, onTerminate = fn })

	Config files are the same as MainPink's (<folder>/<name>/configs/<slot>.json and <folder>/<name>/settings.json),
	so a config saved with one UI loads in the other.
]]

local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local Repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"

-- a previous run of either UI
if getgenv().BagrogiObsidianLibrary then
	pcall(function()
		getgenv().BagrogiObsidianLibrary:Unload()
	end)
	getgenv().BagrogiObsidianLibrary = nil
end
if CoreGui:FindFirstChild("BagrogiImGui") then
	CoreGui.BagrogiImGui:Destroy()
end
if getgenv().BagrogiUiConnections then
	for _, Connection in ipairs(getgenv().BagrogiUiConnections) do
		pcall(function()
			Connection:Disconnect()
		end)
	end
end
getgenv().BagrogiUiConnections = {}
if getgenv().Connections and type(getgenv().Connections["ClearConnectionsFunction"]) == "function" then
	pcall(getgenv().Connections["ClearConnectionsFunction"])
end

local Library = loadstring(game:HttpGet(Repo .. "Library.lua"))()
local ThemeManager
pcall(function()
	ThemeManager = loadstring(game:HttpGet(Repo .. "addons/ThemeManager.lua"))()
end)
getgenv().BagrogiObsidianLibrary = Library

--// tiny signal, same use as the ImGui lib's element.event
local Signal = {}
Signal.__index = Signal
function Signal.new()
	return setmetatable({ Handlers = {} }, Signal)
end
function Signal:Connect(Handler)
	local Handlers = self.Handlers
	table.insert(Handlers, Handler)
	return {
		Connected = true,
		Disconnect = function(Connection)
			Connection.Connected = false
			local Index = table.find(Handlers, Handler)
			if Index then
				table.remove(Handlers, Index)
			end
		end,
	}
end
function Signal:Fire(...)
	for _, Handler in ipairs(table.clone(self.Handlers)) do
		task.spawn(Handler, ...)
	end
end

local Adapter = {}
Adapter.Library = Library

-- hide/show and shut down, like the ImGui lib's library.setHidden / terminate
function Adapter.setHidden(Hidden)
	if Library.Toggled == Hidden then
		Library:Toggle()
	end
end
function Adapter.isHidden()
	return not Library.Toggled
end
function Adapter.terminate()
	pcall(function()
		Library:Unload()
	end)
	getgenv().BagrogiObsidianLibrary = nil
end

local Counter = 0
local function NewId(Prefix)
	Counter += 1
	return ("Bagrogi%s%d"):format(Prefix, Counter)
end

function Adapter.new(Options)
	Options = Options or {}
	local Window = {}
	local Registry = {} -- flag -> element (switches, sliders, dropdowns that save)
	Window.registry = Registry

	-- wider than Obsidian's 720 with a slimmer sidebar, so long option names fit (kept inside small screens)
	local Screen = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local Width = math.floor(math.clamp(Screen.X - 40, 560, 940))
	local Height = math.floor(math.clamp(Screen.Y - 60, 400, 640))
	local ObsidianWindow = Library:CreateWindow({
		Title = tostring(Options.text or "Bagrogi Hub"),
		Footer = "Bagrogi Hub",
		Size = UDim2.fromOffset(Width, Height),
		SidebarWidth = 170,
		Center = true,
		AutoShow = true,
		NotifySide = "Right",
		ShowCustomCursor = false,
	})
	Window.obsidian = ObsidianWindow

	local function Changed()
		if Window._onChanged then
			Window._onChanged()
		end
	end
	local function Register(Element, Data)
		if Data.save == false or type(Data.flag) ~= "string" then
			return
		end
		Registry[Data.flag] = Element
		Element.event:Connect(Changed)
	end

	-- builds elements into an Obsidian groupbox
	local function Container(Groupbox, Self)
		Self = Self or {}
		function Self.new(Type, Data)
			Data = Data or {}
			if Type == "dock" then
				-- ImGui puts these on one line; Obsidian stacks them in the same box
				return Container(Groupbox)
			elseif Type == "folder" then
				Groupbox:AddDivider()
				Groupbox:AddLabel({ Text = "<b>" .. tostring(Data.text or "") .. "</b>", DoesWrap = true })
				return Container(Groupbox)
			end

			local Element = { type = Type, event = Signal.new(), eventBlock = false }
			local function Fire(...)
				if not Element.eventBlock then
					Element.event:Fire(...)
				end
			end

			if Type == "label" then
				local Label = Groupbox:AddLabel({ Text = tostring(Data.text or ""), DoesWrap = true })
				function Element.setText(Text)
					Label:SetText(tostring(Text))
				end
				function Element.setColor() end
				Element.obsidian = Label

			elseif Type == "button" then
				local Button = Groupbox:AddButton({
					Text = tostring(Data.text or "Button"),
					Func = function()
						Fire()
					end,
				})
				function Element.setText(Text)
					pcall(function()
						Button:SetText(tostring(Text))
					end)
				end
				function Element.setColor() end
				Element.obsidian = Button

			elseif Type == "switch" then
				Element.on = Data.on == true
				local Toggle = Groupbox:AddToggle(Data.flag and ("Bagrogi_" .. Data.flag) or NewId("Toggle"), {
					Text = tostring(Data.text or "Toggle"),
					-- hovering shows the whole name when a long one gets cut off
					Tooltip = #tostring(Data.text or "") > 30 and tostring(Data.text) or nil,
					Default = Element.on,
					Callback = function(Value)
						Element.on = Value
						Fire(Value)
					end,
				})
				function Element.set(Value)
					Toggle:SetValue(Value == true)
				end
				function Element.setText(Text)
					Toggle:SetText(tostring(Text))
				end
				Element.obsidian = Toggle
				Register(Element, Data)

			elseif Type == "slider" then
				local Min, Max = tonumber(Data.min) or 0, tonumber(Data.max) or 100
				Element.value = math.clamp(tonumber(Data.value) or Min, Min, Max)
				local Slider = Groupbox:AddSlider(Data.flag and ("Bagrogi_" .. Data.flag) or NewId("Slider"), {
					Text = tostring(Data.text or "Slider"),
					Default = Element.value,
					Min = Min,
					Max = Max,
					Rounding = 0,
					-- optional: Data.format(value) -> text shown on the bar instead of "value/max"
					FormatDisplayValue = type(Data.format) == "function" and function(_, Value)
						local Ok, Text = pcall(Data.format, Value)
						return Ok and Text or nil
					end or nil,
					Callback = function(Value)
						Element.value = Value
						Fire(Value)
					end,
				})
				function Element.set(Value)
					Value = tonumber(Value)
					if Value then
						Slider:SetValue(math.clamp(Value, Min, Max))
					end
				end
				function Element.setText(Text)
					Slider:SetText(tostring(Text))
				end
				Element.obsidian = Slider
				Register(Element, Data)

			elseif Type == "textbox" then
				Element.value = tostring(Data.value or "")
				local Input = Groupbox:AddInput(Data.flag and ("Bagrogi_" .. Data.flag) or NewId("Input"), {
					Text = tostring(Data.text or "Text"),
					Default = Element.value,
					Placeholder = tostring(Data.placeholder or "type here"),
					ClearTextOnFocus = false,
					Finished = false,
					Callback = function(Value)
						Value = tostring(Value or "")
						if Value ~= Element.value then
							Element.value = Value
							Fire(Value)
						end
					end,
				})
				-- Obsidian scales box text to fit, so long text turns tiny: keep it a readable size and clip instead
				local Box = Input.Holder and Input.Holder:FindFirstChildWhichIsA("TextBox")
				if Box then
					Box.TextScaled = false
					Box.TextSize = 14
					Box.ClipsDescendants = true
					Box.TextTruncate = Enum.TextTruncate.AtEnd
				end
				function Element.set(Value)
					Value = tostring(Value or "")
					Input:SetValue(Value)
				end
				function Element.setText(Text)
					Input:SetText(tostring(Text))
				end
				Element.obsidian = Input
				Register(Element, Data)

			elseif Type == "color" then
				local Label = Groupbox:AddLabel({ Text = tostring(Data.text or "Color") })
				local Picker = Label:AddColorPicker(NewId("Color"), {
					Default = typeof(Data.color) == "Color3" and Data.color or Color3.new(1, 1, 1),
					Title = tostring(Data.text or "Color"),
					Callback = function(Value)
						Fire(Value)
					end,
				})
				function Element.set(Color)
					if typeof(Color) == "Color3" then
						Picker:SetValueRGB(Color)
					end
				end
				Element.obsidian = Picker

			elseif Type == "dropdown" then
				local Multi = Data.multi == true
				Element.multi = Multi
				Element.selected = Multi and {} or nil
				local Order = {} -- options in the order they were added
				local Applying = false
				local Dropdown
				local function SelectedList(Map)
					local List = {}
					for _, Name in ipairs(Order) do
						if Map[Name] then
							table.insert(List, Name)
						end
					end
					return List
				end
				Dropdown = Groupbox:AddDropdown(Data.flag and ("Bagrogi_" .. Data.flag) or NewId("Dropdown"), {
					Text = tostring(Data.text or "Dropdown"),
					Values = {},
					Multi = Multi,
					AllowNull = true,
					Searchable = true,
					Callback = function(Value)
						if Applying then
							return
						end
						if not Multi then
							Element.selected = Value
							if Value ~= nil then
								Fire(Value)
							end
							return
						end
						-- multi: "Any" means no filter, so it can't be picked together with others
						local Map = type(Value) == "table" and table.clone(Value) or {}
						local HasAny = table.find(Order, "Any") ~= nil
						if HasAny then
							local Before = {}
							for _, Name in ipairs(Element.selected or {}) do
								Before[Name] = true
							end
							local Others = false
							for Name in pairs(Map) do
								if Name ~= "Any" then
									Others = true
								end
							end
							if Map.Any and not Before.Any then
								Map = { Any = true } -- just picked Any: clears the rest
							elseif Map.Any and Others then
								Map.Any = nil -- picked something else: Any goes
							elseif next(Map) == nil then
								Map = { Any = true }
							end
							Applying = true
							Dropdown:SetValue(Map)
							Applying = false
						end
						Element.selected = SelectedList(Map)
						Fire(table.clone(Element.selected))
					end,
				})
				local function Refresh()
					Applying = true
					Dropdown:SetValues(table.clone(Order))
					if Multi then
						local Map = {}
						for _, Name in ipairs(Element.selected or {}) do
							if table.find(Order, Name) then
								Map[Name] = true
							end
						end
						Dropdown:SetValue(Map)
					elseif Element.selected and table.find(Order, Element.selected) then
						Dropdown:SetValue(Element.selected)
					end
					Applying = false
				end
				-- name; multi also takes a list of names or "A,B"
				function Element.set(Value)
					if Multi then
						local Names = {}
						if type(Value) == "table" then
							Names = Value
						elseif type(Value) == "string" then
							for Part in Value:gmatch("[^,]+") do
								table.insert(Names, (Part:gsub("^%s+", ""):gsub("%s+$", "")))
							end
						end
						local Map = {}
						for _, Name in ipairs(Names) do
							if table.find(Order, Name) then
								Map[Name] = true
							end
						end
						if Map.Any or (next(Map) == nil and table.find(Order, "Any")) then
							Map = table.find(Order, "Any") and { Any = true } or {}
						end
						Applying = true
						Dropdown:SetValue(Map)
						Applying = false
						Element.selected = SelectedList(Map)
						Fire(table.clone(Element.selected))
					elseif table.find(Order, Value) then
						Applying = true
						Dropdown:SetValue(Value)
						Applying = false
						Element.selected = Value
						Fire(Value)
					end
				end
				function Element.new(Name)
					Name = tostring(Name)
					local Option = { name = Name }
					if not table.find(Order, Name) then
						table.insert(Order, Name)
						Refresh()
					end
					function Option.Select()
						if Multi then
							local List = table.clone(Element.selected or {})
							if Name == "Any" then
								List = { "Any" }
							elseif not table.find(List, Name) then
								table.insert(List, Name)
							end
							Element.set(List)
						else
							Element.set(Name)
						end
					end
					function Option.Remove()
						local Index = table.find(Order, Name)
						if Index then
							table.remove(Order, Index)
						end
						if Multi then
							local At = table.find(Element.selected or {}, Name)
							if At then
								table.remove(Element.selected, At)
							end
						elseif Element.selected == Name then
							Element.selected = nil
						end
						Refresh()
					end
					Option.Destroy = Option.Remove
					return Option
				end
				function Element.setText(Text)
					Dropdown:SetText(tostring(Text))
				end
				Element.obsidian = Dropdown
				Register(Element, Data)
			else
				warn("[Bagrogi Obsidian] unknown element type: " .. tostring(Type))
				return nil
			end
			return Element
		end
		return Self
	end

	-- tabs: each ImGui folder becomes an Obsidian groupbox, alternating left and right
	function Window.new(TabOptions)
		TabOptions = TabOptions or {}
		local Icons = { Main = "house", ["Auto Farm"] = "wheat", Visuals = "eye", Other = "layout-grid", Dev = "code", Settings = "settings" }
		local Icon = TabOptions.icon or Icons[tostring(TabOptions.text)]
		if Icon and Library.GetIcon and not Library:GetIcon(Icon) then
			Icon = nil -- not in this Obsidian's icon set
		end
		local Tab = { obsidian = ObsidianWindow:AddTab(tostring(TabOptions.text or "Tab"), Icon) }
		local Count = 0
		local Loose -- a groupbox for elements put straight on the tab
		function Tab.new(Type, Data)
			Data = Data or {}
			if Type == "folder" then
				Count += 1
				local Groupbox = Tab.obsidian:AddGroupbox({
					Side = Count % 2 == 1 and "Left" or "Right",
					Name = tostring(Data.text or "Folder"),
				})
				return Container(Groupbox)
			end
			if not Loose then
				Count += 1
				Loose = Container(Tab.obsidian:AddGroupbox({ Side = Count % 2 == 1 and "Left" or "Right", Name = tostring(TabOptions.text or "Tab") }))
			end
			return Loose.new(Type, Data)
		end
		return Tab
	end

	--// Settings tab: config slots, auto save/load, theme, menu key, terminate
	function Window.newSettings(SettingsOptions)
		SettingsOptions = SettingsOptions or {}
		local CanFiles = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"
		local function SafeName(Text)
			return (tostring(Text):gsub("[^%w%-_ ]", ""))
		end
		local RootFolder = SafeName(SettingsOptions.folder or "Bagrogi")
		local HubFolder = RootFolder .. "/" .. SafeName(SettingsOptions.name or Options.text or "Hub")
		local ConfigFolder = HubFolder .. "/configs"
		local MetaFile = HubFolder .. "/settings.json"
		local function EnsureFolder(Path)
			if CanFiles and typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(Path) then
				pcall(makefolder, Path)
			end
		end
		EnsureFolder(RootFolder)
		EnsureFolder(HubFolder)
		EnsureFolder(ConfigFolder)
		local function ReadJson(Path)
			if not CanFiles or not isfile(Path) then
				return nil
			end
			local Ok, Data = pcall(function()
				return HttpService:JSONDecode(readfile(Path))
			end)
			return Ok and Data or nil
		end
		local function WriteJson(Path, Data)
			if CanFiles then
				pcall(writefile, Path, HttpService:JSONEncode(Data))
			end
		end
		local Meta = ReadJson(MetaFile) or {}
		Meta.config = Meta.config or "Slot 1"
		Meta.hideKey = Meta.hideKey or "RightShift"
		local function SaveMeta()
			WriteJson(MetaFile, Meta)
		end
		local Values = type(SettingsOptions.values) == "table" and SettingsOptions.values or {}

		local Tab = ObsidianWindow:AddTab(tostring(SettingsOptions.text or "Settings"), "settings")
		local ConfigBox = Tab:AddGroupbox({ Side = "Left", Name = "Config" })
		local InterfaceBox = Tab:AddGroupbox({ Side = "Right", Name = "Interface" })

		local Status = ConfigBox:AddLabel({ Text = CanFiles and "" or "Saving needs writefile/readfile", DoesWrap = true })
		local Loading = false

		local function ConfigPath(Slot)
			return ConfigFolder .. "/" .. SafeName(Slot) .. ".json"
		end
		local function SaveConfig(Slot)
			Slot = Slot or Meta.config
			local Data = {}
			for Key, Value in pairs(Values) do
				local Kind = typeof(Value)
				if Kind == "boolean" or Kind == "number" or Kind == "string" then
					Data[Key] = Value
				end
			end
			WriteJson(ConfigPath(Slot), Data)
			Status:SetText("Saved " .. Slot)
		end
		local function LoadConfig(Slot)
			Slot = Slot or Meta.config
			local Data = ReadJson(ConfigPath(Slot))
			if not Data then
				Status:SetText("No save in " .. Slot)
				return false
			end
			Loading = true
			for Key, Value in pairs(Data) do
				if Values[Key] ~= nil and typeof(Values[Key]) == typeof(Value) then
					Values[Key] = Value
				end
				local Element = Registry[Key]
				if Element and Element.set then
					pcall(Element.set, Value)
				end
			end
			task.delay(0.3, function()
				Loading = false
			end)
			Status:SetText("Loaded " .. Slot)
			return true
		end
		Window.saveConfig = SaveConfig
		Window.loadConfig = LoadConfig

		local PendingSave = false
		Window._onChanged = function()
			if not Meta.autoSave or Loading or PendingSave then
				return
			end
			PendingSave = true
			task.delay(1, function()
				PendingSave = false
				SaveConfig()
			end)
		end

		local Slots = {}
		for Index = 1, 5 do
			table.insert(Slots, "Slot " .. Index)
		end
		ConfigBox:AddDropdown("BagrogiConfigSlot", {
			Text = "Config",
			Values = Slots,
			Default = table.find(Slots, Meta.config) and Meta.config or "Slot 1",
			Callback = function(Slot)
				if Slot then
					Meta.config = Slot
					SaveMeta()
				end
			end,
		})
		ConfigBox:AddButton({ Text = "Save Config", Func = function()
			SaveConfig()
		end })
		ConfigBox:AddButton({ Text = "Load Config", Func = function()
			LoadConfig()
		end })
		ConfigBox:AddToggle("BagrogiAutoSave", {
			Text = "Auto Save",
			Default = Meta.autoSave == true,
			Callback = function(Value)
				Meta.autoSave = Value
				SaveMeta()
			end,
		})
		ConfigBox:AddToggle("BagrogiAutoLoad", {
			Text = "Auto Load",
			Default = Meta.autoLoad == true,
			Callback = function(Value)
				Meta.autoLoad = Value
				SaveMeta()
			end,
		})

		-- menu key (shared with the ImGui UI's Hide Key)
		local KeyLabel = InterfaceBox:AddLabel("Menu Key")
		KeyLabel:AddKeyPicker("BagrogiMenuKey", { -- returns the label, the picker itself is in Library.Options
			Default = Meta.hideKey,
			Text = "Menu Key",
			Mode = "Toggle",
			NoUI = true,
			ChangedCallback = function(Key)
				local Name = typeof(Key) == "EnumItem" and Key.Name or tostring(Key)
				if Name and Name ~= "" and Name ~= "None" then
					Meta.hideKey = Name
					SaveMeta()
				end
			end,
		})
		Library.ToggleKeybind = Library.Options.BagrogiMenuKey
		InterfaceBox:AddButton({
			Text = "Terminate Script",
			DoubleClick = true, -- click twice to confirm
			Risky = true,
			Func = function()
				if type(SettingsOptions.onTerminate) == "function" then
					pcall(SettingsOptions.onTerminate)
				end
				-- hide now, unload once the "Terminated" notification has been seen (unloading removes notifications)
				Adapter.setHidden(true)
				task.delay(5.5, Adapter.terminate)
			end,
		})
		InterfaceBox:AddLabel({ Text = "Double-click Terminate to stop every farm, ESP and connection and remove the UI.", DoesWrap = true })

		if ThemeManager then
			pcall(function()
				ThemeManager:SetLibrary(Library)
				ThemeManager:SetFolder(RootFolder .. "/obsidian")
				ThemeManager:ApplyToTab(Tab)
			end)
		end

		if Meta.autoLoad then
			task.defer(LoadConfig, Meta.config)
		end
		return Tab
	end

	return Window
end

return Adapter

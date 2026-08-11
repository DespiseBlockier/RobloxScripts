

--LuaAuth

if not la_exists then
    la_exists = false
    script_key                  = "x"
    la_user_note                = "Private"
    la_script_name              = "- Bagrogi Hub"
    la_seconds_left             = math.huge
    la_is_premium               = false
	la_is_ad_key                = false
    la_discord_id               = "0"
    la_executions               = 0

    la_init                     = function(f) f() end
    LPH_JIT                     = function(...) return ... end
    LPH_CRASH                   = function()    return error(debug.traceback()) end
    LPH_ENCNUM                  = function(...) return ... end
    LPH_ENCSTR                  = function(...) return ... end
    LPH_JIT_MAX                 = function(...) return ... end
    LPH_HOOK_FIX                = function(...) return ... end
    LPH_JIT_ULTRA               = function(...) return ... end
    LPH_NO_UPVALUES             = function (f) return(function(...) return f(...) end) end
    LPH_NO_VIRTUALIZE           = function(f) return(function(...) return f(...) end) end
    la_secure_kick              = function(...) game:GetService("Players").LocalPlayer:Kick(...) end
end

--Loading Modules

local MyRepo = "https://raw.githubusercontent.com/DespiseBlockier/RobloxScripts/refs/heads/main/AOTFW"
local BagrogiModulesRepo = "https://raw.githubusercontent.com/DespiseBlockier/RobloxScripts/refs/heads/main/BagrogiModules"

local Engine = loadstring(game:HttpGet(MyRepo .. "/UiLib/MainPink.lua"))()
--local AdonisBypass = loadstring(game:HttpGet(MyRepo .. "/AdonisBypass.lua"))()

local BagrogiHeartBeat = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiHeartBeat.lua"))()
--local BagrogiSounds = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiSounds.lua"))()
local BagrogiNotifier = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiNotifier.lua"))()
local BagrogiWebhooker = loadstring(game:HttpGet(BagrogiModulesRepo .. "/BagrogiWebhooker.lua"))()

--// Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ExperienceService = game:GetService("ExperienceService")
local CollectionService = game:GetService("CollectionService")
local TextChatService = game:GetService("TextChatService")
local GroupService = game:GetService("GroupService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

--// Init
if not game:IsLoaded() then
	game.Loaded:Wait()
end

BagrogiNotifier.Init()

if la_user_note == "Private" or la_user_note == "Dev" then
	AccessLevel = la_user_note
else
	AccessLevel = "Public"
end

local Debug = false
getgenv().AdonisDebug = Debug
local function DebugPrint(Func, ...)
	if Func and Debug then
		Func(...)
	end
end

--// Windows
local Window = Engine.new({
	text = "Bagrogi Hub",
	size = Vector2.new(450, 350),
	color = Color3.fromRGB(255, 133, 162),
	shadow = 0,
})

--// Tabs
local MainTab = Window.new({ text = "Main" })
--local OtherTab = Window.new({ text = "Other" })

--// AccessFunctions

-- Planning 
--[[

-]]

local ActiveElements = {
    --// Folders
    Basic = { Active = true, Desc = ""},


    --[[ Example
	--// Folders
	Basic = { Active = true, Desc = "" },
	AntiFolder = { Active = true, Desc = "" },
	CopFolder = { Active = true, Desc = "" },
	ItemFolder = { Active = true, Desc = "" },
	C4Folder = { Active = true, Desc = "", Access = "Private" },
	RopeFolder = { Active = false, Desc = "", Access = "Private" },
	TpFolder = { Active = true, Desc = "" },
	GunFolder = { Active = true, Desc = "" },
	NpcFolder = { Active = true, Desc = "", Access = "Private" },
	RpgFolder = { Active = true, Desc = "", Access = "Private" },
	CrashFolder = { Active = true, Desc = "", Access = "Private" },
	ExploitApiFunctions = { Active = true, Desc = "", Access = "Private" },

	--// Important Elements
	CasinoCode = { Active = true, Desc = "", Folder = "MainTab" },
	PlayerListDropdown = { Active = true, Desc = "", Folder = "MainTab" },
	AddToWhitelistButton = { Active = true, Desc = "", Folder = "MainTab" },
	PxstaApiConnectedLabel = { Active = true, Desc = "", Folder = "PxstaApiWindow", Access = "Private" },
	ApiUserDropdown = { Active = true, Desc = "", Folder = "PxstaApiWindow", Access = "Private" },

	--// Docks
	DropWeaponDock = { Active = true, Desc = "", Folder = "ItemFolder" },
	RpgNukeDock = { Active = true, Desc = "", Folder = "RpgFolder", Access = "Private" },
	ApiConnectionDock = { Active = true, Desc = "", Folder = "ExploitApiFunctions", Access = "Private" },

	--// Basic Elements
	AlwaysKeycardToggle = { Active = true, Desc = "", Folder = "Basic" },
	SemiGodmode = { Active = true, Desc = "Patched i think :sob:", Folder = "Basic" },
	RejoinServerButton = { Active = true, Desc = "", Folder = "Basic" },
	MakePrivateServerButton = { Active = true, Desc = "", Folder = "Basic", Access = "Private" },

	--// Anti Elements
	AntiArrest = { Active = false, Desc = "Patched sadly", Folder = "AntiFolder"},
	AntiFallDmgSwitch = { Active = true, Desc = "", Folder = "AntiFolder"},
	AntiRagdollSwitch = { Active = true, Desc = "", Folder = "AntiFolder"},
	AntiParachuteSwitch = { Active = true, Desc = "", Folder = "AntiFolder"},

	--// Cop Elements
	ArrestAuraSwitch = { Active = true, Desc = "", Folder = "CopFolder"},
	PickPocketAuraSwitch = { Active = true, Desc = "", Folder = "CopFolder"},
    ]]
}

local function ActiveFeature(Name)
	if not ActiveElements[Name] then
		DebugPrint(print, "Not found: " .. tostring(Name))
		return false
	end
	if not ActiveElements[Name].Active then
		DebugPrint(print, "Not Active: " .. tostring(Name))
		return false
	end
	if ActiveElements[Name] and ActiveElements[Name].Access == "Private" then
			if AccessLevel == "Public" then
				DebugPrint(print, "Cant access: " .. tostring(Name))
				return
			end
		end
	if ActiveElements[Name].Folder and ActiveElements[ActiveElements[Name].Folder] then
		local FolderInfo = ActiveElements[ActiveElements[Name].Folder]
		if FolderInfo.Active == false then
			DebugPrint(print, "Parent Folder not Active: " .. tostring(Name))
			return false
		end
		if FolderInfo.Access and FolderInfo.Access == "Private" then
			if AccessLevel == "Public" then
				DebugPrint(print, "Cant access parent folder: " .. tostring(Name))
				return
			end
		end
	end
	return true
end

local function DefineElement(Name, Function, Type, Data)
	if not ActiveFeature(Name) then
		DebugPrint(print, Name)
		return nil
	end
	if Function.new and Type and Data then
		return Function.new(Type, Data)
	elseif Function.new and Type and Type == "dock" then
		return Function.new(Type)
	end
end

--// Data/Connections
getgenv().Connections = getgenv().Connections or {}
local Connections = getgenv().Connections

local PlayerData = {}
local Client = {}

--// Variables
local LocalPlayer = Players.LocalPlayer
local ShifterHolders = Workspace.WarriorsCandidatesFolder.ShifterHolders

--// Metatables

setmetatable(Client, {
	__index = function(_, k)
		warn(("Key: {%s} not found"):format(k))
	end,
})

--// Modules/Important
Client.Modules = {
}

Client.Functions = {
}

Client.UpValues = {
}

Client.Remotes = {
}

Client.LocalScripts = {
}

--// Elements

-- Folders https://github.com/Singularity5490/rbimgui-2

--[[ Example

Basic = DefineElement(
"Basic", -- element name
 MainTab, -- parent folder
 "folder", -- type
 { -- properties
	text = "Basic Functions",
})

]]

Basic = DefineElement("Basic", MainTab, "folder", {
	text = "Basic Functions",
})


--// Active Code


--// Function

function ClearConnections()
	BagrogiHeartBeat.DisconnectAll()
end

Connections["ClearConnectionsFunction"] = ClearConnections


--// Element Connections


--[[ Example
if ActiveFeature("Basic") then
	if ActiveFeature("UnlockSkillsButton") then
		UnlockSkillsButton.event:Connect(UnlockAllSkills)
	end
	if ActiveFeature("NoInpulseCdToggle") then
		NoInpulseCdToggle.event:Connect(NoInpulseCd)
	end
	if ActiveFeature("FastModeToggle") then
		FastModeToggle.event:Connect(FastMode)
	end
	if ActiveFeature("AutoHoodToggle") then
		AutoHoodToggle.event:Connect(AutoHood)
	end
	if ActiveFeature("InfGasToggle") then
		InfGasToggle.event:Connect(InfGas)
	end
end
]]

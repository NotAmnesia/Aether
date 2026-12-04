--[[
	Config.Settings
	Central place for framework / game settings
]]

local Settings = {
	-- Framework
	Debug = false,
	Prefix = ";", -- Admin command prefix

	-- Data
	AutoSaveInterval = 60, -- seconds
	DataStoreName = "AetherData_v1",

	-- Inventory
	DefaultMaxSlots = 30,

	-- Security
	MaxRemoteRate = 15, -- per second rough limit example

	-- UI
	NotificationDuration = 3,
}

function Settings.Get(key: string)
	return Settings[key]
end

function Settings.Set(key: string, value: any)
	Settings[key] = value
end

return Settings
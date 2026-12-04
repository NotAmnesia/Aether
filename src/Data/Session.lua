--[[
	Data.Session
	Basic per-player session container with dirty tracking
]]

local Session = {}
Session.__index = Session

function Session.new(player: Player, defaultData: {[string]: any})
	return setmetatable({
		Player = player,
		Data = defaultData or {},
		Dirty = false,
		Loaded = false,
	}, Session)
end

function Session:Get(key: string)
	return self.Data[key]
end

function Session:Set(key: string, value: any)
	self.Data[key] = value
	self.Dirty = true
end

function Session:Update(key: string, fn: (any) -> any)
	local current = self.Data[key]
	local newValue = fn(current)
	self.Data[key] = newValue
	self.Dirty = true
	return newValue
end

function Session:MarkClean()
	self.Dirty = false
end

return Session
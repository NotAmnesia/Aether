--[[
	Data.Store
	Lightweight DataStore wrapper with session support
	(Simplified — expand with retries, ordered stores, etc. as needed)
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local Session = require(script.Parent.Session)

local Store = {}
Store.__index = Store

function Store.new(name: string, defaultData: {[string]: any})
	return setmetatable({
		_store = DataStoreService:GetDataStore(name),
		_default = defaultData or {},
		_sessions = {},
	}, Store)
end

function Store:Load(player: Player)
	local key = "Player_" .. player.UserId
	local success, data = pcall(function()
		return self._store:GetAsync(key)
	end)

	local sessionData = if success and typeof(data) == "table" then data else table.clone(self._default)
	local session = Session.new(player, sessionData)
	session.Loaded = true
	self._sessions[player] = session
	return session
end

function Store:GetSession(player: Player)
	return self._sessions[player]
end

function Store:Save(player: Player)
	local session = self._sessions[player]
	if not session or not session.Dirty then
		return
	end

	local key = "Player_" .. player.UserId
	local success, err = pcall(function()
		self._store:SetAsync(key, session.Data)
	end)

	if success then
		session:MarkClean()
	else
		warn("[Aether.Data] Failed to save", player.Name, err)
	end
end

function Store:Release(player: Player)
	self:Save(player)
	self._sessions[player] = nil
end

return Store
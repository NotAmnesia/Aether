--[[
	Cooldown / Debounce utility
]]

local Cooldown = {}
Cooldown.__index = Cooldown

function Cooldown.new(defaultTime: number?)
	return setmetatable({
		_timers = {},
		DefaultTime = defaultTime or 1,
	}, Cooldown)
end

function Cooldown:IsReady(key: string): boolean
	local expire = self._timers[key]
	if not expire then
		return true
	end
	return os.clock() >= expire
end

function Cooldown:Set(key: string, duration: number?)
	duration = duration or self.DefaultTime
	self._timers[key] = os.clock() + duration
end

function Cooldown:Try(key: string, duration: number?): boolean
	if not self:IsReady(key) then
		return false
	end
	self:Set(key, duration)
	return true
end

function Cooldown:GetRemaining(key: string): number
	local expire = self._timers[key]
	if not expire then
		return 0
	end
	return math.max(0, expire - os.clock())
end

function Cooldown:Clear(key: string?)
	if key then
		self._timers[key] = nil
	else
		table.clear(self._timers)
	end
end

return Cooldown
--[[
	Aether Core
	Bootstrap + lightweight service locator
]]

local Aether = {
	_services = {},
	_started = false,
}

function Aether:Register(name: string, service: any)
	assert(typeof(name) == "string", "Service name must be a string")
	assert(self._services[name] == nil, `Service already registered: {name}`)
	self._services[name] = service
end

function Aether:Get(name: string)
	local service = self._services[name]
	assert(service, `Service not found: {name}`)
	return service
end

function Aether:Start()
	if self._started then
		return
	end
	self._started = true

	-- Initialize services that have an Init method
	for name, service in self._services do
		if typeof(service.Init) == "function" then
			service:Init()
		end
	end

	-- Start services that have a Start method
	for name, service in self._services do
		if typeof(service.Start) == "function" then
			task.spawn(function()
				service:Start()
			end)
		end
	end

	print("[Aether] Framework started")
end

return Aether
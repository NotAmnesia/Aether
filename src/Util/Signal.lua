--[[
	Signal
	Lightweight custom signal implementation
]]

local Signal = {}
Signal.__index = Signal

function Signal.new()
	return setmetatable({
		_connections = {},
	}, Signal)
end

function Signal:Connect(fn)
	local connection = {
		Connected = true,
		Disconnect = function(self)
			self.Connected = false
		end,
		_fn = fn,
	}
	table.insert(self._connections, connection)
	return connection
end

function Signal:Fire(...)
	for _, connection in self._connections do
		if connection.Connected then
			task.spawn(connection._fn, ...)
		end
	end
end

function Signal:Destroy()
	for _, connection in self._connections do
		connection.Connected = false
	end
	self._connections = {}
end

return Signal
--[[
	Maid
	Simple cleanup utility (tracks connections, instances, functions)
]]

local Maid = {}
Maid.__index = Maid

function Maid.new()
	return setmetatable({
		_tasks = {},
	}, Maid)
end

function Maid:Give(task)
	if not task then
		return
	end
	table.insert(self._tasks, task)
	return task
end

function Maid:DoCleaning()
	local tasks = self._tasks
	self._tasks = {}

	for _, task in tasks do
		local t = typeof(task)
		if t == "RBXScriptConnection" then
			task:Disconnect()
		elseif t == "Instance" then
			task:Destroy()
		elseif t == "function" then
			task()
		elseif t == "table" and typeof(task.Destroy) == "function" then
			task:Destroy()
		end
	end
end

function Maid:Destroy()
	self:DoCleaning()
end

return Maid
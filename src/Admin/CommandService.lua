--[[
	Admin.CommandService
	Extensible command framework
]]

local CommandService = {
	_commands = {},
	Prefix = ";",
}

function CommandService:Register(name: string, info: {
	Description: string?,
	Permission: string?,
	Execute: (player: Player, args: {string}) -> ()
})
	self._commands[string.lower(name)] = info
end

function CommandService:Get(name: string)
	return self._commands[string.lower(name)]
end

function CommandService:GetAll()
	return self._commands
end

function CommandService:Process(player: Player, message: string)
	if not string.match(message, "^" .. self.Prefix) then
		return false
	end

	local withoutPrefix = string.sub(message, #self.Prefix + 1)
	local split = string.split(withoutPrefix, " ")
	local commandName = string.lower(split[1] or "")
	local args = {}
	for i = 2, #split do
		table.insert(args, split[i])
	end

	local command = self._commands[commandName]
	if not command then
		return false
	end

	-- Basic permission hook (expand later)
	-- if command.Permission and not hasPermission(player, command.Permission) then return end

	task.spawn(function()
		command.Execute(player, args)
	end)

	return true
end

return CommandService
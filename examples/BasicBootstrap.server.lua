--[[
	Example Server Bootstrap
	Place this in ServerScriptService
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Adjust path as needed
local Aether = require(ReplicatedStorage:WaitForChild("Aether"):WaitForChild("Core"))

-- Register systems
local CommandService = require(ReplicatedStorage.Aether.Admin.CommandService)
Aether:Register("Commands", CommandService)

-- Example command
CommandService:Register("ping", {
	Description = "Responds with pong",
	Execute = function(player, args)
		print(player.Name, "pinged")
	end,
})

Aether:Start()
print("[Example] Server bootstrap complete")
--[[
	Moderation command pack
]]

local ModerationCommands = {}

function ModerationCommands.Register(CommandService)
	CommandService:Register("kick", {
		Description = "Kick a player | ;kick Username Reason",
		Execute = function(player, args)
			local targetName = args[1]
			if not targetName then return end

			local reason = table.concat(args, " ", 2) or "No reason provided"
			for _, p in game:GetService("Players"):GetPlayers() do
				if string.lower(p.Name) == string.lower(targetName) then
					p:Kick(reason)
					return
				end
			end
		end,
	})

	CommandService:Register("kill", {
		Description = "Kill a player | ;kill Username",
		Execute = function(player, args)
			local targetName = args[1]
			if not targetName then return end

			for _, p in game:GetService("Players"):GetPlayers() do
				if string.lower(p.Name) == string.lower(targetName) then
					local character = p.Character
					if character then
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoid then
							humanoid.Health = 0
						end
					end
					return
				end
			end
		end,
	})

	CommandService:Register("respawn", {
		Description = "Respawn a player | ;respawn Username",
		Execute = function(player, args)
			local targetName = args[1] or player.Name
			for _, p in game:GetService("Players"):GetPlayers() do
				if string.lower(p.Name) == string.lower(targetName) then
					p:LoadCharacter()
					return
				end
			end
		end,
	})

	CommandService:Register("god", {
		Description = "Toggle god mode on yourself",
		Execute = function(player, args)
			local character = player.Character
			if not character then return end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoid then return end

			if humanoid.MaxHealth > 10000 then
				humanoid.MaxHealth = 100
				humanoid.Health = 100
			else
				humanoid.MaxHealth = 99999
				humanoid.Health = 99999
			end
		end,
	})
end

return ModerationCommands
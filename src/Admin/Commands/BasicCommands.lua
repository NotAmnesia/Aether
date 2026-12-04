--[[
	Basic admin commands example pack
	Register these through CommandService
]]

local BasicCommands = {}

function BasicCommands.Register(CommandService)
	CommandService:Register("help", {
		Description = "Shows available commands",
		Execute = function(player, args)
			print("[Aether] Commands for", player.Name)
			for name, info in CommandService:GetAll() do
				print(" -", name, info.Description or "")
			end
		end,
	})

	CommandService:Register("speed", {
		Description = "Set walkspeed | ;speed 25",
		Execute = function(player, args)
			local speed = tonumber(args[1]) or 16
			local character = player.Character
			if not character then return end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.WalkSpeed = speed
			end
		end,
	})

	CommandService:Register("jump", {
		Description = "Set jump power | ;jump 50",
		Execute = function(player, args)
			local power = tonumber(args[1]) or 50
			local character = player.Character
			if not character then return end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.JumpPower = power
			end
		end,
	})

	CommandService:Register("tp", {
		Description = "Teleport to player | ;tp Username",
		Execute = function(player, args)
			local targetName = args[1]
			if not targetName then return end

			local target
			for _, p in game:GetService("Players"):GetPlayers() do
				if string.lower(p.Name) == string.lower(targetName) then
					target = p
					break
				end
			end

			if not target or not target.Character or not player.Character then return end
			local root = player.Character:FindFirstChild("HumanoidRootPart")
			local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
			if root and targetRoot then
				root.CFrame = targetRoot.CFrame + Vector3.new(3, 0, 0)
			end
		end,
	})
end

return BasicCommands
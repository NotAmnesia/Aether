--[[
	PlayerService
	Common player helpers
]]

local Players = game:GetService("Players")

local PlayerService = {}

function PlayerService.GetPlayers(): {Player}
	return Players:GetPlayers()
end

function PlayerService.GetPlayerByName(name: string): Player?
	for _, player in Players:GetPlayers() do
		if string.lower(player.Name) == string.lower(name) then
			return player
		end
	end
	return nil
end

function PlayerService.GetPlayerByUserId(userId: number): Player?
	return Players:GetPlayerByUserId(userId)
end

function PlayerService.IsInGame(player: Player): boolean
	return player and player.Parent == Players
end

function PlayerService.GetCharacter(player: Player): Model?
	return player.Character
end

function PlayerService.SafeGetHumanoid(player: Player): Humanoid?
	local character = player.Character
	if not character then
		return nil
	end
	return character:FindFirstChildOfClass("Humanoid")
end

return PlayerService
--[[
	Character utilities
]]

local CharacterUtil = {}

function CharacterUtil.GetHumanoid(character: Model): Humanoid?
	return character:FindFirstChildOfClass("Humanoid")
end

function CharacterUtil.GetRoot(character: Model): BasePart?
	return character:FindFirstChild("HumanoidRootPart") :: BasePart?
end

function CharacterUtil.IsAlive(character: Model): boolean
	local humanoid = CharacterUtil.GetHumanoid(character)
	return humanoid ~= nil and humanoid.Health > 0
end

function CharacterUtil.WaitForCharacter(player: Player): Model
	local character = player.Character
	if character and character.Parent then
		return character
	end
	return player.CharacterAdded:Wait()
end

return CharacterUtil
--[[
	SoundService
	Simple sound playback helpers
]]

local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")

local Sound = {}

function Sound.Play(soundId: string, parent: Instance?, properties: {[string]: any}?)
	local sound = Instance.new("Sound")
	sound.SoundId = soundId

	if properties then
		for k, v in properties do
			sound[k] = v
		end
	end

	sound.Parent = parent or SoundService
	sound:Play()

	sound.Ended:Connect(function()
		sound:Destroy()
	end)

	-- Safety cleanup
	Debris:AddItem(sound, (sound.TimeLength > 0 and sound.TimeLength + 1) or 10)
	return sound
end

function Sound.PlayAt(soundId: string, position: Vector3, properties: {[string]: any}?)
	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.Transparency = 1
	part.Size = Vector3.new(0.1, 0.1, 0.1)
	part.Position = position
	part.Parent = workspace

	local sound = Sound.Play(soundId, part, properties)
	sound.Ended:Connect(function()
		part:Destroy()
	end)

	return sound
end

return Sound
--[[
	Effects.VFX
	Simple visual feedback helpers
]]

local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")

local VFX = {}

function VFX.Flash(part: BasePart, color: Color3?, duration: number?)
	color = color or Color3.new(1, 1, 1)
	duration = duration or 0.25

	local original = part.Color
	part.Color = color
	task.delay(duration, function()
		if part and part.Parent then
			part.Color = original
		end
	end)
end

function VFX.Pulse(part: BasePart, scale: number?, duration: number?)
	scale = scale or 1.15
	duration = duration or 0.3

	local original = part.Size
	local target = original * scale

	local tweenInfo = TweenInfo.new(duration / 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local up = TweenService:Create(part, tweenInfo, {Size = target})
	local down = TweenService:Create(part, tweenInfo, {Size = original})

	up:Play()
	up.Completed:Connect(function()
		down:Play()
	end)
end

function VFX.SpawnPart(cframe: CFrame, size: Vector3, color: Color3?, lifetime: number?)
	color = color or Color3.fromRGB(255, 100, 180)
	lifetime = lifetime or 1

	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.CastShadow = false
	part.Material = Enum.Material.Neon
	part.Color = color
	part.Size = size
	part.CFrame = cframe
	part.Parent = workspace

	Debris:AddItem(part, lifetime)
	return part
end

function VFX.FadeOut(instance: Instance, duration: number?)
	duration = duration or 0.4
	if instance:IsA("BasePart") then
		local tween = TweenService:Create(instance, TweenInfo.new(duration), {
			Transparency = 1
		})
		tween:Play()
		tween.Completed:Connect(function()
			instance:Destroy()
		end)
	end
end

return VFX
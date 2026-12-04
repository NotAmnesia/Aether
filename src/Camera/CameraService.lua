--[[
	CameraService
	Common camera utilities (client-side)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local CameraService = {}

local camera = workspace.CurrentCamera
local player = Players.LocalPlayer

function CameraService.Shake(intensity: number?, duration: number?)
	intensity = intensity or 1
	duration = duration or 0.4

	local start = os.clock()
	local connection
	connection = RunService.RenderStepped:Connect(function()
		local elapsed = os.clock() - start
		if elapsed >= duration then
			connection:Disconnect()
			return
		end

		local progress = elapsed / duration
		local fade = 1 - progress
		local offset = Vector3.new(
			(math.random() - 0.5) * intensity * fade,
			(math.random() - 0.5) * intensity * fade,
			(math.random() - 0.5) * intensity * fade * 0.5
		)
		camera.CFrame = camera.CFrame * CFrame.new(offset)
	end)
end

function CameraService.SetFOV(fov: number, duration: number?)
	duration = duration or 0.3
	local tween = TweenService:Create(camera, TweenInfo.new(duration, Enum.EasingStyle.Quad), {
		FieldOfView = fov
	})
	tween:Play()
	return tween
end

function CameraService.ResetFOV(duration: number?)
	return CameraService.SetFOV(70, duration)
end

function CameraService.LookAt(position: Vector3, duration: number?)
	duration = duration or 0.4
	local current = camera.CFrame
	local target = CFrame.lookAt(current.Position, position)
	local tween = TweenService:Create(camera, TweenInfo.new(duration, Enum.EasingStyle.Quad), {
		CFrame = target
	})
	tween:Play()
	return tween
end

return CameraService
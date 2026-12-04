--[[
	UI.Notification
	Simple client-side notification helper
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Notification = {}

local function getGui()
	local player = Players.LocalPlayer
	local gui = player:WaitForChild("PlayerGui")
	local existing = gui:FindFirstChild("AetherNotifications")
	if existing then
		return existing
	end

	local screen = Instance.new("ScreenGui")
	screen.Name = "AetherNotifications"
	screen.ResetOnSpawn = false
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screen.Parent = gui

	local list = Instance.new("Frame")
	list.Name = "List"
	list.Size = UDim2.new(0, 320, 1, 0)
	list.Position = UDim2.new(1, -340, 0, 20)
	list.BackgroundTransparency = 1
	list.Parent = screen

	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 8)
	layout.VerticalAlignment = Enum.VerticalAlignment.Top
	layout.Parent = list

	return screen
end

function Notification.Show(text: string, duration: number?)
	duration = duration or 3

	local gui = getGui()
	local list = gui.List

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 52)
	frame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
	frame.BorderSizePixel = 0
	frame.Parent = list

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -24, 1, 0)
	label.Position = UDim2.new(0, 12, 0, 0)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamMedium
	label.TextSize = 15
	label.TextColor3 = Color3.fromRGB(240, 240, 245)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = text
	label.Parent = frame

	frame.BackgroundTransparency = 1
	label.TextTransparency = 1

	TweenService:Create(frame, TweenInfo.new(0.25), {BackgroundTransparency = 0.15}):Play()
	TweenService:Create(label, TweenInfo.new(0.25), {TextTransparency = 0}):Play()

	task.delay(duration, function()
		local t1 = TweenService:Create(frame, TweenInfo.new(0.3), {BackgroundTransparency = 1})
		local t2 = TweenService:Create(label, TweenInfo.new(0.3), {TextTransparency = 1})
		t1:Play()
		t2:Play()
		t1.Completed:Wait()
		frame:Destroy()
	end)
end

return Notification
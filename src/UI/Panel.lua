--[[
	UI.Panel
	Simple panel / frame factory
]]

local Panel = {}

function Panel.Create(props: {
	Size: UDim2?,
	Position: UDim2?,
	Parent: Instance?,
	BackgroundColor: Color3?,
	Transparency: number?,
	CornerRadius: number?,
})
	local frame = Instance.new("Frame")
	frame.Name = "AetherPanel"
	frame.Size = props.Size or UDim2.fromOffset(300, 200)
	frame.Position = props.Position or UDim2.fromScale(0.5, 0.5)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.BackgroundColor3 = props.BackgroundColor or Color3.fromRGB(24, 24, 28)
	frame.BackgroundTransparency = props.Transparency or 0.1
	frame.BorderSizePixel = 0

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, props.CornerRadius or 12)
	corner.Parent = frame

	if props.Parent then
		frame.Parent = props.Parent
	end

	return frame
end

return Panel
--[[
	UI.Button
	Simple styled button factory
]]

local Button = {}

function Button.Create(props: {
	Text: string?,
	Size: UDim2?,
	Position: UDim2?,
	Parent: Instance?,
	BackgroundColor: Color3?,
	TextColor: Color3?,
	CornerRadius: number?,
})
	local btn = Instance.new("TextButton")
	btn.Name = "AetherButton"
	btn.Size = props.Size or UDim2.fromOffset(140, 42)
	btn.Position = props.Position or UDim2.fromScale(0.5, 0.5)
	btn.AnchorPoint = Vector2.new(0.5, 0.5)
	btn.BackgroundColor3 = props.BackgroundColor or Color3.fromRGB(244, 114, 182)
	btn.TextColor3 = props.TextColor or Color3.new(1, 1, 1)
	btn.Text = props.Text or "Button"
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 15
	btn.AutoButtonColor = true
	btn.BorderSizePixel = 0

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, props.CornerRadius or 10)
	corner.Parent = btn

	if props.Parent then
		btn.Parent = props.Parent
	end

	return btn
end

return Button
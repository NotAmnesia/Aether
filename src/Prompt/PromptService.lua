--[[
	PromptService
	ProximityPrompt helpers
]]

local PromptService = {}

function PromptService.Create(props: {
	Parent: Instance,
	ActionText: string?,
	ObjectText: string?,
	HoldDuration: number?,
	MaxActivationDistance: number?,
	RequiresLineOfSight: boolean?,
	KeyboardKeyCode: Enum.KeyCode?,
})
	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = props.ActionText or "Interact"
	prompt.ObjectText = props.ObjectText or ""
	prompt.HoldDuration = props.HoldDuration or 0
	prompt.MaxActivationDistance = props.MaxActivationDistance or 10
	prompt.RequiresLineOfSight = if props.RequiresLineOfSight ~= nil then props.RequiresLineOfSight else true
	prompt.KeyboardKeyCode = props.KeyboardKeyCode or Enum.KeyCode.E
	prompt.Parent = props.Parent
	return prompt
end

function PromptService.OnTriggered(prompt: ProximityPrompt, callback: (player: Player) -> ())
	return prompt.Triggered:Connect(callback)
end

return PromptService
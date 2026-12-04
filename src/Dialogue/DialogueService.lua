--[[
	DialogueService
	Simple linear / choice dialogue system (data-driven)
]]

local DialogueService = {
	_active = {}, -- [player] = current node
}

--[[
	Dialogue definition example:
	{
		Id = "start",
		Text = "Hello traveler.",
		Choices = {
			{ Text = "Who are you?", Next = "who" },
			{ Text = "Goodbye", Next = nil }
		}
	}
]]

function DialogueService:Start(player: Player, dialogueTree: {[string]: any}, startId: string?)
	startId = startId or "start"
	local node = dialogueTree[startId]
	if not node then return false end

	self._active[player] = {
		Tree = dialogueTree,
		Current = startId,
	}
	return node
end

function DialogueService:GetCurrent(player: Player)
	local state = self._active[player]
	if not state then return nil end
	return state.Tree[state.Current]
end

function DialogueService:Choose(player: Player, choiceIndex: number)
	local state = self._active[player]
	if not state then return nil end

	local node = state.Tree[state.Current]
	if not node or not node.Choices then return nil end

	local choice = node.Choices[choiceIndex]
	if not choice then return nil end

	if not choice.Next then
		self._active[player] = nil
		return nil -- dialogue ended
	end

	state.Current = choice.Next
	return state.Tree[state.Current]
end

function DialogueService:End(player: Player)
	self._active[player] = nil
end

return DialogueService
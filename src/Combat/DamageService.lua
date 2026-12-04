--[[
	Combat.DamageService
	Centralized damage application with hooks
]]

local DamageService = {
	_multipliers = {},
}

function DamageService:Apply(targetHumanoid: Humanoid, amount: number, source: Player?)
	if not targetHumanoid or targetHumanoid.Health <= 0 then
		return
	end

	local final = amount

	-- Apply any registered multipliers
	for _, fn in self._multipliers do
		final = fn(final, targetHumanoid, source) or final
	end

	final = math.max(0, final)
	targetHumanoid:TakeDamage(final)
	return final
end

function DamageService:RegisterMultiplier(fn: (number, Humanoid, Player?) -> number)
	table.insert(self._multipliers, fn)
end

function DamageService:Heal(targetHumanoid: Humanoid, amount: number)
	if not targetHumanoid then return end
	targetHumanoid.Health = math.min(targetHumanoid.MaxHealth, targetHumanoid.Health + amount)
end

function DamageService:SetMaxHealth(humanoid: Humanoid, value: number)
	humanoid.MaxHealth = value
	humanoid.Health = math.min(humanoid.Health, value)
end

return DamageService
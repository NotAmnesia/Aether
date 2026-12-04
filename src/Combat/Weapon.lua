--[[
	Combat.Weapon
	Basic weapon template / helper
]]

local Weapon = {}
Weapon.__index = Weapon

function Weapon.new(config: {
	Name: string,
	Damage: number,
	Cooldown: number,
	Range: number?,
})
	return setmetatable({
		Name = config.Name or "Weapon",
		Damage = config.Damage or 10,
		Cooldown = config.Cooldown or 0.5,
		Range = config.Range or 10,
		LastFire = 0,
	}, Weapon)
end

function Weapon:CanFire(): boolean
	return os.clock() - self.LastFire >= self.Cooldown
end

function Weapon:Fire()
	if not self:CanFire() then
		return false
	end
	self.LastFire = os.clock()
	return true
end

return Weapon
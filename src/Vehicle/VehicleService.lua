--[[
	VehicleService
	Basic vehicle enter / exit + speed helpers
]]

local VehicleService = {
	_occupants = {}, -- [vehicle] = player
}

function VehicleService:Enter(player: Player, vehicle: Model, seat: BasePart?)
	if self._occupants[vehicle] then
		return false, "Already occupied"
	end

	local character = player.Character
	if not character then return false end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return false end

	local targetSeat = seat or vehicle:FindFirstChildWhichIsA("VehicleSeat") or vehicle:FindFirstChildWhichIsA("Seat")
	if not targetSeat then return false, "No seat found" end

	targetSeat:Sit(humanoid)
	self._occupants[vehicle] = player
	return true
end

function VehicleService:Exit(player: Player)
	for vehicle, occupant in self._occupants do
		if occupant == player then
			local character = player.Character
			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					humanoid.Sit = false
				end
			end
			self._occupants[vehicle] = nil
			return true
		end
	end
	return false
end

function VehicleService:GetDriver(vehicle: Model): Player?
	return self._occupants[vehicle]
end

function VehicleService:IsOccupied(vehicle: Model): boolean
	return self._occupants[vehicle] ~= nil
end

return VehicleService
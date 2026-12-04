--[[
	Combat.Hitbox
	Simple hitbox helpers
]]

local Hitbox = {}

function Hitbox.GetPartsInBox(cframe: CFrame, size: Vector3, overlapParams: OverlapParams?): {BasePart}
	return workspace:GetPartBoundsInBox(cframe, size, overlapParams)
end

function Hitbox.GetPartsInRadius(position: Vector3, radius: number, overlapParams: OverlapParams?): {BasePart}
	return workspace:GetPartBoundsInRadius(position, radius, overlapParams)
end

function Hitbox.CreateParams(filterType: Enum.RaycastFilterType?, list: {Instance}?)
	local params = OverlapParams.new()
	params.FilterType = filterType or Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = list or {}
	return params
end

function Hitbox.GetHumanoidsInRadius(position: Vector3, radius: number, exclude: {Instance}?): {Humanoid}
	local params = Hitbox.CreateParams(Enum.RaycastFilterType.Exclude, exclude)
	local parts = Hitbox.GetPartsInRadius(position, radius, params)
	local humanoids = {}
	local seen = {}

	for _, part in parts do
		local model = part:FindFirstAncestorOfClass("Model")
		if model and not seen[model] then
			local humanoid = model:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.Health > 0 then
				seen[model] = true
				table.insert(humanoids, humanoid)
			end
		end
	end

	return humanoids
end

return Hitbox
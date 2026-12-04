--[[
	Raycast helpers
]]

local Raycast = {}

function Raycast.FromTo(origin: Vector3, target: Vector3, params: RaycastParams?): RaycastResult?
	local direction = target - origin
	return workspace:Raycast(origin, direction, params)
end

function Raycast.FromDirection(origin: Vector3, direction: Vector3, params: RaycastParams?): RaycastResult?
	return workspace:Raycast(origin, direction, params)
end

function Raycast.Down(origin: Vector3, distance: number?, params: RaycastParams?): RaycastResult?
	distance = distance or 50
	return workspace:Raycast(origin, Vector3.new(0, -distance, 0), params)
end

function Raycast.CreateParams(filterType: Enum.RaycastFilterType?, filterList: {Instance}?)
	local params = RaycastParams.new()
	params.FilterType = filterType or Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = filterList or {}
	return params
end

return Raycast
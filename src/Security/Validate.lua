--[[
	Security.Validate
	Basic remote argument validation helpers
]]

local Validate = {}

function Validate.IsPlayer(value: any): boolean
	return typeof(value) == "Instance" and value:IsA("Player")
end

function Validate.IsCharacter(value: any): boolean
	return typeof(value) == "Instance" and value:IsA("Model") and value:FindFirstChildOfClass("Humanoid") ~= nil
end

function Validate.IsNumber(value: any, min: number?, max: number?): boolean
	if typeof(value) ~= "number" then
		return false
	end
	if min and value < min then
		return false
	end
	if max and value > max then
		return false
	end
	return true
end

function Validate.IsString(value: any, maxLength: number?): boolean
	if typeof(value) ~= "string" then
		return false
	end
	if maxLength and #value > maxLength then
		return false
	end
	return true
end

function Validate.IsInRange(value: number, min: number, max: number): boolean
	return value >= min and value <= max
end

return Validate
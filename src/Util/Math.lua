--[[
	Math helpers
]]

local Math = {}

function Math.Lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

function Math.Clamp(n: number, min: number, max: number): number
	return math.max(min, math.min(max, n))
end

function Math.Map(value: number, inMin: number, inMax: number, outMin: number, outMax: number): number
	return outMin + (value - inMin) * (outMax - outMin) / (inMax - inMin)
end

function Math.Round(n: number, decimals: number?): number
	local mult = 10 ^ (decimals or 0)
	return math.floor(n * mult + 0.5) / mult
end

return Math
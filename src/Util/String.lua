--[[
	String utilities
]]

local String = {}

function String.Trim(s: string): string
	return string.match(s, "^%s*(.-)%s*$") or s
end

function String.Split(s: string, sep: string?): {string}
	sep = sep or "%s"
	local result = {}
	for str in string.gmatch(s, "([^" .. sep .. "]+)") do
		table.insert(result, str)
	end
	return result
end

function String.StartsWith(s: string, prefix: string): boolean
	return string.sub(s, 1, #prefix) == prefix
end

function String.EndsWith(s: string, suffix: string): boolean
	return string.sub(s, -#suffix) == suffix
end

function String.Title(s: string): string
	return string.gsub(s, "(%a)([%w_']*)", function(first, rest)
		return string.upper(first) .. string.lower(rest)
	end)
end

return String
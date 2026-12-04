--[[
	Table utilities
]]

local Table = {}

function Table.Copy(t)
	local n = {}
	for k, v in t do
		n[k] = v
	end
	return n
end

function Table.DeepCopy(t)
	if typeof(t) ~= "table" then
		return t
	end
	local n = {}
	for k, v in t do
		n[Table.DeepCopy(k)] = Table.DeepCopy(v)
	end
	return n
end

function Table.Count(t)
	local c = 0
	for _ in t do
		c += 1
	end
	return c
end

function Table.Find(t, value)
	for k, v in t do
		if v == value then
			return k
		end
	end
	return nil
end

function Table.Merge(a, b)
	local n = Table.Copy(a)
	for k, v in b do
		n[k] = v
	end
	return n
end

return Table
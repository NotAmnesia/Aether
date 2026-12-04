--[[
	InventoryService
	Simple modular inventory system
]]

local InventoryService = {}
InventoryService.__index = InventoryService

function InventoryService.new(maxSlots: number?)
	return setmetatable({
		Items = {},
		MaxSlots = maxSlots or 30,
	}, InventoryService)
end

function InventoryService:AddItem(itemId: string, amount: number?)
	amount = amount or 1
	local current = self.Items[itemId] or 0
	self.Items[itemId] = current + amount
	return self.Items[itemId]
end

function InventoryService:RemoveItem(itemId: string, amount: number?)
	amount = amount or 1
	local current = self.Items[itemId] or 0
	if current < amount then
		return false
	end
	self.Items[itemId] = current - amount
	if self.Items[itemId] <= 0 then
		self.Items[itemId] = nil
	end
	return true
end

function InventoryService:HasItem(itemId: string, amount: number?): boolean
	amount = amount or 1
	return (self.Items[itemId] or 0) >= amount
end

function InventoryService:GetAmount(itemId: string): number
	return self.Items[itemId] or 0
end

function InventoryService:GetAll()
	return table.clone(self.Items)
end

function InventoryService:Clear()
	table.clear(self.Items)
end

return InventoryService
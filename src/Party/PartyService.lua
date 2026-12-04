--[[
	PartyService
	Simple party / squad system
]]

local PartyService = {
	_parties = {}, -- [leaderUserId] = { leader, members = {Player} }
	MaxSize = 4,
}

function PartyService:Create(leader: Player)
	if self:GetParty(leader) then
		return nil, "Already in a party"
	end

	local party = {
		Leader = leader,
		Members = {leader},
	}
	self._parties[leader.UserId] = party
	return party
end

function PartyService:GetParty(player: Player)
	for _, party in self._parties do
		for _, member in party.Members do
			if member == player then
				return party
			end
		end
	end
	return nil
end

function PartyService:Invite(leader: Player, target: Player)
	local party = self:GetParty(leader)
	if not party or party.Leader ~= leader then
		return false, "Not party leader"
	end
	if #party.Members >= self.MaxSize then
		return false, "Party full"
	end
	if self:GetParty(target) then
		return false, "Target already in a party"
	end

	table.insert(party.Members, target)
	return true
end

function PartyService:Leave(player: Player)
	local party = self:GetParty(player)
	if not party then return false end

	for i, member in party.Members do
		if member == player then
			table.remove(party.Members, i)
			break
		end
	end

	if #party.Members == 0 or party.Leader == player then
		-- Disband
		self._parties[party.Leader.UserId] = nil
	end

	return true
end

function PartyService:GetMembers(player: Player): {Player}
	local party = self:GetParty(player)
	return party and table.clone(party.Members) or {}
end

return PartyService
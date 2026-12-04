--[[
	Network.Remote
	Simple safe remote wrapper patterns
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remote = {}

local function getFolder()
	local folder = ReplicatedStorage:FindFirstChild("AetherRemotes")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "AetherRemotes"
		folder.Parent = ReplicatedStorage
	end
	return folder
end

function Remote.Event(name: string)
	local folder = getFolder()
	local existing = folder:FindFirstChild(name)
	if existing then
		return existing
	end

	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = folder
	return remote
end

function Remote.Function(name: string)
	local folder = getFolder()
	local existing = folder:FindFirstChild(name)
	if existing then
		return existing
	end

	local remote = Instance.new("RemoteFunction")
	remote.Name = name
	remote.Parent = folder
	return remote
end

return Remote
--!strict
-- Which Net.Fx events this client draws. Combat Fx go to every client, but the Rifts sit far apart:
-- hits and kills in another player's arena only used up the own brick budget and created instances
-- nobody could see. Events without a position, or caused by the own hero, always count.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Feel = require(ReplicatedStorage.Shared.Feel)

local Relevance = {}

function Relevance.near(data: { [any]: any }): boolean
	local pos = data.pos
	if typeof(pos) ~= "Vector3" then
		return true
	end
	local player = Players.LocalPlayer
	if player and (data.by == player.UserId or data.who == player.UserId) then
		return true
	end
	local camera = workspace.CurrentCamera
	if not camera then
		return true
	end
	return (pos - camera.Focus.Position).Magnitude <= Feel.FX_RANGE
end

return Relevance

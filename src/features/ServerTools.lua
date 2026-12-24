local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local ServerTools = {}

function ServerTools.CopyJobId()
	if type(setclipboard) == "function" then
		setclipboard(tostring(game.JobId))
		return true
	end
	return false
end

function ServerTools.Rejoin()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer)
end

function ServerTools.JoinJobId(jobId: string)
	local clean = string.match(jobId or "", "%S+")
	if clean and #clean > 0 then
		TeleportService:TeleportToPlaceInstance(game.PlaceId, clean, Players.LocalPlayer)
		return true
	end
	return false
end

function ServerTools.Hop(mode: string)
	local req = (type(syn) == "table" and syn.request) or (type(http_request) == "function" and http_request) or request
	if type(req) ~= "function" then
		ServerTools.Rejoin()
		return
	end
	local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
	local ok, res = pcall(function()
		return req({ Url = url, Method = "GET" })
	end)
	if not ok or not res or not res.Body then
		ServerTools.Rejoin()
		return
	end
	local data = HttpService:JSONDecode(res.Body)
	local servers = (type(data) == "table" and data.data) or {}
	local candidates = {}
	for _, s in ipairs(servers) do
		if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 99) then
			table.insert(candidates, s)
		end
	end
	if #candidates == 0 then
		ServerTools.Rejoin()
		return
	end
	table.sort(candidates, function(a, b)
		if mode == "Đông người nhất" then
			return (a.playing or 0) > (b.playing or 0)
		end
		return (a.playing or 0) < (b.playing or 0)
	end)
	TeleportService:TeleportToPlaceInstance(game.PlaceId, candidates[1].id, Players.LocalPlayer)
end

return ServerTools

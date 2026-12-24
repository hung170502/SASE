local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local NetReader = {}

local function decodeJsonSafe(raw: any): { any }
	if type(raw) ~= "string" or raw == "" then
		return {}
	end
	local ok, res = pcall(function()
		return HttpService:JSONDecode(raw)
	end)
	return (ok and type(res) == "table") and res or {}
end

local function parseEntry(str: string)
	local parts = string.split(str, "|")
	return {
		id = parts[1] or "",
		weight = tonumber(parts[2]) or 0,
		mutation = (parts[3] and parts[3] ~= "") and parts[3] or "Normal",
	}
end

function NetReader.GetPlayerSnapshot(plr: Player)
	local penRaw = decodeJsonSafe(plr:GetAttribute("Pen"))
	local eggsRaw = decodeJsonSafe(plr:GetAttribute("StoredEggs"))
	local invRaw = decodeJsonSafe(plr:GetAttribute("Inventory"))

	local petsInPen, eggsInPen = {}, {}
	for _, item in ipairs(penRaw) do
		if item.r then
			local p = parseEntry(item.r)
			p.slot = item.s
			table.insert(petsInPen, p)
		elseif item.e then
			local e = parseEntry(item.e)
			e.slot = item.s
			table.insert(eggsInPen, e)
		end
	end

	return {
		name = plr.Name,
		userId = plr.UserId,
		base = plr:GetAttribute("Base"),
		cash = plr:GetAttribute("Cash") or 0,
		income = plr:GetAttribute("Income") or 0,
		speed = plr:GetAttribute("Speed") or 0,
		stepGain = plr:GetAttribute("StepGain") or 0,
		treadmill = plr:GetAttribute("Treadmill") or 0,
		onTreadmill = plr:GetAttribute("OnTreadmill") == true,
		training = plr:GetAttribute("Training") == true,
		petsInPen = petsInPen,
		eggsInPen = eggsInPen,
		storedCount = #eggsRaw,
		inventoryCount = #invRaw,
	}
end

function NetReader.ListenStolenEggs(callback: (payload: string) -> ())
	local ok, remote = pcall(function()
		return ReplicatedStorage:WaitForChild("Packages"):WaitForChild("Net"):FindFirstChild("RE/Eggs.Stolen")
	end)
	if ok and remote and remote:IsA("RemoteEvent") then
		return remote.OnClientEvent:Connect(function(entry, ...)
			callback(tostring(entry))
		end)
	end
	return nil
end

return NetReader

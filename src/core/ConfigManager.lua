local HttpService = game:GetService("HttpService")

local ConfigManager = {}

ConfigManager.Defaults = {
	Theme = "Nightfall",
	ScalePercent = 100,
	OpacityPercent = 96,
	TintPercent = 0,
	DarkenGamePercent = 0,
	ToggleKey = "LeftControl",
	ShowStealHud = true,
	ShowChilliHud = false,
	ShowQuickBar = true,
	AutoRejoinOnKick = false,
	AutoLoadScript = false,
	WebhookUrl = "",
	PingEveryone = false,
	PingUserId = "",
	PingRoleId = "",
	SendStolenEggs = false,
	LowGraphics = false,
	OptimizeMode = "Cân bằng",
	Disable3DRender = false,
	BackgroundMode = "Đơn",
	HideGameUI = false,
	FpsCap = 360,
	ShowFpsPing = true,
	HideOthersPets = false,
	HideMyPets = false,
	AutoTrainEnabled = false,
	AutoTrainTarget = "",
	AutoTrainGrace = 1.5,
}

function ConfigManager.CloneDefaults()
	local copy = {}
	for k, v in pairs(ConfigManager.Defaults) do
		copy[k] = v
	end
	return copy
end

function ConfigManager.Save(state: { [string]: any }, fileName: string?)
	if type(writefile) ~= "function" then
		return false, "Executor không hỗ trợ writefile"
	end
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(state)
	end)
	if not ok then
		return false, tostring(encoded)
	end
	writefile(fileName or "divine_config.json", encoded)
	return true
end

function ConfigManager.Load(fileName: string?)
	local state = ConfigManager.CloneDefaults()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then
		return state
	end
	local path = fileName or "divine_config.json"
	if not isfile(path) then
		return state
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(readfile(path))
	end)
	if ok and type(decoded) == "table" then
		for k, v in pairs(decoded) do
			if state[k] ~= nil then
				state[k] = v
			end
		end
	end
	return state
end

return ConfigManager

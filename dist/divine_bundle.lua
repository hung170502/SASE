-- AUTO-GENERATED DIVINE BUNDLE
local __CACHE = {}
local __MODULES = {}
local function __require(name)
  if __CACHE[name] ~= nil then return __CACHE[name] end
  local fn = __MODULES[name]
  assert(fn, 'Missing bundled module: ' .. tostring(name))
  local res = fn()
  __CACHE[name] = res
  return res
end

__MODULES["assets/Icons.luau"] = function()
-- DivineHub/assets/Icons.luau
local Icons = {}

export type IconSpec = {
	id: string,
	size: UDim2?,
	rectOffset: Vector2?,
	rectSize: Vector2?,
	color: Color3?,
	transparency: number?,
}

export type ApplyOptions = {
	name: string?,
	size: UDim2?,
	pos: UDim2?,
	anchor: Vector2?,
	color: Color3?,
	transparency: number?,
	rotation: number?,
	zIndex: number?,
}

local DEFAULT_SIZE = UDim2.fromOffset(14, 14)

local CATALOG: { [string]: IconSpec } = {
	sliders = {
		id = "rbxassetid://75780544616650",
		size = UDim2.fromOffset(14, 14),
	},
	ui_color = {
		id = "rbxassetid://127369887384101",
		size = UDim2.fromOffset(14, 14),
	},
	hub_game = {
		id = "rbxassetid://72669221096319",
		size = UDim2.fromOffset(14, 14),
	},
	default_icon = {
		id = "rbxassetid://112330254035751",
		size = UDim2.fromOffset(14, 14),
	},
	quick_bar = {
		id = "rbxassetid://109718589733073",
		size = UDim2.fromOffset(14, 14),
	},
	chevron_right = {
		id = "rbxassetid://101007429951147",
		size = UDim2.fromOffset(14, 14),
	},
	home = {
		id = "rbxassetid://109841253338329",
		size = UDim2.fromOffset(14, 14),
	},
	farm = {
		id = "rbxassetid://100976494216154",
		size = UDim2.fromOffset(14, 14),
	},
	players = {
		id = "rbxassetid://114567720540659",
		size = UDim2.fromOffset(14, 14),
	},
	circle_dot = {
		id = "rbxassetid://122878673716704",
		size = UDim2.fromOffset(14, 14),
	},
	settings = {
		id = "rbxassetid://106205298246017",
		size = UDim2.fromOffset(14, 14),
	},
	custom48 = {
		id = "rbxassetid://71457658246709",
		size = UDim2.fromOffset(48, 48),
	},
}

local ALIASES: { [string]: string } = {
	["sliders"] = "sliders",
	["interface"] = "sliders",
	["ui"] = "sliders",
	["giao dien"] = "sliders",
	["giao diện"] = "sliders",
	["he thong"] = "sliders",
	["hệ thống"] = "sliders",
	["system"] = "sliders",
	["cau hinh"] = "sliders",
	["cấu hình"] = "sliders",
	["config"] = "sliders",

	["ui_color"] = "ui_color",
	["giao dien mau"] = "ui_color",
	["giao diện màu"] = "ui_color",
	["color_ui"] = "ui_color",
	["theme_color"] = "ui_color",

	["hub_game"] = "hub_game",
	["hub game"] = "hub_game",
	["hud game"] = "hub_game",
	["hud_game"] = "hub_game",
	["game"] = "hub_game",
	["hub"] = "hub_game",
	["hud"] = "hub_game",
	["su kien"] = "hub_game",
	["sự kiện"] = "hub_game",
	["event"] = "hub_game",
	["events"] = "hub_game",
	["trom"] = "hub_game",
	["trộm"] = "hub_game",
	["steal"] = "hub_game",
	["server"] = "hub_game",
	["webhook"] = "hub_game",

	["default_icon"] = "default_icon",
	["mac dinh"] = "default_icon",
	["mặc định"] = "default_icon",
	["default"] = "default_icon",
	["reset"] = "default_icon",
	["toi uu"] = "default_icon",
	["tối ưu"] = "default_icon",
	["optimize"] = "default_icon",

	["quick_bar"] = "quick_bar",
	["quick bar"] = "quick_bar",
	["quickbar"] = "quick_bar",

	["chevron-right"] = "chevron_right",
	["chevron_right"] = "chevron_right",
	["chevronright"] = "chevron_right",
	["chevron"] = "chevron_right",
	["arrow_right"] = "chevron_right",
	["v"] = "chevron_right",
	[">"] = "chevron_right",

	["home"] = "home",
	["nha"] = "home",
	["nhà"] = "home",
	["trang chu"] = "home",
	["trang chủ"] = "home",
	["main"] = "home",

	["farm"] = "farm",
	["auto farm"] = "farm",
	["autofarm"] = "farm",
	["cay cuoc"] = "farm",
	["cày cuốc"] = "farm",

	["players"] = "players",
	["player"] = "players",
	["nguoi choi"] = "players",
	["người chơi"] = "players",
	["nguoi_choi"] = "players",

	["circle-dot"] = "circle_dot",
	["circle_dot"] = "circle_dot",
	["circledot"] = "circle_dot",
	["circle"] = "circle_dot",
	["dot"] = "circle_dot",

	["settings"] = "settings",
	["setting"] = "settings",
	["cai dat"] = "settings",
	["cài đặt"] = "settings",
	["gear"] = "settings",
	["cog"] = "settings",

	["custom48"] = "custom48",
	["custom_48"] = "custom48",
	["icon48"] = "custom48",
}

local function normalizeKey(rawKey: any, titleHint: any?): string
	local candidates = { rawKey, titleHint }

	for _, item in ipairs(candidates) do
		if item ~= nil then
			local s = string.lower(string.gsub(tostring(item), "^%s*(.-)%s*$", "%1"))
			if ALIASES[s] then
				return ALIASES[s]
			end
			if CATALOG[s] then
				return s
			end

			local upper = string.upper(s)
			if string.find(upper, "CIRCLE", 1, true) or string.find(upper, "DOT", 1, true) then
				return "circle_dot"
			end
			if string.find(upper, "SETTING", 1, true) or string.find(upper, "GEAR", 1, true) or string.find(upper, "COG", 1, true) or string.find(upper, "T", 1, true) then
				return "settings"
			end
			if string.find(upper, "CHEVRON", 1, true) or s == "v" or s == ">" then
				return "chevron_right"
			end
			if string.find(upper, "HOME", 1, true) or string.find(upper, "NH", 1, true) or string.find(upper, "TRANG CH", 1, true) then
				return "home"
			end
			if string.find(upper, "FARM", 1, true) then
				return "farm"
			end
			if (string.find(upper, "NG", 1, true) and string.find(upper, "CH", 1, true)) or string.find(upper, "PLAYER", 1, true) then
				return "players"
			end
			if string.find(upper, "GIAO DI", 1, true) and string.find(upper, "M", 1, true) then
				return "ui_color"
			end
			if string.find(upper, "GIAO DI", 1, true) or string.find(upper, "TH", 1, true) or string.find(upper, "C", 1, true) then
				return "sliders"
			end
			if string.find(upper, "HUD", 1, true)
				or string.find(upper, "HUB", 1, true)
				or string.find(upper, "GAME", 1, true)
				or string.find(upper, "KI", 1, true)
				or string.find(upper, "TR", 1, true)
				or string.find(upper, "SERVER", 1, true)
				or string.find(upper, "WEBHOOK", 1, true)
			then
				return "hub_game"
			end
			if string.find(upper, "M", 1, true) or string.find(upper, "T", 1, true) then
				return "default_icon"
			end
			if string.find(upper, "QUICK", 1, true) or string.find(upper, "BAR", 1, true) then
				return "quick_bar"
			end
		end
	end

	local rawStr = string.lower(string.gsub(tostring(rawKey or ""), "^%s*(.-)%s*$", "%1"))
	if rawStr == "" or not string.find(rawStr, "[%w_]") then
		return "sliders"
	end

	return rawStr
end

local function normalizeAssetId(idOrNumber: any): string
	if type(idOrNumber) == "number" then
		return "rbxassetid://" .. tostring(math.floor(idOrNumber))
	end
	local s = tostring(idOrNumber or "")
	s = string.gsub(s, "^%s*(.-)%s*$", "%1")
	if s == "" then
		return ""
	end
	if string.match(s, "^%d+$") then
		return "rbxassetid://" .. s
	end
	return s
end

function Icons.register(key: string, spec: IconSpec)
	if type(key) ~= "string" or key == "" or type(spec) ~= "table" then
		return
	end
	local cleanKey = string.lower(string.gsub(key, "^%s*(.-)%s*$", "%1"))
	local assetId = normalizeAssetId(spec.id)
	if assetId == "" then
		return
	end

	CATALOG[cleanKey] = {
		id = assetId,
		size = spec.size or DEFAULT_SIZE,
		rectOffset = spec.rectOffset,
		rectSize = spec.rectSize,
		color = spec.color,
		transparency = spec.transparency,
	}
end

function Icons.alias(aliasName: string, targetKey: string)
	if type(aliasName) == "string" and type(targetKey) == "string" then
		ALIASES[string.lower(aliasName)] = string.lower(targetKey)
	end
end

function Icons.get(key: any, titleHint: any?): IconSpec?
	return CATALOG[normalizeKey(key, titleHint)]
end

function Icons.has(key: any, titleHint: any?): boolean
	return Icons.get(key, titleHint) ~= nil
end

function Icons.apply(img: ImageLabel, key: any, opts: ApplyOptions?, titleHint: any?): boolean
	if typeof(img) ~= "Instance" or not img:IsA("ImageLabel") then
		return false
	end

	local resolvedKey = normalizeKey(key, titleHint)
	local spec = CATALOG[resolvedKey]
	if not spec then
		return false
	end

	local o = opts or {}
	if o.name then
		img.Name = tostring(o.name)
	end

	img.Image = spec.id
	img.BackgroundTransparency = 1
	img.BorderSizePixel = 0
	img.ScaleType = Enum.ScaleType.Fit

	if spec.rectOffset and spec.rectSize then
		img.ImageRectOffset = spec.rectOffset
		img.ImageRectSize = spec.rectSize
	else
		img.ImageRectOffset = Vector2.zero
		img.ImageRectSize = Vector2.zero
	end

	if typeof(o.size) == "UDim2" then
		img.Size = o.size
	elseif typeof(spec.size) == "UDim2" then
		img.Size = spec.size
	else
		img.Size = DEFAULT_SIZE
	end

	if typeof(o.anchor) == "Vector2" then
		img.AnchorPoint = o.anchor
	end
	if typeof(o.pos) == "UDim2" then
		img.Position = o.pos
	end
	if type(o.rotation) == "number" then
		img.Rotation = o.rotation
	end
	if type(o.zIndex) == "number" then
		img.ZIndex = o.zIndex
	end

	if typeof(o.color) == "Color3" then
		img.ImageColor3 = o.color
	elseif typeof(spec.color) == "Color3" then
		img.ImageColor3 = spec.color
	end

	if type(o.transparency) == "number" then
		img.ImageTransparency = o.transparency
	elseif type(spec.transparency) == "number" then
		img.ImageTransparency = spec.transparency
	end

	return true
end

function Icons.create(parent: Instance?, key: any, opts: ApplyOptions?, titleHint: any?): ImageLabel?
	local resolvedKey = normalizeKey(key, titleHint)
	local spec = CATALOG[resolvedKey]
	if not spec then
		return nil
	end

	local o = opts or {}
	local img = Instance.new("ImageLabel")
	img.Name = o.name or ("Icon_" .. resolvedKey)
	img.AnchorPoint = o.anchor or Vector2.new(0.5, 0.5)
	img.Position = o.pos or UDim2.fromScale(0.5, 0.5)
	Icons.apply(img, resolvedKey, o, titleHint)

	if typeof(parent) == "Instance" then
		img.Parent = parent
	end
	return img
end

return Icons
end

__MODULES["assets/SidebarIcons.luau"] = function()
--!strict
local SidebarIcons = {}

SidebarIcons.FALLBACK_IDS = {
	home = "rbxassetid://109841253338329",
	egg = "rbxassetid://72669221096319",
	farm = "rbxassetid://100976494216154",
	event = "rbxassetid://72669221096319",
	player = "rbxassetid://114567720540659",
	players = "rbxassetid://114567720540659",
	settings = "rbxassetid://106205298246017",
	system = "rbxassetid://106205298246017",
	sliders = "rbxassetid://75780544616650",
	ui_color = "rbxassetid://127369887384101",
	default_icon = "rbxassetid://112330254035751",
	quick_bar = "rbxassetid://109718589733073",
	chevron_right = "rbxassetid://101007429951147",
}

SidebarIcons.KEY_ALIASES = {
	["home"] = "home",
	["nha"] = "home",
	["nhà"] = "home",
	["egg"] = "egg",
	["trom"] = "egg",
	["trộm"] = "egg",
	["farm"] = "farm",
	["event"] = "event",
	["events"] = "event",
	["su kien"] = "event",
	["sự kiện"] = "event",
	["player"] = "players",
	["players"] = "players",
	["nguoi choi"] = "players",
	["người chơi"] = "players",
	["settings"] = "settings",
	["setting"] = "settings",
	["system"] = "settings",
	["he thong"] = "settings",
	["hệ thống"] = "settings",
	["sliders"] = "sliders",
	["giao dien"] = "sliders",
	["giao diện"] = "sliders",
}

function SidebarIcons.resolveKey(rawKey: any, titleHint: any?): string
	for _, candidate in ipairs({ rawKey, titleHint }) do
		if candidate ~= nil then
			local s = string.lower(string.gsub(tostring(candidate), "^%s*(.-)%s*$", "%1"))
			if SidebarIcons.KEY_ALIASES[s] then
				return SidebarIcons.KEY_ALIASES[s]
			end
			if SidebarIcons.FALLBACK_IDS[s] then
				return s
			end

			local upper = string.upper(s)
			if string.find(upper, "HOME", 1, true) or string.find(upper, "NH", 1, true) then
				return "home"
			end
			if string.find(upper, "FARM", 1, true) then
				return "farm"
			end
			if (string.find(upper, "NG", 1, true) and string.find(upper, "CH", 1, true)) or string.find(upper, "PLAYER", 1, true) then
				return "players"
			end
			if string.find(upper, "KI", 1, true) or string.find(upper, "EVENT", 1, true) then
				return "event"
			end
			if string.find(upper, "TR", 1, true) or string.find(upper, "EGG", 1, true) then
				return "egg"
			end
			if string.find(upper, "TH", 1, true) or string.find(upper, "SYSTEM", 1, true) or string.find(upper, "SETTING", 1, true) then
				return "settings"
			end
			if string.find(upper, "GIAO DI", 1, true) then
				return "sliders"
			end
		end
	end
	return "sliders"
end

function SidebarIcons.resolveModule(iconsMod: any)
	if type(iconsMod) == "table" and type(iconsMod.create) == "function" then
		return iconsMod
	end

	local okEnv, env = pcall(function()
		local fn = rawget(_G, "getgenv")
		return (typeof(fn) == "function") and fn() or nil
	end)
	if okEnv and type(env) == "table" then
		local sharedHub = env.DivineHub or env.DivineHubShared
		if type(sharedHub) == "table" then
			if type(sharedHub.Icons) == "table" and type(sharedHub.Icons.create) == "function" then
				return sharedHub.Icons
			end
			if type(sharedHub.assets) == "table"
				and type(sharedHub.assets.Icons) == "table"
				and type(sharedHub.assets.Icons.create) == "function"
			then
				return sharedHub.assets.Icons
			end
		end
	end

	local okScript, cur = pcall(function()
		return script and script.Parent or nil
	end)
	if not okScript or typeof(cur) ~= "Instance" then
		return nil
	end

	for _ = 1, 6 do
		if typeof(cur) ~= "Instance" then
			break
		end
		local assetsFolder = cur:FindFirstChild("assets")
		local candidate = assetsFolder and assetsFolder:FindFirstChild("Icons")
		if candidate and candidate:IsA("ModuleScript") then
			local ok, mod = pcall(require, candidate)
			if ok and type(mod) == "table" and type(mod.create) == "function" then
				return mod
			end
		end
		local okParent, nextParent = pcall(function()
			return cur.Parent
		end)
		if not okParent or typeof(nextParent) ~= "Instance" then
			break
		end
		cur = nextParent
	end

	return nil
end

function SidebarIcons.mount(parent: Instance, activeIcons: any, iconKey: any, titleText: string, zIndex: number, defaultColor: Color3): ImageLabel
	local resolvedKey = SidebarIcons.resolveKey(iconKey, titleText)
	local img: ImageLabel? = nil

	if activeIcons then
		local okIcon, resIcon = pcall(activeIcons.create, parent, resolvedKey, {
			name = "NavIcon_" .. resolvedKey,
			size = UDim2.fromOffset(15, 15),
			pos = UDim2.fromScale(0.5, 0.5),
			anchor = Vector2.new(0.5, 0.5),
			zIndex = zIndex,
		}, titleText)
		if okIcon and typeof(resIcon) == "Instance" and resIcon:IsA("ImageLabel") then
			img = resIcon
		end
	end

	if not img then
		local created = Instance.new("ImageLabel")
		created.Name = "NavIcon_" .. resolvedKey
		created.AnchorPoint = Vector2.new(0.5, 0.5)
		created.Position = UDim2.fromScale(0.5, 0.5)
		created.Size = UDim2.fromOffset(15, 15)
		created.BackgroundTransparency = 1
		created.BorderSizePixel = 0
		created.Image = SidebarIcons.FALLBACK_IDS[resolvedKey] or SidebarIcons.FALLBACK_IDS.sliders
		created.ImageColor3 = defaultColor
		created.ScaleType = Enum.ScaleType.Fit
		created.ZIndex = zIndex
		created.Parent = parent
		img = created
	end

	return img
end

return SidebarIcons
end

__MODULES["src/core/ThemeManager.lua"] = function()
local ThemeManager = {}

ThemeManager.Themes = {
	Nightfall = {
		BgMain = Color3.fromRGB(16, 18, 32),
		Sidebar = Color3.fromRGB(20, 22, 40),
		Card = Color3.fromRGB(28, 31, 54),
		Accent = Color3.fromRGB(99, 102, 241),
		Text = Color3.fromRGB(238, 241, 255),
		Muted = Color3.fromRGB(148, 156, 188),
		Swatch = Color3.fromRGB(59, 89, 214),
	},
	Moonstone = {
		BgMain = Color3.fromRGB(18, 24, 34),
		Sidebar = Color3.fromRGB(22, 30, 42),
		Card = Color3.fromRGB(30, 40, 56),
		Accent = Color3.fromRGB(100, 165, 210),
		Text = Color3.fromRGB(236, 244, 250),
		Muted = Color3.fromRGB(145, 168, 186),
		Swatch = Color3.fromRGB(112, 148, 178),
	},
	Stardust = {
		BgMain = Color3.fromRGB(24, 16, 38),
		Sidebar = Color3.fromRGB(30, 20, 48),
		Card = Color3.fromRGB(40, 28, 62),
		Accent = Color3.fromRGB(168, 85, 247),
		Text = Color3.fromRGB(245, 238, 255),
		Muted = Color3.fromRGB(172, 154, 198),
		Swatch = Color3.fromRGB(147, 51, 234),
	},
	Eclipse = {
		BgMain = Color3.fromRGB(18, 20, 36),
		Sidebar = Color3.fromRGB(23, 26, 46),
		Card = Color3.fromRGB(31, 35, 60),
		Accent = Color3.fromRGB(79, 70, 229),
		Text = Color3.fromRGB(238, 240, 255),
		Muted = Color3.fromRGB(146, 152, 186),
		Swatch = Color3.fromRGB(67, 56, 202),
	},
	NebulaRose = {
		BgMain = Color3.fromRGB(30, 18, 30),
		Sidebar = Color3.fromRGB(38, 22, 38),
		Card = Color3.fromRGB(50, 30, 48),
		Accent = Color3.fromRGB(236, 72, 153),
		Text = Color3.fromRGB(255, 240, 248),
		Muted = Color3.fromRGB(194, 156, 178),
		Swatch = Color3.fromRGB(219, 39, 119),
	},
	Polaris = {
		BgMain = Color3.fromRGB(15, 23, 42),
		Sidebar = Color3.fromRGB(19, 29, 52),
		Card = Color3.fromRGB(27, 40, 68),
		Accent = Color3.fromRGB(37, 99, 235),
		Text = Color3.fromRGB(239, 246, 255),
		Muted = Color3.fromRGB(148, 163, 184),
		Swatch = Color3.fromRGB(29, 78, 216),
	},
	Comet = {
		BgMain = Color3.fromRGB(15, 30, 34),
		Sidebar = Color3.fromRGB(18, 38, 42),
		Card = Color3.fromRGB(24, 50, 56),
		Accent = Color3.fromRGB(13, 148, 136),
		Text = Color3.fromRGB(236, 253, 250),
		Muted = Color3.fromRGB(142, 184, 180),
		Swatch = Color3.fromRGB(15, 118, 110),
	},
	Dawnlight = {
		BgMain = Color3.fromRGB(26, 24, 44),
		Sidebar = Color3.fromRGB(32, 30, 54),
		Card = Color3.fromRGB(43, 40, 70),
		Accent = Color3.fromRGB(167, 139, 250),
		Text = Color3.fromRGB(245, 243, 255),
		Muted = Color3.fromRGB(172, 167, 204),
		Swatch = Color3.fromRGB(139, 92, 246),
	},
}

ThemeManager.Order = {
	"Nightfall", "Moonstone", "Stardust", "Eclipse",
	"NebulaRose", "Polaris", "Comet", "Dawnlight",
}

function ThemeManager.Get(name: string)
	return ThemeManager.Themes[name] or ThemeManager.Themes.Nightfall
end

return ThemeManager

end

__MODULES["src/core/ConfigManager.lua"] = function()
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

end

__MODULES["src/core/NetReader.lua"] = function()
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

end

__MODULES["src/tabs/system/UI.luau"] = function()
-- DivineHub/tabs/system/UI.luau
local UIMod = {}

local FALLBACK_PALETTES = {
	{ Name = "Nightfall",   OrbA = Color3.fromRGB(115, 125, 245), OrbB = Color3.fromRGB(72, 62, 165) },
	{ Name = "Moonstone",   OrbA = Color3.fromRGB(130, 152, 178), OrbB = Color3.fromRGB(74, 88, 112) },
	{ Name = "Stardust",    OrbA = Color3.fromRGB(184, 108, 224), OrbB = Color3.fromRGB(108, 56, 154) },
	{ Name = "Eclipse",     OrbA = Color3.fromRGB(142, 136, 178), OrbB = Color3.fromRGB(66, 62, 92) },
	{ Name = "Nebula Rose", OrbA = Color3.fromRGB(218, 102, 134), OrbB = Color3.fromRGB(136, 52, 84) },
	{ Name = "Polaris",     OrbA = Color3.fromRGB(78, 148, 238),  OrbB = Color3.fromRGB(42, 84, 164) },
	{ Name = "Comet",       OrbA = Color3.fromRGB(46, 176, 178),  OrbB = Color3.fromRGB(26, 98, 116) },
	{ Name = "Dawnlight",   OrbA = Color3.fromRGB(204, 194, 255), OrbB = Color3.fromRGB(132, 118, 214) },
}

local function toNum(val, fallback: number): number
	return (type(val) == "number") and val or fallback
end

function UIMod.build(parentPage, ctx, rows, orderBase: number)
	local state = (type(ctx) == "table" and type(ctx.state) == "table") and ctx.state or {}
	local themeMod = (type(ctx) == "table") and ctx.theme or nil
	local palettes = (type(themeMod) == "table" and type(themeMod.Palettes) == "table" and #themeMod.Palettes > 0)
		and themeMod.Palettes
		or FALLBACK_PALETTES

	local baseOrder = toNum(orderBase, 40)

	state.uiScalePercent = toNum(state.uiScalePercent, 100)
	state.opacityPercent = toNum(state.opacityPercent, 96)
	state.hueTone = toNum(state.hueTone, 50)
	state.dimGamePercent = toNum(state.dimGamePercent, 55)
	state.showStealHud = (state.showStealHud ~= false)
	state.showFinderHud = (state.showFinderHud ~= false)

	local section = Instance.new("Frame")
	section.Name = "Section_UI"
	section.LayoutOrder = baseOrder
	section.Size = UDim2.new(1, 0, 0, 0)
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.BackgroundTransparency = 1
	section.Parent = parentPage

	local secLayout = Instance.new("UIListLayout")
	secLayout.Padding = UDim.new(0, 6)
	secLayout.SortOrder = Enum.SortOrder.LayoutOrder
	secLayout.Parent = section

	rows.createGroupHeader(section, "04", "GIAO DIỆN", 1)

	local _, uiBody = rows.createCollapsibleGroup(section, "GIAO DIỆN", "⊞", 2, true)

	rows.createSliderRow(uiBody, "Tỉ lệ UI", 50, 150, toNum(state.uiScalePercent, 100), "%", 1, function(v)
		state.uiScalePercent = toNum(v, 100)
		if ctx.window and ctx.window.mainFrame then
			local sc = ctx.window.mainFrame:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", ctx.window.mainFrame)
			sc.Scale = state.uiScalePercent / 100
		end
	end, true)

	rows.createKeybindRow(uiBody, "Hiện / ẩn UI", state.toggleKey or Enum.KeyCode.LeftControl, 2, function(kc)
		state.toggleKey = kc
	end, true)

	rows.createSliderRow(uiBody, "Độ mờ", 0, 100, toNum(state.opacityPercent, 96), "%", 3, function(v)
		state.opacityPercent = toNum(v, 96)
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, true)

	rows.createSliderRow(uiBody, "Tông màu", -100, 100, toNum(state.hueTone, 0), "", 4, function(v)
		state.hueTone = toNum(v, 0)
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, true)

	rows.createSliderRow(uiBody, "Làm tối game", 0, 100, toNum(state.dimGamePercent, 55), "%", 5, function(v)
		state.dimGamePercent = toNum(v, 55)
		if type(ctx.applyDimGame) == "function" then
			ctx.applyDimGame()
		end
	end, false)

	local _, paletteBody = rows.createCollapsibleGroup(section, "GIAO DIỆN MÀU", "◉", 3, true)

	rows.createPaletteGrid(paletteBody, palettes, 1, function(idx)
		state.paletteIndex = idx
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, false)

	local _, hudBody = rows.createCollapsibleGroup(section, "HUD GAME", "☆", 4, true)

	rows.createToggleRow(hudBody, "Nút bảng trộm trên HUD game", state.showStealHud, 1, function(v)
		state.showStealHud = (v == true)
	end, true)

	rows.createToggleRow(hudBody, "Nút Chilli Finder trên HUD game", state.showFinderHud, 2, function(v)
		state.showFinderHud = (v == true)
	end, false)

	return { section = section }
end

return UIMod
end

__MODULES["src/tabs/system/Config.luau"] = function()
-- DivineHub/tabs/system/Config.luau
local ConfigMod = {}

function ConfigMod.build(parentPage, ctx, rows, orderBase: number)
	local state = ctx.state
	local showQuickBar = (state.showQuickBar ~= false)

	local section = Instance.new("Frame")
	section.Name = "Section_Config"
	section.LayoutOrder = orderBase
	section.Size = UDim2.new(1, 0, 0, 0)
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.BackgroundTransparency = 1
	section.Parent = parentPage

	local secLayout = Instance.new("UIListLayout")
	secLayout.Padding = UDim.new(0, 6)
	secLayout.SortOrder = Enum.SortOrder.LayoutOrder
	secLayout.Parent = section

	local _, defaultBody = rows.createCollapsibleGroup(section, "MẶC ĐỊNH", "↻", 1, true)

	rows.createPillButton(defaultBody, "Về mặc định", "Đặt lại", 1, function()
		state.paletteIndex = 1
		state.uiScalePercent = 100
		state.opacityPercent = 96
		state.hueTone = 50
		state.dimGamePercent = 55
		if ctx.window and ctx.window.mainFrame then
			local sc = ctx.window.mainFrame:FindFirstChildOfClass("UIScale")
			if sc then
				sc.Scale = 1
			end
		end
		if type(ctx.applyDimGame) == "function" then
			ctx.applyDimGame()
		end
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, true, true)

	rows.createPillButton(defaultBody, "Tắt mọi nút", "Tắt", 2, function()
		state.autoTrainEnabled = false
		state.autoTapX2Enabled = false
		state.autoUpgradeAll = false
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, false, false)

	local _, quickBody = rows.createCollapsibleGroup(section, "QUICK BAR", "⚡", 2, true)

	rows.createToggleRow(quickBody, "Hiện Quick Bar", showQuickBar, 1, function(v)
		showQuickBar = v
		state.showQuickBar = v
	end, false)

	return { section = section }
end

return ConfigMod
end

__MODULES["src/tabs/system/Rows.luau"] = function()
-- DivineHub/tabs/system/Rows.luau
local UserInputService = game:GetService("UserInputService")

local Rows = {}

local FALLBACK_IDS = {
	sliders = "rbxassetid://75780544616650",
	ui_color = "rbxassetid://127369887384101",
	hub_game = "rbxassetid://72669221096319",
	default_icon = "rbxassetid://112330254035751",
	quick_bar = "rbxassetid://109718589733073",
	chevron_right = "rbxassetid://101007429951147",
	home = "rbxassetid://109841253338329",
	farm = "rbxassetid://100976494216154",
	players = "rbxassetid://114567720540659",
	custom48 = "rbxassetid://71457658246709",
}

local function toNum(val: any, fallback: number): number
	if type(val) == "number" then
		return val
	end
	local n = tonumber(val)
	return (type(n) == "number" and n == n) and n or fallback
end

local function applyToneShade(col: Color3, tone: number): Color3
	if typeof(col) ~= "Color3" or type(tone) ~= "number" or tone == 0 then
		return col
	end
	local h, s, v = col:ToHSV()
	local t = math.clamp(tone, -100, 100) / 100

	if t < 0 then
		local amt = -t
		local nextV = math.clamp(v * (1 - amt * 0.45), 0.15, 1)
		local nextS = math.clamp(s + amt * 0.2, 0, 1)
		return Color3.fromHSV(h, nextS, nextV)
	else
		local amt = t
		local nextV = math.clamp(v + (1 - v) * (amt * 0.55), 0, 1)
		local nextS = math.clamp(s * (1 - amt * 0.35), 0, 1)
		return Color3.fromHSV(h, nextS, nextV)
	end
end

local function resolveFallbackKey(iconKey: any, titleHint: any?): string
	local items = { iconKey, titleHint }
	for _, item in ipairs(items) do
		if item ~= nil then
			local s = string.lower(string.gsub(tostring(item), "^%s*(.-)%s*$", "%1"))
			if FALLBACK_IDS[s] then
				return s
			end
			if s == "chevron-right" or s == "chevron_right" or s == "chevron" or s == "v" or s == ">" then
				return "chevron_right"
			end
			if s == "home" or s == "nha" or s == "nhà" or s == "trang chu" or s == "trang chủ" then
				return "home"
			end
			if s == "farm" or s == "auto farm" or s == "autofarm" then
				return "farm"
			end
			if s == "players" or s == "player" or s == "nguoi choi" or s == "người chơi" then
				return "players"
			end
			if s == "giao dien mau" or s == "giao diện màu" or s == "color_ui" then
				return "ui_color"
			end
			if s == "giao dien"
				or s == "giao diện"
				or s == "interface"
				or s == "ui"
				or s == "he thong"
				or s == "hệ thống"
				or s == "cau hinh"
				or s == "cấu hình"
			then
				return "sliders"
			end
			if s == "hub game"
				or s == "hud game"
				or s == "hud_game"
				or s == "game"
				or s == "hud"
				or s == "hub"
				or s == "su kien"
				or s == "sự kiện"
				or s == "trom"
				or s == "trộm"
				or s == "server"
				or s == "webhook"
			then
				return "hub_game"
			end
			if s == "mac dinh" or s == "mặc định" or s == "default" or s == "toi uu" or s == "tối ưu" then
				return "default_icon"
			end
			if s == "quick bar" or s == "quickbar" then
				return "quick_bar"
			end

			local upper = string.upper(s)
			if string.find(upper, "CHEVRON", 1, true) then
				return "chevron_right"
			end
			if string.find(upper, "HOME", 1, true) or string.find(upper, "NH", 1, true) or string.find(upper, "TRANG CH", 1, true) then
				return "home"
			end
			if string.find(upper, "FARM", 1, true) then
				return "farm"
			end
			if (string.find(upper, "NG", 1, true) and string.find(upper, "CH", 1, true)) or string.find(upper, "PLAYER", 1, true) then
				return "players"
			end
			if string.find(upper, "GIAO DI", 1, true) and string.find(upper, "M", 1, true) then
				return "ui_color"
			end
			if string.find(upper, "GIAO DI", 1, true) or string.find(upper, "TH", 1, true) or string.find(upper, "C", 1, true) then
				return "sliders"
			end
			if string.find(upper, "HUD", 1, true)
				or string.find(upper, "HUB", 1, true)
				or string.find(upper, "GAME", 1, true)
				or string.find(upper, "KI", 1, true)
				or string.find(upper, "TR", 1, true)
				or string.find(upper, "SERVER", 1, true)
				or string.find(upper, "WEBHOOK", 1, true)
			then
				return "hub_game"
			end
			if string.find(upper, "M", 1, true) or string.find(upper, "T", 1, true) then
				return "default_icon"
			end
			if string.find(upper, "QUICK", 1, true) or string.find(upper, "BAR", 1, true) then
				return "quick_bar"
			end
		end
	end
	return "sliders"
end

local function resolveIconsModule(iconsMod: any)
	if type(iconsMod) == "table" and type(iconsMod.create) == "function" then
		return iconsMod
	end

	local okEnv, env = pcall(getgenv)
	if okEnv and type(env) == "table" then
		local sharedHub = env.DivineHub or env.DivineHubShared
		if type(sharedHub) == "table" then
			if type(sharedHub.Icons) == "table" and type(sharedHub.Icons.create) == "function" then
				return sharedHub.Icons
			end
			if type(sharedHub.assets) == "table"
				and type(sharedHub.assets.Icons) == "table"
				and type(sharedHub.assets.Icons.create) == "function"
			then
				return sharedHub.assets.Icons
			end
		end
	end

	local okScript, cur = pcall(function()
		return script and script.Parent or nil
	end)
	if not okScript or typeof(cur) ~= "Instance" then
		return nil
	end

	for _ = 1, 6 do
		if typeof(cur) ~= "Instance" then
			break
		end

		local assetsFolder = cur:FindFirstChild("assets")
		local candidate = assetsFolder and assetsFolder:FindFirstChild("Icons")
		if candidate and candidate:IsA("ModuleScript") then
			local ok, mod = pcall(require, candidate)
			if ok and type(mod) == "table" and type(mod.create) == "function" then
				return mod
			end
		end

		local okParent, nextParent = pcall(function()
			return cur.Parent
		end)
		if not okParent or typeof(nextParent) ~= "Instance" then
			break
		end
		cur = nextParent
	end

	return nil
end

function Rows.new(themeMod, state, onStyleDirty, iconsMod)
	local safeState = (type(state) == "table") and state or {}
	local activeIcons = resolveIconsModule(iconsMod)

	local registry = {
		headers = {},
		subHeaders = {},
		dividers = {},
		labels = {},
		mutedLabels = {},
		pills = {},
		inputs = {},
		toggles = {},
		sliders = {},
		swatches = {},
		themedIcons = {},
		chevrons = {},
		sidebarItems = {},
		scrollFrames = {},
	}

	local function getPal()
		local base = (type(themeMod) == "table" and type(themeMod.getActivePalette) == "function")
			and themeMod.getActivePalette(safeState)
			or {
				Accent = Color3.fromRGB(115, 125, 245),
				BgMain = Color3.fromRGB(20, 22, 36),
				BgSidebar = Color3.fromRGB(24, 27, 44),
				BgCard = Color3.fromRGB(30, 33, 54),
				BgControl = Color3.fromRGB(40, 44, 70),
				Line = Color3.fromRGB(68, 74, 114),
				Text = Color3.fromRGB(238, 241, 255),
				Muted = Color3.fromRGB(154, 162, 202),
			}

		local tone = math.clamp(toNum(safeState.hueTone, 50), -100, 100)
		if tone == 0 then
			return base
		end

		local pal = table.clone(base)
		if typeof(pal.Accent) == "Color3" then
			pal.Accent = applyToneShade(pal.Accent, tone)
		end
		if typeof(pal.BgMain) == "Color3" then
			pal.BgMain = applyToneShade(pal.BgMain, tone * 0.35)
		end
		if typeof(pal.BgSidebar) == "Color3" then
			pal.BgSidebar = applyToneShade(pal.BgSidebar, tone * 0.35)
		end
		if typeof(pal.BgCard) == "Color3" then
			pal.BgCard = applyToneShade(pal.BgCard, tone * 0.4)
		end
		if typeof(pal.BgControl) == "Color3" then
			pal.BgControl = applyToneShade(pal.BgControl, tone * 0.45)
		end
		if typeof(pal.Line) == "Color3" then
			pal.Line = applyToneShade(pal.Line, tone * 0.4)
		end
		return pal
	end

	local function mountIcon(
		parent: Instance,
		iconKey: any,
		size: UDim2?,
		color: Color3?,
		name: string?,
		titleHint: any?,
		rotation: number?
	): ImageLabel?
		local resolvedColor = color or getPal().Accent or Color3.fromRGB(115, 125, 245)
		local resolvedSize = size or UDim2.fromOffset(14, 14)

		local img: ImageLabel? = nil
		if activeIcons then
			img = activeIcons.create(parent, iconKey, {
				name = name,
				size = resolvedSize,
				color = resolvedColor,
				rotation = rotation,
				pos = UDim2.fromScale(0.5, 0.5),
				anchor = Vector2.new(0.5, 0.5),
			}, titleHint)
		end

		if not img then
			local keyResolved = resolveFallbackKey(iconKey, titleHint)
			local fallbackAsset = FALLBACK_IDS[keyResolved] or FALLBACK_IDS.sliders
			local created = Instance.new("ImageLabel")
			created.Name = name or ("Icon_" .. keyResolved)
			created.AnchorPoint = Vector2.new(0.5, 0.5)
			created.Position = UDim2.fromScale(0.5, 0.5)
			created.Size = resolvedSize
			created.Rotation = rotation or 0
			created.BackgroundTransparency = 1
			created.BorderSizePixel = 0
			created.Image = fallbackAsset
			created.ImageColor3 = resolvedColor
			created.ScaleType = Enum.ScaleType.Fit
			created.Parent = parent
			img = created
		end

		if img then
			table.insert(registry.themedIcons, img)
		end
		return img
	end

	local function syncChevronVisual(entry, isExpanded: boolean, pal)
		local activePal = pal or getPal()
		if entry.icon then
			entry.icon.Rotation = isExpanded and 90 or 0
			entry.icon.ImageColor3 = activePal.Muted
		end
		if entry.fallbackLbl then
			entry.fallbackLbl.Text = isExpanded and "v" or ">"
			entry.fallbackLbl.TextColor3 = activePal.Muted
		end
	end

	local function attachRowDivider(parent: Instance, showDivider: boolean?)
		if showDivider == false then
			return
		end
		local div = Instance.new("Frame")
		div.Name = "RowDivider"
		div.Position = UDim2.new(0, 0, 1, -1)
		div.Size = UDim2.new(1, 0, 0, 1)
		div.BorderSizePixel = 0
		div.Parent = parent
		table.insert(registry.dividers, div)
	end

	-- Giữ thanh scroll nằm gọn trong khung bo góc, không chạm viền dưới
	local function polishScrollFrame(scroll: Instance?)
		if typeof(scroll) ~= "Instance" or not scroll:IsA("ScrollingFrame") then
			return
		end
		scroll.ClipsDescendants = true
		scroll.ScrollBarThickness = 4
		scroll.ScrollBarImageTransparency = 0.35
		scroll.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
		scroll.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
		scroll.Size = UDim2.new(1, -6, 1, -12)
		scroll.Position = UDim2.new(0, 0, 0, 6)

		if typeof(scroll.Parent) == "Instance" and (scroll.Parent:IsA("Frame") or scroll.Parent:IsA("CanvasGroup")) then
			scroll.Parent.ClipsDescendants = true
		end

		table.insert(registry.scrollFrames, scroll)
	end

	local function createCustomIcon48(parent: Instance, order: number, showDivider: boolean?)
		local safeOrder = toNum(order, 1)
		local initPal = getPal()

		local row = Instance.new("Frame")
		row.Name = "CustomIconRow_" .. tostring(safeOrder)
		row.LayoutOrder = safeOrder
		row.Size = UDim2.new(1, 0, 0, 56)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local icon = mountIcon(row, "custom48", UDim2.fromOffset(48, 48), initPal.Accent, "CustomIcon48", "custom48")
		attachRowDivider(row, showDivider)
		return row, icon
	end

	local function createIconBadgeRow(parent: Instance, labelText: string, iconKey: string, order: number, showDivider: boolean?)
		local safeOrder = toNum(order, 1)
		local initPal = getPal()

		local row = Instance.new("Frame")
		row.Name = "IconRow_" .. tostring(safeOrder)
		row.LayoutOrder = safeOrder
		row.Size = UDim2.new(1, 0, 0, 42)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local badge = Instance.new("Frame")
		badge.Position = UDim2.new(0, 0, 0.5, -11)
		badge.Size = UDim2.fromOffset(22, 22)
		badge.BorderSizePixel = 0
		badge.Parent = row
		Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1
		stroke.Parent = badge

		local iconImg = mountIcon(badge, iconKey, UDim2.fromOffset(14, 14), initPal.Accent, "RowIcon_" .. tostring(iconKey), labelText)

		local lbl = Instance.new("TextLabel")
		lbl.Position = UDim2.new(0, 30, 0, 0)
		lbl.Size = UDim2.new(1, -34, 1, -1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamMedium
		lbl.TextSize = 12.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		lbl.Text = tostring(labelText or "")
		lbl.Parent = row
		table.insert(registry.labels, lbl)

		attachRowDivider(row, showDivider)
		table.insert(registry.subHeaders, {
			badge = badge,
			badgeStroke = stroke,
			iconImg = iconImg,
			iconLbl = nil,
			titleLbl = lbl,
			line = nil,
			chevronEntry = nil,
		})
		return row, iconImg
	end

	local function createGroupHeader(parent: Instance, idxText: string?, titleText: string, order: number)
		local safeOrder = toNum(order, 1)
		local safeTitle = tostring(titleText or "")

		local wrap = Instance.new("Frame")
		wrap.Name = "SectionHeader_" .. tostring(safeOrder)
		wrap.LayoutOrder = safeOrder
		wrap.Size = UDim2.new(1, 0, 0, idxText and 28 or 24)
		wrap.BackgroundTransparency = 1
		wrap.Parent = parent

		local xOffset = 0
		if idxText then
			local idxLbl = Instance.new("TextLabel")
			idxLbl.Position = UDim2.new(0, 0, 0, 0)
			idxLbl.Size = UDim2.new(0, 24, 1, 0)
			idxLbl.BackgroundTransparency = 1
			idxLbl.Font = Enum.Font.GothamBold
			idxLbl.TextSize = 11
			idxLbl.TextXAlignment = Enum.TextXAlignment.Left
			idxLbl.Text = tostring(idxText)
			idxLbl.Parent = wrap
			table.insert(registry.mutedLabels, idxLbl)
			xOffset = 26
		end

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Position = UDim2.new(0, xOffset, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.X
		titleLbl.Size = UDim2.new(0, 0, 1, 0)
		titleLbl.BackgroundTransparency = 1
		titleLbl.Font = Enum.Font.GothamBold
		titleLbl.TextSize = 11.5
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = string.upper(safeTitle)
		titleLbl.Parent = wrap
		table.insert(registry.headers, titleLbl)

		-- Kéo line sát tiêu đề hơn để không bị hổng khoảng trống lớn bên trái
		local line = Instance.new("Frame")
		line.Name = "SectionRule"
		line.AnchorPoint = Vector2.new(0, 0.5)
		line.Position = UDim2.new(0, xOffset + 92, 0.5, 0)
		line.Size = UDim2.new(1, -(xOffset + 100), 0, 1)
		line.BorderSizePixel = 0
		line.Parent = wrap
		table.insert(registry.dividers, line)

		return wrap
	end

	local function createCollapsibleGroup(parent: Instance, titleText: string, iconKind: string, order: number, defaultExpanded: boolean?)
		local expanded = (defaultExpanded ~= false)
		local safeOrder = toNum(order, 1)
		local safeTitle = tostring(titleText or "")
		local safeIcon = tostring(iconKind or "")
		local initPal = getPal()

		local container = Instance.new("Frame")
		container.Name = "Group_" .. safeTitle
		container.LayoutOrder = safeOrder
		container.Size = UDim2.new(1, 0, 0, 0)
		container.AutomaticSize = Enum.AutomaticSize.Y
		container.BackgroundTransparency = 1
		container.Parent = parent

		local mainLayout = Instance.new("UIListLayout")
		mainLayout.Padding = UDim.new(0, 0)
		mainLayout.SortOrder = Enum.SortOrder.LayoutOrder
		mainLayout.Parent = container

		local headerBtn = Instance.new("TextButton")
		headerBtn.LayoutOrder = 1
		headerBtn.Size = UDim2.new(1, 0, 0, 34)
		headerBtn.BackgroundTransparency = 1
		headerBtn.Text = ""
		headerBtn.AutoButtonColor = false
		headerBtn.Parent = container

		local badge = Instance.new("Frame")
		badge.Position = UDim2.new(0, 0, 0.5, -11)
		badge.Size = UDim2.fromOffset(22, 22)
		badge.BorderSizePixel = 0
		badge.Parent = headerBtn
		Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

		local badgeStroke = Instance.new("UIStroke")
		badgeStroke.Thickness = 1
		badgeStroke.Parent = badge

		local iconImg = mountIcon(
			badge,
			safeIcon,
			UDim2.fromOffset(14, 14),
			initPal.Accent,
			"GroupIcon",
			safeTitle
		)

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Position = UDim2.new(0, 30, 0, 0)
		titleLbl.Size = UDim2.new(0, 104, 1, 0)
		titleLbl.BackgroundTransparency = 1
		titleLbl.Font = Enum.Font.GothamBold
		titleLbl.TextSize = 11
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = string.upper(safeTitle)
		titleLbl.Parent = headerBtn

		local line = Instance.new("Frame")
		line.Name = "HeaderRule"
		line.AnchorPoint = Vector2.new(0, 0.5)
		line.Position = UDim2.new(0, 124, 0.5, 0)
		line.Size = UDim2.new(1, -148, 0, 1)
		line.BorderSizePixel = 0
		line.Parent = headerBtn

		local chevronHolder = Instance.new("Frame")
		chevronHolder.Name = "ChevronHolder"
		chevronHolder.AnchorPoint = Vector2.new(1, 0.5)
		chevronHolder.Position = UDim2.new(1, -2, 0.5, 0)
		chevronHolder.Size = UDim2.fromOffset(16, 16)
		chevronHolder.BackgroundTransparency = 1
		chevronHolder.Parent = headerBtn

		local chevronIcon = mountIcon(
			chevronHolder,
			"chevron_right",
			UDim2.fromOffset(12, 12),
			initPal.Muted,
			"ChevronIcon",
			"chevron_right",
			expanded and 90 or 0
		)

		local chevronEntry = {
			icon = chevronIcon,
			fallbackLbl = nil,
			getExpanded = function()
				return expanded
			end,
		}
		table.insert(registry.chevrons, chevronEntry)

		local body = Instance.new("Frame")
		body.Name = "Body"
		body.LayoutOrder = 2
		body.Size = UDim2.new(1, 0, 0, 0)
		body.AutomaticSize = Enum.AutomaticSize.Y
		body.BackgroundTransparency = 1
		body.Visible = expanded
		body.Parent = container

		local bodyLayout = Instance.new("UIListLayout")
		bodyLayout.Padding = UDim.new(0, 0)
		bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
		bodyLayout.Parent = body

		headerBtn.MouseButton1Click:Connect(function()
			expanded = not expanded
			body.Visible = expanded
			syncChevronVisual(chevronEntry, expanded, getPal())
		end)

		table.insert(registry.subHeaders, {
			badge = badge,
			badgeStroke = badgeStroke,
			iconImg = iconImg,
			iconLbl = nil,
			titleLbl = titleLbl,
			line = line,
			chevronEntry = chevronEntry,
		})

		return container, body
	end

	-- Gắn icon lại sạch sẽ vào Sidebar (không chèn chồng vào chevron/search/divider/sub-dot)
	local function bindSidebarIcons(sidebarRoot: Instance?, itemMap: { [string]: string }?, activeMatcher: ((Instance, string) -> boolean)?)
		if typeof(sidebarRoot) ~= "Instance" then
			return
		end

		local customMap = itemMap or {}
		local defaultSidebarKeys = {
			["nha"] = "home",
			["nhà"] = "home",
			["home"] = "home",
			["trang chu"] = "home",
			["trang chủ"] = "home",

			["trom"] = "hub_game",
			["trộm"] = "hub_game",
			["farm"] = "farm",
			["su kien"] = "hub_game",
			["sự kiện"] = "hub_game",

			["nguoi choi"] = "players",
			["người chơi"] = "players",
			["players"] = "players",
			["player"] = "players",

			["he thong"] = "sliders",
			["hệ thống"] = "sliders",
			["system"] = "sliders",
			["giao dien"] = "sliders",
			["giao diện"] = "sliders",

			["server"] = "hub_game",
			["webhook"] = "hub_game",
			["toi uu"] = "default_icon",
			["tối ưu"] = "default_icon",
			["cau hinh"] = "sliders",
			["cấu hình"] = "sliders",
		}

		local function resolveSidebarKey(inst: Instance, textHint: string): string?
			local lowerName = string.lower(inst.Name)
			local lowerText = string.lower(string.gsub(textHint or "", "^%s*(.-)%s*$", "%1"))

			if customMap[inst.Name] then
				return customMap[inst.Name]
			end
			if customMap[lowerName] then
				return customMap[lowerName]
			end
			if lowerText ~= "" and customMap[lowerText] then
				return customMap[lowerText]
			end
			if defaultSidebarKeys[lowerName] then
				return defaultSidebarKeys[lowerName]
			end
			if lowerText ~= "" and defaultSidebarKeys[lowerText] then
				return defaultSidebarKeys[lowerText]
			end

			local combined = string.upper(inst.Name .. " " .. textHint)
			if string.find(combined, "HOME", 1, true) or string.find(combined, "NH", 1, true) then
				return "home"
			end
			if string.find(combined, "FARM", 1, true) then
				return "farm"
			end
			if (string.find(combined, "NG", 1, true) and string.find(combined, "CH", 1, true)) or string.find(combined, "PLAYER", 1, true) then
				return "players"
			end
			if string.find(combined, "TH", 1, true) or string.find(combined, "GIAO DI", 1, true) or string.find(combined, "SYSTEM", 1, true) then
				return "sliders"
			end
			if string.find(combined, "KI", 1, true) or string.find(combined, "TR", 1, true) or string.find(combined, "SERVER", 1, true) or string.find(combined, "WEBHOOK", 1, true) then
				return "hub_game"
			end
			if string.find(combined, "T", 1, true) or string.find(combined, "M", 1, true) then
				return "default_icon"
			end
			return nil
		end

		for _, desc in ipairs(sidebarRoot:GetDescendants()) do
			if (desc:IsA("TextButton") or desc:IsA("ImageButton") or desc:IsA("Frame"))
				and not string.find(string.lower(desc.Name), "search", 1, true)
				and not string.find(string.lower(desc.Name), "icon", 1, true)
				and not string.find(string.lower(desc.Name), "divider", 1, true)
				and not string.find(string.lower(desc.Name), "line", 1, true)
				and not desc:FindFirstAncestorWhichIsA("TextBox")
			then
				local lbl = desc:FindFirstChildWhichIsA("TextLabel", true)
				local hint = lbl and lbl.Text or (desc:IsA("TextButton") and desc.Text or "")
				if hint ~= "" and #hint <= 28 and not desc:FindFirstChild("SidebarNavIcon", true) then
					local key = resolveSidebarKey(desc, hint)
					if key then
						local existingImg = desc:FindFirstChildWhichIsA("ImageLabel", false)
						if existingImg and existingImg.Size.X.Offset <= 24 and existingImg.Size.Y.Offset <= 24 then
							existingImg.Name = "SidebarNavIcon"
							if activeIcons then
								activeIcons.apply(existingImg, key, {
									color = getPal().Muted,
								}, hint)
							else
								existingImg.Image = FALLBACK_IDS[key] or FALLBACK_IDS.sliders
								existingImg.ScaleType = Enum.ScaleType.Fit
								existingImg.ImageColor3 = getPal().Muted
							end
							table.insert(registry.sidebarItems, {
								container = desc,
								icon = existingImg,
								textHint = hint,
								matcher = activeMatcher,
							})
						else
							local holder = Instance.new("Frame")
							holder.Name = "SidebarIconHolder"
							holder.AnchorPoint = Vector2.new(0, 0.5)
							holder.Position = UDim2.new(0, 10, 0.5, 0)
							holder.Size = UDim2.fromOffset(16, 16)
							holder.BackgroundTransparency = 1
							holder.Parent = desc

							local created = mountIcon(
								holder,
								key,
								UDim2.fromOffset(14, 14),
								getPal().Muted,
								"SidebarNavIcon",
								hint
							)

							if lbl and lbl.Position.X.Offset < 28 then
								lbl.Position = UDim2.new(lbl.Position.X.Scale, math.max(lbl.Position.X.Offset, 32), lbl.Position.Y.Scale, lbl.Position.Y.Offset)
							end

							if created then
								table.insert(registry.sidebarItems, {
									container = desc,
									icon = created,
									textHint = hint,
									matcher = activeMatcher,
								})
							end
						end
					end
				end
			end
		end
	end

	local function createBaseRow(parent: Instance, labelText: string, order: number, showDivider: boolean?)
		local safeOrder = toNum(order, 1)
		local row = Instance.new("Frame")
		row.Name = "Row_" .. tostring(safeOrder)
		row.LayoutOrder = safeOrder
		row.Size = UDim2.new(1, 0, 0, 44)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local lbl = Instance.new("TextLabel")
		lbl.Position = UDim2.new(0, 0, 0, 0)
		lbl.Size = UDim2.new(0.56, 0, 1, -1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamMedium
		lbl.TextSize = 12.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		lbl.Text = tostring(labelText or "")
		lbl.Parent = row
		table.insert(registry.labels, lbl)

		attachRowDivider(row, showDivider)
		return row, lbl
	end

	local function createSublineInfo(parent: Instance, text: string, order: number, showDivider: boolean?)
		local safeOrder = toNum(order, 1)
		local row = Instance.new("Frame")
		row.LayoutOrder = safeOrder
		row.Size = UDim2.new(1, 0, 0, 28)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 1, -1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamMedium
		lbl.TextSize = 11.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = tostring(text or "")
		lbl.Parent = row
		table.insert(registry.mutedLabels, lbl)

		attachRowDivider(row, showDivider)
		return lbl
	end

	local function createPillButton(parent: Instance, labelText: string, btnText: string, order: number, onClick: (TextButton) -> (), danger: boolean?, showDivider: boolean?)
		local row = createBaseRow(parent, labelText, order, showDivider)

		local btn = Instance.new("TextButton")
		btn.AnchorPoint = Vector2.new(1, 0.5)
		btn.Position = UDim2.new(1, 0, 0.5, 0)
		btn.AutomaticSize = Enum.AutomaticSize.X
		btn.Size = UDim2.new(0, 0, 0, 30)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 11.5
		btn.AutoButtonColor = false
		btn.Parent = row
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 14)
		pad.PaddingRight = UDim.new(0, 14)
		pad.Parent = btn

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1
		stroke.Parent = btn

		btn.Text = tostring(btnText or "")
		btn.MouseButton1Click:Connect(function()
			onClick(btn)
		end)

		table.insert(registry.pills, {
			btn = btn,
			stroke = stroke,
			danger = danger == true,
		})
		return row, btn
	end

	local function createDropdownRow(parent: Instance, labelText: string, options: { string }, initialIdx: number, order: number, onChange: (string, number) -> (), showDivider: boolean?)
		local row = createBaseRow(parent, labelText, order, showDivider)
		local safeOptions = (type(options) == "table") and options or {}
		local idx = math.clamp(toNum(initialIdx, 1), 1, math.max(1, #safeOptions))

		local btn = Instance.new("TextButton")
		btn.AnchorPoint = Vector2.new(1, 0.5)
		btn.Position = UDim2.new(1, 0, 0.5, 0)
		btn.Size = UDim2.new(0, 168, 0, 30)
		btn.Font = Enum.Font.GothamMedium
		btn.TextSize = 11.5
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.AutoButtonColor = false
		btn.Parent = row
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 12)
		pad.PaddingRight = UDim.new(0, 10)
		pad.Parent = btn

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1
		stroke.Parent = btn

		local arrowHolder = Instance.new("Frame")
		arrowHolder.AnchorPoint = Vector2.new(1, 0.5)
		arrowHolder.Position = UDim2.new(1, 0, 0.5, 0)
		arrowHolder.Size = UDim2.fromOffset(14, 14)
		arrowHolder.BackgroundTransparency = 1
		arrowHolder.Parent = btn

		local arrowIcon = mountIcon(arrowHolder, "chevron_right", UDim2.fromOffset(10, 10), getPal().Muted, "DropdownArrowIcon", "chevron_right", 90)
		if arrowIcon then
			table.insert(registry.chevrons, {
				icon = arrowIcon,
				fallbackLbl = nil,
				getExpanded = function()
					return true
				end,
			})
		end

		local function refresh()
			btn.Text = tostring(safeOptions[idx] or "")
		end
		refresh()

		btn.MouseButton1Click:Connect(function()
			if #safeOptions > 0 then
				idx = (idx % #safeOptions) + 1
				refresh()
				onChange(safeOptions[idx], idx)
			end
		end)

		table.insert(registry.pills, {
			btn = btn,
			stroke = stroke,
			arrowIcon = arrowIcon,
			danger = false,
		})
		return row, btn
	end

	local function createUnderlineInputRow(parent: Instance, labelText: string, placeholder: string, initialText: string, order: number, onChanged: (string) -> (), showDivider: boolean?)
		local row = createBaseRow(parent, labelText, order, showDivider)

		local boxWrap = Instance.new("Frame")
		boxWrap.AnchorPoint = Vector2.new(1, 0.5)
		boxWrap.Position = UDim2.new(1, 0, 0.5, 0)
		boxWrap.Size = UDim2.new(0, 184, 0, 32)
		boxWrap.BorderSizePixel = 0
		boxWrap.Parent = row
		Instance.new("UICorner", boxWrap).CornerRadius = UDim.new(0, 6)

		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -16, 1, -4)
		box.Position = UDim2.new(0, 8, 0, 2)
		box.BackgroundTransparency = 1
		box.Font = Enum.Font.GothamMedium
		box.TextSize = 11.5
		box.TextXAlignment = Enum.TextXAlignment.Left
		box.ClearTextOnFocus = false
		box.PlaceholderText = tostring(placeholder or "")
		box.Text = tostring(initialText or "")
		box.Parent = boxWrap

		local underline = Instance.new("Frame")
		underline.Position = UDim2.new(0, 8, 1, -5)
		underline.Size = UDim2.new(1, -16, 0, 1)
		underline.BorderSizePixel = 0
		underline.Parent = boxWrap

		box:GetPropertyChangedSignal("Text"):Connect(function()
			onChanged(box.Text)
		end)

		table.insert(registry.inputs, {
			wrap = boxWrap,
			box = box,
			underline = underline,
		})
		return row, box
	end

	local function createToggleRow(parent: Instance, labelText: string, initial: boolean, order: number, onChanged: (boolean) -> (), showDivider: boolean?)
		local row, lbl = createBaseRow(parent, labelText, order, showDivider)
		local active = initial == true

		local track = Instance.new("TextButton")
		track.AnchorPoint = Vector2.new(1, 0.5)
		track.Position = UDim2.new(1, 0, 0.5, 0)
		track.Size = UDim2.fromOffset(44, 24)
		track.Text = ""
		track.AutoButtonColor = false
		track.BorderSizePixel = 0
		track.Parent = row
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local knob = Instance.new("Frame")
		knob.Size = UDim2.fromOffset(18, 18)
		knob.Position = active and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
		knob.BorderSizePixel = 0
		knob.Parent = track
		Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

		local function paint(pal)
			track.BackgroundColor3 = active and pal.Accent or pal.BgControl
			knob.BackgroundColor3 = active and Color3.fromRGB(255, 255, 255) or pal.Text
			knob.Position = active and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
		end

		track.MouseButton1Click:Connect(function()
			active = not active
			paint(getPal())
			onChanged(active)
		end)

		table.insert(registry.toggles, {
			label = lbl,
			paint = paint,
		})
		return row, track, function(v: boolean)
			active = (v == true)
			paint(getPal())
		end
	end

	local function createSliderRow(parent: Instance, labelText: string, minVal: number, maxVal: number, initialVal: number, suffix: string, order: number, onChanged: (number) -> (), showDivider: boolean?)
		local row, lbl = createBaseRow(parent, labelText, order, showDivider)
		local safeMin = toNum(minVal, 0)
		local safeMax = toNum(maxVal, 100)
		local current = math.clamp(toNum(initialVal, safeMin), safeMin, safeMax)
		local safeSuffix = tostring(suffix or "")

		local valBadge = Instance.new("TextLabel")
		valBadge.AnchorPoint = Vector2.new(1, 0.5)
		valBadge.Position = UDim2.new(1, 0, 0.5, 0)
		valBadge.Size = UDim2.fromOffset(54, 26)
		valBadge.Font = Enum.Font.GothamBold
		valBadge.TextSize = 11.5
		valBadge.Parent = row
		Instance.new("UICorner", valBadge).CornerRadius = UDim.new(0, 7)

		local valStroke = Instance.new("UIStroke")
		valStroke.Thickness = 1
		valStroke.Parent = valBadge

		local track = Instance.new("TextButton")
		track.AnchorPoint = Vector2.new(1, 0.5)
		track.Position = UDim2.new(1, -66, 0.5, 0)
		track.Size = UDim2.new(0.36, 0, 0, 4)
		track.Text = ""
		track.AutoButtonColor = false
		track.BorderSizePixel = 0
		track.Parent = row
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local thumb = Instance.new("Frame")
		thumb.AnchorPoint = Vector2.new(0.5, 0.5)
		thumb.Position = UDim2.new(0, 0, 0.5, 0)
		thumb.Size = UDim2.fromOffset(12, 12)
		thumb.Rotation = 45
		thumb.BorderSizePixel = 0
		thumb.Parent = track
		Instance.new("UICorner", thumb).CornerRadius = UDim.new(0, 2)

		local dragging = false

		local function syncVisual(v: number)
			local numV = toNum(v, current)
			current = math.clamp(math.floor(numV + 0.5), safeMin, safeMax)
			local ratio = (safeMax > safeMin) and ((current - safeMin) / (safeMax - safeMin)) or 0
			ratio = math.clamp(ratio, 0, 1)
			fill.Size = UDim2.new(ratio, 0, 1, 0)
			thumb.Position = UDim2.new(ratio, 0, 0.5, 0)
			valBadge.Text = tostring(current) .. safeSuffix
		end

		local function updateFromX(xPos: number)
			local absPos = track.AbsolutePosition.X
			local absSize = math.max(1, track.AbsoluteSize.X)
			local ratio = math.clamp((toNum(xPos, absPos) - absPos) / absSize, 0, 1)
			local nextVal = safeMin + ratio * (safeMax - safeMin)
			syncVisual(nextVal)
			onChanged(current)
		end

		track.MouseButton1Down:Connect(function(x)
			dragging = true
			updateFromX(x)
		end)

		UserInputService.InputChanged:Connect(function(input)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
				updateFromX(input.Position.X)
			end
		end)

		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
			end
		end)

		syncVisual(current)

		table.insert(registry.sliders, {
			label = lbl,
			track = track,
			fill = fill,
			thumb = thumb,
			valBadge = valBadge,
			valStroke = valStroke,
		})
		return row, syncVisual
	end

	local function createKeybindRow(parent: Instance, labelText: string, initialKey: Enum.KeyCode, order: number, onChanged: (Enum.KeyCode) -> (), showDivider: boolean?)
		local row = createBaseRow(parent, labelText, order, showDivider)
		local currentKey = (typeof(initialKey) == "EnumItem") and initialKey or Enum.KeyCode.LeftControl
		local listening = false

		local btn = Instance.new("TextButton")
		btn.AnchorPoint = Vector2.new(1, 0.5)
		btn.Position = UDim2.new(1, 0, 0.5, 0)
		btn.Size = UDim2.fromOffset(58, 28)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 11.5
		btn.AutoButtonColor = false
		btn.Parent = row
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1
		stroke.Parent = btn

		local function formatKey(kc: Enum.KeyCode): string
			if kc == Enum.KeyCode.LeftControl then
				return "LCtrl"
			elseif kc == Enum.KeyCode.RightControl then
				return "RCtrl"
			end
			return kc.Name
		end

		btn.Text = formatKey(currentKey)

		btn.MouseButton1Click:Connect(function()
			listening = true
			btn.Text = "..."
		end)

		UserInputService.InputBegan:Connect(function(input, gp)
			if listening and not gp and input.UserInputType == Enum.UserInputType.Keyboard then
				listening = false
				currentKey = input.KeyCode
				btn.Text = formatKey(currentKey)
				onChanged(currentKey)
			end
		end)

		table.insert(registry.pills, {
			btn = btn,
			stroke = stroke,
			danger = false,
		})
		return row, btn
	end

	local function createStatsRow(parent: Instance, leftTitle: string, leftVal: string, rightTitle: string, rightVal: string, order: number, showDivider: boolean?)
		local safeOrder = toNum(order, 1)
		local row = Instance.new("Frame")
		row.Name = "StatsRow_" .. tostring(safeOrder)
		row.LayoutOrder = safeOrder
		row.Size = UDim2.new(1, 0, 0, 54)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local function makeHalf(halfParent: Instance, okType: boolean, tText: string, vText: string)
			local icon = Instance.new("TextLabel")
			icon.AnchorPoint = Vector2.new(0, 0.5)
			icon.Position = UDim2.new(0, 2, 0.5, 0)
			icon.Size = UDim2.fromOffset(22, 22)
			icon.BackgroundTransparency = 1
			icon.Font = Enum.Font.GothamBold
			icon.TextSize = 13
			icon.Text = okType and "✓" or "⌛"
			icon.TextColor3 = okType and Color3.fromRGB(98, 204, 132) or Color3.fromRGB(235, 178, 86)
			icon.Parent = halfParent

			local tLbl = Instance.new("TextLabel")
			tLbl.Position = UDim2.new(0, 30, 0, 9)
			tLbl.Size = UDim2.new(1, -34, 0, 14)
			tLbl.BackgroundTransparency = 1
			tLbl.Font = Enum.Font.GothamBold
			tLbl.TextSize = 10.5
			tLbl.TextXAlignment = Enum.TextXAlignment.Left
			tLbl.Text = tostring(tText or "")
			tLbl.Parent = halfParent
			table.insert(registry.mutedLabels, tLbl)

			local vLbl = Instance.new("TextLabel")
			vLbl.Position = UDim2.new(0, 30, 0, 24)
			vLbl.Size = UDim2.new(1, -34, 0, 18)
			vLbl.BackgroundTransparency = 1
			vLbl.Font = Enum.Font.GothamBold
			vLbl.TextSize = 13.5
			vLbl.TextXAlignment = Enum.TextXAlignment.Left
			vLbl.Text = tostring(vText or "")
			vLbl.Parent = halfParent
			table.insert(registry.labels, vLbl)

			return vLbl
		end

		local leftHalf = Instance.new("Frame")
		leftHalf.Size = UDim2.new(0.5, -8, 1, -2)
		leftHalf.Position = UDim2.new(0, 0, 0, 0)
		leftHalf.BackgroundTransparency = 1
		leftHalf.Parent = row

		local midBar = Instance.new("Frame")
		midBar.AnchorPoint = Vector2.new(0.5, 0.5)
		midBar.Position = UDim2.new(0.5, 0, 0.5, -1)
		midBar.Size = UDim2.new(0, 2, 0, 34)
		midBar.BorderSizePixel = 0
		midBar.Parent = row
		table.insert(registry.dividers, midBar)

		local rightHalf = Instance.new("Frame")
		rightHalf.Size = UDim2.new(0.5, -8, 1, -2)
		rightHalf.Position = UDim2.new(0.5, 14, 0, 0)
		rightHalf.BackgroundTransparency = 1
		rightHalf.Parent = row

		local leftV = makeHalf(leftHalf, true, leftTitle, leftVal)
		local rightV = makeHalf(rightHalf, false, rightTitle, rightVal)

		attachRowDivider(row, showDivider)
		return leftV, rightV
	end

	local function createPaletteGrid(parent: Instance, palettes: { any }, order: number, onSelect: (number) -> (), showDivider: boolean?)
		local safeOrder = toNum(order, 1)

		local wrap = Instance.new("Frame")
		wrap.LayoutOrder = safeOrder
		wrap.Size = UDim2.new(1, 0, 0, 0)
		wrap.AutomaticSize = Enum.AutomaticSize.Y
		wrap.BackgroundTransparency = 1
		wrap.Parent = parent

		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 8)
		pad.PaddingBottom = UDim.new(0, 12)
		pad.Parent = wrap

		local grid = Instance.new("UIGridLayout")
		grid.CellSize = UDim2.new(0.25, -6, 0, 86)
		grid.CellPadding = UDim2.fromOffset(8, 8)
		grid.SortOrder = Enum.SortOrder.LayoutOrder
		grid.Parent = wrap

		local safePalettes = (type(palettes) == "table") and palettes or {}
		for i, palDef in ipairs(safePalettes) do
			local cardBtn = Instance.new("TextButton")
			cardBtn.Name = "Palette_" .. tostring(i)
			cardBtn.LayoutOrder = i
			cardBtn.Text = ""
			cardBtn.AutoButtonColor = false
			cardBtn.Parent = wrap
			Instance.new("UICorner", cardBtn).CornerRadius = UDim.new(0, 10)

			local stroke = Instance.new("UIStroke")
			stroke.Thickness = 1
			stroke.Parent = cardBtn

			local cA = (type(palDef) == "table" and (palDef.OrbA or palDef.Accent)) or Color3.fromRGB(115, 125, 245)
			local cB = (type(palDef) == "table" and palDef.OrbB) or cA

			local orb = Instance.new("Frame")
			orb.AnchorPoint = Vector2.new(0.5, 0)
			orb.Position = UDim2.new(0.5, 0, 0, 12)
			orb.Size = UDim2.fromOffset(36, 36)
			orb.BackgroundColor3 = cA
			orb.BorderSizePixel = 0
			orb.Parent = cardBtn
			Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)

			local grad = Instance.new("UIGradient")
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, cA),
				ColorSequenceKeypoint.new(1, cB),
			})
			grad.Rotation = 135
			grad.Parent = orb

			local highlight = Instance.new("Frame")
			highlight.Position = UDim2.new(0.2, 0, 0.18, 0)
			highlight.Size = UDim2.fromOffset(7, 7)
			highlight.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			highlight.BackgroundTransparency = 0.25
			highlight.BorderSizePixel = 0
			highlight.Parent = orb
			Instance.new("UICorner", highlight).CornerRadius = UDim.new(1, 0)

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Position = UDim2.new(0, 4, 1, -24)
			nameLbl.Size = UDim2.new(1, -8, 0, 18)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Font = Enum.Font.GothamMedium
			nameLbl.TextSize = 11
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			nameLbl.Text = (type(palDef) == "table" and palDef.Name) and tostring(palDef.Name) or ("Theme " .. tostring(i))
			nameLbl.Parent = cardBtn

			cardBtn.MouseButton1Click:Connect(function()
				onSelect(i)
				if type(onStyleDirty) == "function" then
					onStyleDirty()
				end
			end)

			table.insert(registry.swatches, {
				index = i,
				btn = cardBtn,
				stroke = stroke,
				label = nameLbl,
			})
		end

		attachRowDivider(wrap, showDivider)
		return wrap
	end

	local function applyTheme()
		local pal = getPal()

		for _, h in ipairs(registry.headers) do
			h.TextColor3 = pal.Text
		end
		for _, m in ipairs(registry.mutedLabels) do
			m.TextColor3 = pal.Muted
		end
		for _, l in ipairs(registry.labels) do
			l.TextColor3 = pal.Text
		end
		for _, d in ipairs(registry.dividers) do
			d.BackgroundColor3 = pal.Line
		end
		for _, sf in ipairs(registry.scrollFrames) do
			if sf and sf.Parent then
				sf.ScrollBarImageColor3 = pal.Line
			end
		end
		for _, tIcon in ipairs(registry.themedIcons) do
			if tIcon and tIcon.Parent then
				tIcon.ImageColor3 = pal.Accent
			end
		end
		for _, ch in ipairs(registry.chevrons) do
			if ch.icon and ch.icon.Parent then
				local isExp = type(ch.getExpanded) == "function" and ch.getExpanded() or true
				ch.icon.Rotation = isExp and 90 or 0
				ch.icon.ImageColor3 = pal.Muted
			end
		end
		for _, sb in ipairs(registry.sidebarItems) do
			if sb.icon and sb.icon.Parent then
				local isSelected = type(sb.matcher) == "function" and sb.matcher(sb.container, sb.textHint) or false
				sb.icon.ImageColor3 = isSelected and pal.Accent or pal.Muted
			end
		end
		for _, sh in ipairs(registry.subHeaders) do
			sh.badge.BackgroundColor3 = pal.BgCard
			sh.badgeStroke.Color = pal.Line
			if sh.iconImg then
				sh.iconImg.ImageColor3 = pal.Accent
			end
			if sh.iconLbl then
				sh.iconLbl.TextColor3 = pal.Accent
			end
			sh.titleLbl.TextColor3 = pal.Text
			if sh.line then
				sh.line.BackgroundColor3 = pal.Line
			end
			if sh.chevronEntry then
				local isExp = type(sh.chevronEntry.getExpanded) == "function" and sh.chevronEntry.getExpanded() or true
				syncChevronVisual(sh.chevronEntry, isExp, pal)
			end
		end
		for _, p in ipairs(registry.pills) do
			p.btn.BackgroundColor3 = pal.BgControl
			p.btn.TextColor3 = p.danger and Color3.fromRGB(238, 108, 128) or pal.Text
			p.stroke.Color = p.danger and Color3.fromRGB(165, 62, 82) or pal.Line
			if p.arrowIcon then
				p.arrowIcon.ImageColor3 = pal.Muted
			end
		end
		for _, inp in ipairs(registry.inputs) do
			inp.wrap.BackgroundColor3 = pal.BgCard
			inp.box.TextColor3 = pal.Text
			inp.box.PlaceholderColor3 = pal.Muted
			inp.underline.BackgroundColor3 = pal.Line:Lerp(pal.Accent, 0.35)
		end
		for _, t in ipairs(registry.toggles) do
			t.label.TextColor3 = pal.Text
			t.paint(pal)
		end
		for _, sl in ipairs(registry.sliders) do
			sl.label.TextColor3 = pal.Text
			sl.track.BackgroundColor3 = pal.BgControl
			sl.fill.BackgroundColor3 = pal.Accent
			sl.thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			sl.valBadge.BackgroundColor3 = pal.BgControl
			sl.valBadge.TextColor3 = pal.Text
			sl.valStroke.Color = pal.Line
		end
		for _, sw in ipairs(registry.swatches) do
			local active = (sw.index == toNum(safeState.paletteIndex, 1))
			sw.btn.BackgroundColor3 = pal.BgCard
			sw.stroke.Color = active and pal.Text or pal.Line
			sw.stroke.Thickness = active and 1.6 or 1
			sw.label.TextColor3 = active and pal.Text or pal.Muted
		end
	end

	return {
		createGroupHeader = createGroupHeader,
		createCollapsibleGroup = createCollapsibleGroup,
		createIconBadgeRow = createIconBadgeRow,
		createCustomIcon48 = createCustomIcon48,
		createSublineInfo = createSublineInfo,
		createPillButton = createPillButton,
		createDropdownRow = createDropdownRow,
		createUnderlineInputRow = createUnderlineInputRow,
		createToggleRow = createToggleRow,
		createSliderRow = createSliderRow,
		createKeybindRow = createKeybindRow,
		createStatsRow = createStatsRow,
		createPaletteGrid = createPaletteGrid,
		bindSidebarIcons = bindSidebarIcons,
		polishScrollFrame = polishScrollFrame,
		applyTheme = applyTheme,
	}
end

return Rows
end

__MODULES["src/tabs/system/Server.luau"] = function()
-- DivineHub/tabs/system/Server.luau
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")

local ServerMod = {}

function ServerMod.build(parentPage, ctx, rows, orderBase: number)
	local localPlayer = Players.LocalPlayer
	local modes = { "Ít người nhất", "Ngẫu nhiên", "Đông người" }
	local modeIdx = 1
	local targetJobId = ""
	local autoRejoin = false
	local autoLoad = false

	local section = Instance.new("Frame")
	section.Name = "Section_Server"
	section.LayoutOrder = orderBase
	section.Size = UDim2.new(1, 0, 0, 0)
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.BackgroundTransparency = 1
	section.Parent = parentPage

	local secLayout = Instance.new("UIListLayout")
	secLayout.Padding = UDim.new(0, 6)
	secLayout.SortOrder = Enum.SortOrder.LayoutOrder
	secLayout.Parent = section

	local _, serverBody = rows.createCollapsibleGroup(section, "SERVER", "[]", 1, true)

	local shortJob = string.sub(tostring(game.JobId), 1, 13)
	rows.createSublineInfo(
		serverBody,
		string.format("| %d / %d players  -  %s", #Players:GetPlayers(), Players.MaxPlayers, shortJob),
		1,
		true
	)

	rows.createDropdownRow(serverBody, "Đổi sang", modes, modeIdx, 2, function(_, idx)
		modeIdx = idx
	end, true)

	rows.createPillButton(serverBody, "Đổi server", "Đổi server", 3, function(btn)
		btn.Text = "Đang tìm..."
		local ok, data = pcall(function()
			local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
			return HttpService:JSONDecode(game:HttpGet(url))
		end)
		if ok and type(data) == "table" and type(data.data) == "table" then
			for _, srv in ipairs(data.data) do
				if srv.id and srv.id ~= game.JobId and (srv.playing or 0) < (srv.maxPlayers or 1) then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, localPlayer)
					return
				end
			end
		end
		btn.Text = "Đổi server"
	end, false, true)

	rows.createPillButton(serverBody, "Vào lại server này", "Vào lại", 4, function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
	end, false, true)

	rows.createPillButton(serverBody, "Sao chép Job ID", "Sao chép", 5, function(btn)
		if typeof(setclipboard) == "function" then
			pcall(setclipboard, tostring(game.JobId))
			btn.Text = "Đã chép"
			task.delay(1.1, function()
				if btn.Parent then
					btn.Text = "Sao chép"
				end
			end)
		end
	end, false, false)

	local _, rejoinBody = rows.createCollapsibleGroup(section, "VÀO VÀ Ở LẠI", "↻", 2, true)

	rows.createUnderlineInputRow(rejoinBody, "Job ID", "Dán Job ID", "", 1, function(txt)
		targetJobId = string.gsub(txt, "%s+", "")
	end, true)

	rows.createPillButton(rejoinBody, "Vào server đó", "Vào", 2, function()
		if targetJobId ~= "" then
			TeleportService:TeleportToPlaceInstance(game.PlaceId, targetJobId, localPlayer)
		end
	end, false, true)

	rows.createToggleRow(rejoinBody, "Vào lại khi bị kick", autoRejoin, 3, function(v)
		autoRejoin = v
	end, true)

	rows.createToggleRow(rejoinBody, "Auto load script", autoLoad, 4, function(v)
		autoLoad = v
	end, false)

	GuiService.ErrorMessageChanged:Connect(function(msg)
		if autoRejoin and msg and msg ~= "" then
			task.wait(1.5)
			pcall(function()
				TeleportService:Teleport(game.PlaceId, localPlayer)
			end)
		end
	end)

	localPlayer.OnTeleport:Connect(function(tpState)
		if autoLoad and tpState == Enum.TeleportState.Started and typeof(queue_on_teleport) == "function" then
			pcall(queue_on_teleport, [[loadstring(game:HttpGet("https://raw.githubusercontent.com/hung170502/ThrowTridentForAnimals/main/init.luau"))()]])
		end
	end)

	return { section = section }
end

return ServerMod
end

__MODULES["src/tabs/system/Webhook.luau"] = function()
-- DivineHub/tabs/system/Webhook.luau
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local WebhookMod = {}

local function toNum(val, fallback: number): number
	return (type(val) == "number") and val or fallback
end

function WebhookMod.build(parentPage, ctx, rows, orderBase: number)
	local localPlayer = Players.LocalPlayer
	local baseOrder = toNum(orderBase, 20)
	local webhookUrl = ""
	local pingEveryone = false
	local pingUserId = ""
	local pingRoleId = ""
	local sendStolenEgg = false
	local sentCount = 0
	local pendingCount = 0

	local section = Instance.new("Frame")
	section.Name = "Section_Webhook"
	section.LayoutOrder = baseOrder
	section.Size = UDim2.new(1, 0, 0, 0)
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.BackgroundTransparency = 1
	section.Parent = parentPage

	local secLayout = Instance.new("UIListLayout")
	secLayout.Padding = UDim.new(0, 6)
	secLayout.SortOrder = Enum.SortOrder.LayoutOrder
	secLayout.Parent = section

	rows.createGroupHeader(section, "02", "WEBHOOK", 1)

	local _, dcBody = rows.createCollapsibleGroup(section, "DISCORD WEBHOOK", "◈", 2, true)

	rows.createUnderlineInputRow(dcBody, "Webhook URL", "https://discord.com/api/webhooks/...", "", 1, function(txt)
		webhookUrl = string.gsub(tostring(txt or ""), "^%s*(.-)%s*$", "%1")
	end, true)

	rows.createToggleRow(dcBody, "Ping everyone", pingEveryone, 2, function(v)
		pingEveryone = (v == true)
	end, true)

	rows.createUnderlineInputRow(dcBody, "ID user để ping", "ID user Discord", "", 3, function(txt)
		pingUserId = string.gsub(tostring(txt or ""), "%s+", "")
	end, true)

	rows.createUnderlineInputRow(dcBody, "ID role để ping", "ID role Discord", "", 4, function(txt)
		pingRoleId = string.gsub(tostring(txt or ""), "%s+", "")
	end, true)

	local sentLbl, pendingLbl = rows.createStatsRow(dcBody, "ĐÃ GỬI", "--", "ĐANG CHỜ", "--", 5, true)

	rows.createPillButton(dcBody, "Gửi thử một bài", "Thử", 6, function(btn)
		if webhookUrl == "" then
			btn.Text = "Thiếu URL"
			task.delay(1.1, function()
				if btn.Parent then
					btn.Text = "Thử"
				end
			end)
			return
		end

		pendingCount += 1
		pendingLbl.Text = tostring(pendingCount)
		btn.Text = "..."

		local prefix = ""
		if pingEveryone then
			prefix ..= "@everyone "
		end
		if pingRoleId ~= "" then
			prefix ..= "<@&" .. pingRoleId .. "> "
		end
		if pingUserId ~= "" then
			prefix ..= "<@" .. pingUserId .. "> "
		end

		local reqFn = (typeof(request) == "function" and request)
			or (typeof(http_request) == "function" and http_request)
			or (syn and type(syn.request) == "function" and syn.request)

		local ok = false
		if reqFn then
			ok = pcall(function()
				reqFn({
					Url = webhookUrl,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = HttpService:JSONEncode({
						content = prefix .. "**DivineHub** — Test webhook thành công! (" .. tostring(localPlayer.Name) .. ")",
					}),
				})
			end)
		end

		pendingCount = math.max(0, pendingCount - 1)
		pendingLbl.Text = pendingCount > 0 and tostring(pendingCount) or "--"
		if ok then
			sentCount += 1
			sentLbl.Text = tostring(sentCount)
			btn.Text = "Đã gửi"
		else
			btn.Text = "Lỗi"
		end

		task.delay(1.1, function()
			if btn.Parent then
				btn.Text = "Thử"
			end
		end)
	end, false, false)

	local _, whatBody = rows.createCollapsibleGroup(section, "GỬI NHỮNG GÌ", "★", 3, true)

	rows.createToggleRow(whatBody, "Gửi trứng đã trộm", sendStolenEgg, 1, function(v)
		sendStolenEgg = (v == true)
	end, false)

	return { section = section }
end

return WebhookMod
end

__MODULES["src/tabs/system/Optimize.luau"] = function()
-- DivineHub/tabs/system/Optimize.luau
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local OptimizeMod = {}

function OptimizeMod.build(parentPage, ctx, rows, orderBase: number)
	local lowGraphics = false
	local optimizeModes = { "Cân bằng", "Siêu nhẹ", "Tối đa" }
	local disable3D = false
	local bgColors = { "Đen", "Tối xanh", "Xám" }
	local hideGameUi = false
	local fpsCap = 360
	local showFpsPing = true
	local hideOthersBase = true
	local hideMyBase = true

	local section = Instance.new("Frame")
	section.Name = "Section_Optimize"
	section.LayoutOrder = orderBase
	section.Size = UDim2.new(1, 0, 0, 0)
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.BackgroundTransparency = 1
	section.Parent = parentPage

	local secLayout = Instance.new("UIListLayout")
	secLayout.Padding = UDim.new(0, 6)
	secLayout.SortOrder = Enum.SortOrder.LayoutOrder
	secLayout.Parent = section

	rows.createGroupHeader(section, "03", "TỐI ƯU", 1)

	local _, gfxBody = rows.createCollapsibleGroup(section, "ĐỒ HỌA", "◎", 2, true)

	rows.createToggleRow(gfxBody, "Đồ họa thấp", lowGraphics, 1, function(v)
		lowGraphics = v
		pcall(function()
			settings().Rendering.QualityLevel = v and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
			Lighting.GlobalShadows = not v
		end)
	end, true)

	rows.createDropdownRow(gfxBody, "Chế độ tối ưu", optimizeModes, 1, 2, function(_, idx)
		pcall(function()
			if idx == 2 then
				Lighting.GlobalShadows = false
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			elseif idx == 3 then
				Lighting.GlobalShadows = false
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			else
				Lighting.GlobalShadows = true
				settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
			end
		end)
	end, true)

	rows.createToggleRow(gfxBody, "Tắt render 3D", disable3D, 3, function(v)
		disable3D = v
		pcall(function()
			RunService:Set3dRenderingEnabled(not v)
		end)
	end, true)

	rows.createDropdownRow(gfxBody, "Màu nền", bgColors, 1, 4, function()
		if type(ctx.applyAllStyles) == "function" then
			ctx.applyAllStyles()
		end
	end, true)

	rows.createToggleRow(gfxBody, "Ẩn UI game", hideGameUi, 5, function(v)
		hideGameUi = v
		pcall(function()
			local starterGui = game:GetService("StarterGui")
			starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, not v)
		end)
	end, false)

	local _, fpsBody = rows.createCollapsibleGroup(section, "KHUNG HÌNH", "◔", 3, true)

	rows.createSliderRow(fpsBody, "Giới hạn FPS", 30, 360, fpsCap, "", 1, function(v)
		fpsCap = v
		if typeof(setfpscap) == "function" then
			pcall(setfpscap, v)
		end
	end, true)

	rows.createToggleRow(fpsBody, "Hiện FPS và ping", showFpsPing, 2, function(v)
		showFpsPing = v
		pcall(function()
			local perf = game:GetService("StarterGui"):FindFirstChild("PerformanceStats")
			if perf then
				perf.Enabled = v
			end
		end)
	end, false)

	local _, basesBody = rows.createCollapsibleGroup(section, "BASES", "▼", 4, true)

	rows.createToggleRow(basesBody, "Ẩn pet và trứng của người khác", hideOthersBase, 1, function(v)
		hideOthersBase = v
	end, true)

	rows.createToggleRow(basesBody, "Ẩn pet và trứng của tôi", hideMyBase, 2, function(v)
		hideMyBase = v
	end, false)

	return { section = section }
end

return OptimizeMod
end

__MODULES["src/tabs/system/SystemAssembler.luau"] = function()
-- DivineHub/tabs/system/SystemAssembler.luau
local SystemAssembler = {}

local SUB_MODULES = {
	{ key = "Server",   path = "tabs/system/Server.luau",   order = 10 },
	{ key = "Webhook",  path = "tabs/system/Webhook.luau",  order = 20 },
	{ key = "Optimize", path = "tabs/system/Optimize.luau", order = 30 },
	{ key = "UI",       path = "tabs/system/UI.luau",       order = 40 },
	{ key = "Config",   path = "tabs/system/Config.luau",   order = 50 },
}

local function clearStaleChildren(parentPage: Instance)
	for _, child in ipairs(parentPage:GetChildren()) do
		if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
			child:Destroy()
		end
	end
end

function SystemAssembler.assemble(parentPage, ctx)
	assert(typeof(parentPage) == "Instance", "Cần parentPage hợp lệ")
	assert(type(ctx) == "table" and type(ctx.loadModule) == "function", "Cần ctx.loadModule để nạp các file lẻ")

	clearStaleChildren(parentPage)

	local listLayout = parentPage:FindFirstChildOfClass("UIListLayout")
	if listLayout then
		listLayout.SortOrder = Enum.SortOrder.LayoutOrder
		listLayout.Padding = UDim.new(0, 8)
	end

	local RowsMod = ctx.loadModule("tabs/system/Rows.luau")
	assert(type(RowsMod) == "table" and type(RowsMod.new) == "function", "Rows.luau không hợp lệ")

	local rows = RowsMod.new(ctx.theme, ctx.state, ctx.applyAllStyles)
	local sections = {}

	for _, item in ipairs(SUB_MODULES) do
		local okLoad, mod = pcall(ctx.loadModule, item.path)
		if not okLoad or type(mod) ~= "table" or type(mod.build) ~= "function" then
			warn("[SystemAssembler] Lỗi nạp module " .. item.path .. ":", mod)
			continue
		end

		local okBuild, built = pcall(mod.build, parentPage, ctx, rows, item.order)
		if not okBuild then
			warn("[SystemAssembler] Lỗi build " .. item.key .. ":", built)
			continue
		end

		if type(built) == "table" and built.section then
			built.section.LayoutOrder = item.order
			sections[item.key] = built.section
		end
	end

	if type(rows.applyTheme) == "function" then
		pcall(rows.applyTheme)
	end

	return {
		sections = sections,
		applyTheme = rows.applyTheme,
	}
end

return SystemAssembler
end

__MODULES["src/features/AutoTrain.lua"] = function()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local AutoTrain = {
	Enabled = false,
	TargetPlayerName = LocalPlayer.Name,
	GraceDelay = 1.5,
	CheckInterval = 0.25,
	RatePerSec = 0,
}

function AutoTrain.GetTargetPlayer(): Player?
	return Players:FindFirstChild(AutoTrain.TargetPlayerName) or LocalPlayer
end

function AutoTrain.GetBeltForPlayer(plr: Player?): BasePart?
	if not plr then return nil end
	local baseNum = plr:GetAttribute("Base")
	local bases = workspace:FindFirstChild("Bases")
	local targetBase = bases and baseNum and bases:FindFirstChild("Base" .. tostring(baseNum))
	local treadmill = targetBase and targetBase:FindFirstChild("Treadmill")
	local belt = treadmill and treadmill:FindFirstChild("Belt")
	return (belt and belt:IsA("BasePart")) and belt or nil
end

function AutoTrain.TeleportToTargetBelt()
	local target = AutoTrain.GetTargetPlayer()
	local belt = AutoTrain.GetBeltForPlayer(target)
	local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if hrp and belt then
		hrp.CFrame = belt.CFrame + Vector3.new(0, 3, 0)
	end
end

function AutoTrain.Start(isAliveFn: () -> boolean)
	task.spawn(function()
		local offSince: number? = nil
		while isAliveFn() do
			if AutoTrain.Enabled then
				local belt = AutoTrain.GetBeltForPlayer(AutoTrain.GetTargetPlayer())
				local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if hrp and belt then
					local onT = LocalPlayer:GetAttribute("OnTreadmill")
					local dist = (hrp.Position - belt.Position).Magnitude
					if dist > 12 then
						hrp.CFrame = belt.CFrame + Vector3.new(0, 3, 0)
						offSince = nil
					elseif onT == false then
						offSince = offSince or os.clock()
						if (os.clock() - offSince) >= AutoTrain.GraceDelay then
							hrp.CFrame = belt.CFrame + Vector3.new(0, 3, 0)
							offSince = nil
						end
					else
						offSince = nil
					end
				end
			else
				offSince = nil
			end
			task.wait(AutoTrain.CheckInterval)
		end
	end)

	task.spawn(function()
		local lastSpeed = tonumber(LocalPlayer:GetAttribute("Speed")) or 0
		local lastTime = os.clock()
		while isAliveFn() do
			task.wait(2)
			local nowSpeed = tonumber(LocalPlayer:GetAttribute("Speed")) or 0
			local dt = os.clock() - lastTime
			if dt > 0 then
				AutoTrain.RatePerSec = (nowSpeed - lastSpeed) / dt
			end
			lastSpeed = nowSpeed
			lastTime = os.clock()
		end
	end)
end

return AutoTrain

end

__MODULES["src/features/ServerTools.lua"] = function()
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

end

__MODULES["src/features/WebhookNotifier.lua"] = function()
local HttpService = game:GetService("HttpService")

local WebhookNotifier = {}

local function getRequestFn()
	if type(request) == "function" then return request end
	if type(http_request) == "function" then return http_request end
	if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
	return nil
end

function WebhookNotifier.Send(cfg, title: string, description: string)
	local url = cfg.WebhookUrl or ""
	if not string.find(url, "^https://discord%.com/api/webhooks/") then
		return false, "Webhook URL chưa hợp lệ"
	end
	local req = getRequestFn()
	if not req then
		return false, "Executor không hỗ trợ HTTP request"
	end

	local contentParts = {}
	if cfg.PingEveryone then
		table.insert(contentParts, "@everyone")
	end
	if cfg.PingRoleId and cfg.PingRoleId ~= "" then
		table.insert(contentParts, "<@&" .. cfg.PingRoleId .. ">")
	end
	if cfg.PingUserId and cfg.PingUserId ~= "" then
		table.insert(contentParts, "<@" .. cfg.PingUserId .. ">")
	end

	local payload = {
		content = table.concat(contentParts, " "),
		embeds = {
			{
				title = title,
				description = description,
				color = 0x6366F1,
				footer = { text = "DIVINE • Steal An Egg" },
			},
		},
	}

	local ok, err = pcall(function()
		req({
			Url = url,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode(payload),
		})
	end)
	return ok, tostring(err)
end

return WebhookNotifier

end

__MODULES["src/features/OptimizeTools.lua"] = function()
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local OptimizeTools = {}

function OptimizeTools.Apply(cfg)
	pcall(function()
		if type(setfpscap) == "function" then
			setfpscap(tonumber(cfg.FpsCap) or 360)
		end
	end)

	pcall(function()
		RunService:Set3dRenderingEnabled(not cfg.Disable3DRender)
	end)

	if cfg.LowGraphics then
		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		for _, inst in ipairs(workspace:GetDescendants()) do
			if inst:IsA("ParticleEmitter") or inst:IsA("Trail") then
				inst.Enabled = false
			elseif inst:IsA("BasePart") then
				inst.Material = Enum.Material.SmoothPlastic
			end
		end
	end

	local darken = Lighting:FindFirstChild("DivineDarkenCC")
	if not darken then
		darken = Instance.new("ColorCorrectionEffect")
		darken.Name = "DivineDarkenCC"
		darken.Parent = Lighting
	end
	darken.Brightness = -((tonumber(cfg.DarkenGamePercent) or 0) / 100) * 0.65
end

function OptimizeTools.TogglePetsVisibility(hideOthers: boolean, hideMine: boolean)
	local bases = workspace:FindFirstChild("Bases")
	if not bases then return end
	local myBase = game:GetService("Players").LocalPlayer:GetAttribute("Base")

	for _, base in ipairs(bases:GetChildren()) do
		local isMine = (myBase ~= nil and base.Name == "Base" .. tostring(myBase))
		local shouldHide = (isMine and hideMine) or ((not isMine) and hideOthers)
		local slots = base:FindFirstChild("Slots")
		if slots then
			for _, desc in ipairs(slots:GetDescendants()) do
				if desc:IsA("BasePart") then
					desc.LocalTransparencyModifier = shouldHide and 1 or 0
				end
			end
		end
	end
end

return OptimizeTools

end

__MODULES["src/ui/SubGroupIcons.luau"] = function()
--!strict
local SubGroupIcons = {}

function SubGroupIcons.build(parent: Instance, iconKind: string?): GuiObject?
	if iconKind ~= "sliders" and iconKind ~= "palette" then
		return nil
	end

	local baseZ = (parent:IsA("GuiObject") and parent.ZIndex or 1) + 15

	local badge = Instance.new("Frame")
	badge.Name = "SubGroupIconBadge_" .. tostring(iconKind)
	badge.Size = UDim2.fromOffset(24, 24)
	badge.Position = UDim2.fromOffset(-2, -2)
	badge.BackgroundColor3 = Color3.fromRGB(44, 47, 84)
	badge.BackgroundTransparency = 0.2
	badge.BorderSizePixel = 0
	badge.ZIndex = baseZ
	badge.Parent = parent
	Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 7)

	local badgeStroke = Instance.new("UIStroke")
	badgeStroke.Thickness = 1
	badgeStroke.Color = Color3.fromRGB(104, 113, 176)
	badgeStroke.Transparency = 0.45
	badgeStroke.Parent = badge

	local canvas = Instance.new("Frame")
	canvas.Name = "GlyphCanvas"
	canvas.Size = UDim2.fromOffset(18, 18)
	canvas.Position = UDim2.fromOffset(3, 3)
	canvas.BackgroundTransparency = 1
	canvas.BorderSizePixel = 0
	canvas.ZIndex = baseZ + 1
	canvas.Parent = badge

	local axisCol = Color3.fromRGB(168, 177, 232)
	local pipCol = Color3.fromRGB(224, 229, 255)

	if iconKind == "sliders" then
		local function px(v24: number): number
			return math.round(v24 * 18 / 24)
		end

		local slidersSpec = {
			{ x24 = 5, barY24 = 14 },
			{ x24 = 12, barY24 = 8 },
			{ x24 = 19, barY24 = 16 },
		}

		for _, item in ipairs(slidersSpec) do
			local cx = px(item.x24)
			local by = px(item.barY24)
			local topStart = px(3)
			local botEnd = px(21)

			local topH = math.max(0, (by - 1) - topStart)
			if topH > 0 then
				local topSeg = Instance.new("Frame")
				topSeg.Name = "SliderTop"
				topSeg.Size = UDim2.fromOffset(2, topH)
				topSeg.Position = UDim2.fromOffset(cx, topStart)
				topSeg.BackgroundColor3 = axisCol
				topSeg.BackgroundTransparency = 0.08
				topSeg.BorderSizePixel = 0
				topSeg.ZIndex = baseZ + 1
				topSeg.Parent = canvas
				Instance.new("UICorner", topSeg).CornerRadius = UDim.new(1, 0)
			end

			local botStart = by + 2
			local botH = math.max(0, botEnd - botStart)
			if botH > 0 then
				local botSeg = Instance.new("Frame")
				botSeg.Name = "SliderBottom"
				botSeg.Size = UDim2.fromOffset(2, botH)
				botSeg.Position = UDim2.fromOffset(cx, botStart)
				botSeg.BackgroundColor3 = axisCol
				botSeg.BackgroundTransparency = 0.08
				botSeg.BorderSizePixel = 0
				botSeg.ZIndex = baseZ + 1
				botSeg.Parent = canvas
				Instance.new("UICorner", botSeg).CornerRadius = UDim.new(1, 0)
			end

			local bar = Instance.new("Frame")
			bar.Name = "SliderBar"
			bar.Size = UDim2.fromOffset(6, 2)
			bar.Position = UDim2.fromOffset(cx - 2, by)
			bar.BackgroundColor3 = pipCol
			bar.BorderSizePixel = 0
			bar.ZIndex = baseZ + 2
			bar.Parent = canvas
			Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
		end
	elseif iconKind == "palette" then
		local ringHolder = Instance.new("Frame")
		ringHolder.Name = "PaletteRingHolder"
		ringHolder.Size = UDim2.fromOffset(14, 14)
		ringHolder.Position = UDim2.fromOffset(2, 2)
		ringHolder.BackgroundTransparency = 1
		ringHolder.BorderSizePixel = 0
		ringHolder.ZIndex = baseZ + 1
		ringHolder.Parent = canvas
		Instance.new("UICorner", ringHolder).CornerRadius = UDim.new(1, 0)

		local ringStroke = Instance.new("UIStroke")
		ringStroke.Thickness = 1.4
		ringStroke.Color = pipCol
		ringStroke.Transparency = 0.08
		ringStroke.Parent = ringHolder

		local dots = {
			{ 4, 4, pipCol },
			{ 9, 4, axisCol },
			{ 4, 9, axisCol },
		}
		for _, pt in ipairs(dots) do
			local pip = Instance.new("Frame")
			pip.Name = "PaletteDot"
			pip.Size = UDim2.fromOffset(2, 2)
			pip.Position = UDim2.fromOffset(pt[1], pt[2])
			pip.BackgroundColor3 = pt[3]
			pip.BorderSizePixel = 0
			pip.ZIndex = baseZ + 2
			pip.Parent = ringHolder
			Instance.new("UICorner", pip).CornerRadius = UDim.new(1, 0)
		end
	end

	return badge
end

return SubGroupIcons
end

__MODULES["src/ui/Components.luau"] = function()
-- DivineHub/ui/Components.luau
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Components = {}

local FALLBACK_ACCENT = Color3.fromRGB(115, 125, 245)
local FALLBACK_MUTED = Color3.fromRGB(38, 42, 62)

local function resolveSubGroupIcons()
	local okEnv, env = pcall(function()
		local fn = rawget(_G, "getgenv")
		return (typeof(fn) == "function") and fn() or nil
	end)
	if okEnv and type(env) == "table" then
		local sharedHub = env.DivineHub or env.DivineHubShared
		if type(sharedHub) == "table" and type(sharedHub.SubGroupIcons) == "table" then
			return sharedHub.SubGroupIcons
		end
	end

	local okScript, parent = pcall(function()
		return script and script.Parent or nil
	end)
	if okScript and typeof(parent) == "Instance" then
		local mod = parent:FindFirstChild("SubGroupIcons")
		if mod and mod:IsA("ModuleScript") then
			local okReq, loaded = pcall(require, mod)
			if okReq and type(loaded) == "table" and type(loaded.build) == "function" then
				return loaded
			end
		end
	end
	return nil
end

function Components.new(getActivePalette, subGroupIconsMod)
	warn("[DivineHub] Components loaded 8a5083d")
	local subGroupIcons = (type(subGroupIconsMod) == "table" and type(subGroupIconsMod.build) == "function")
		and subGroupIconsMod
		or resolveSubGroupIcons()

	local self = {
		searchableEntries = {},
		headerTags = {},
		headerTitles = {},
		cardBundles = {},
		toggleRegistry = {},
		sliderRegistry = {},
		keybindRegistry = {},
	}

	local function safePalette()
		local pal = (type(getActivePalette) == "function") and getActivePalette() or nil
		if type(pal) ~= "table" then
			return { Accent = FALLBACK_ACCENT, BgControl = FALLBACK_MUTED }
		end
		return {
			Accent = (typeof(pal.Accent) == "Color3") and pal.Accent or FALLBACK_ACCENT,
			BgControl = (typeof(pal.BgControl) == "Color3") and pal.BgControl or FALLBACK_MUTED,
		}
	end

	function self.createSectionHeader(parent: Instance, indexTag: string, titleText: string, order: number)
		local hdr = Instance.new("Frame")
		hdr.LayoutOrder = order
		hdr.Size = UDim2.new(1, 0, 0, 22)
		hdr.BackgroundTransparency = 1
		hdr.Parent = parent

		local tagLbl = Instance.new("TextLabel")
		tagLbl.Size = UDim2.fromOffset(22, 22)
		tagLbl.BackgroundTransparency = 1
		tagLbl.Font = Enum.Font.GothamBold
		tagLbl.TextSize = 11
		tagLbl.TextXAlignment = Enum.TextXAlignment.Left
		tagLbl.Text = indexTag
		tagLbl.Parent = hdr

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -24, 1, 0)
		titleLbl.Position = UDim2.fromOffset(22, 0)
		titleLbl.BackgroundTransparency = 1
		titleLbl.Font = Enum.Font.GothamBold
		titleLbl.TextSize = 11.5
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = string.upper(titleText)
		titleLbl.Parent = hdr

		table.insert(self.headerTags, tagLbl)
		table.insert(self.headerTitles, titleLbl)
		return hdr, tagLbl, titleLbl
	end

	function self.createSubGroupCard(parent: Instance, subTitle: string, order: number, routeId: string, iconKind: string?)
		local card = Instance.new("Frame")
		card.LayoutOrder = order
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BorderSizePixel = 0
		card.Parent = parent
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1
		stroke.Parent = card

		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 10)
		pad.PaddingBottom = UDim.new(0, 10)
		pad.PaddingLeft = UDim.new(0, 14)
		pad.PaddingRight = UDim.new(0, 14)
		pad.Parent = card

		local list = Instance.new("UIListLayout")
		list.Padding = UDim.new(0, 10)
		list.SortOrder = Enum.SortOrder.LayoutOrder
		list.Parent = card

		local topRow = Instance.new("Frame")
		topRow.LayoutOrder = 0
		topRow.Size = UDim2.new(1, 0, 0, 20)
		topRow.BackgroundTransparency = 1
		topRow.Parent = card

		local customIcon = (subGroupIcons and subGroupIcons.build(topRow, iconKind)) or nil

		local grip = Instance.new("TextLabel")
		grip.Size = UDim2.fromOffset(18, 20)
		grip.BackgroundTransparency = 1
		grip.Font = Enum.Font.GothamBold
		grip.TextSize = 11
		grip.Text = "⋮⋮"
		grip.Visible = (customIcon == nil)
		grip.Parent = topRow

		local lbl = Instance.new("TextLabel")
		lbl.Size = customIcon and UDim2.new(1, -52, 1, 0) or UDim2.new(1, -24, 1, 0)
		lbl.Position = customIcon and UDim2.fromOffset(28, 0) or UDim2.fromOffset(20, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 11.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = string.upper(subTitle)
		lbl.Parent = topRow

		local divider = Instance.new("Frame")
		divider.LayoutOrder = 1
		divider.Size = UDim2.new(1, 0, 0, 1)
		divider.BorderSizePixel = 0
		divider.Parent = card

		table.insert(self.cardBundles, { card = card, stroke = stroke, grip = grip, lbl = lbl, div = divider, icon = customIcon })
		table.insert(self.searchableEntries, {
			widget = card,
			keyword = string.lower(subTitle),
			routeId = routeId,
		})

		return card, stroke, grip, lbl, divider
	end

	function self.createRowToggle(parent: Instance, labelText: string, initial: boolean, order: number, routeId: string, onToggle: (boolean) -> ())
		local row = Instance.new("Frame")
		row.LayoutOrder = order
		row.Size = UDim2.new(1, 0, 0, 32)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -64, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 12.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = labelText
		lbl.Parent = row

		local switch = Instance.new("TextButton")
		switch.Size = UDim2.fromOffset(44, 24)
		switch.Position = UDim2.new(1, -44, 0.5, -12)
		switch.Text = ""
		switch.BorderSizePixel = 0
		switch.Parent = row
		Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

		local knob = Instance.new("Frame")
		knob.Size = UDim2.fromOffset(18, 18)
		knob.Position = initial and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
		knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		knob.BorderSizePixel = 0
		knob.Parent = switch
		Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

		local active = initial
		local function paintSwitch(accentCol: Color3?, mutedCol: Color3?)
			local onCol = (typeof(accentCol) == "Color3") and accentCol or FALLBACK_ACCENT
			local offCol = (typeof(mutedCol) == "Color3") and mutedCol or FALLBACK_MUTED
			switch.BackgroundColor3 = active and onCol or offCol
			TweenService:Create(knob, TweenInfo.new(0.14), {
				Position = active and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3),
			}):Play()
		end

		switch.MouseButton1Click:Connect(function()
			active = not active
			local pal = safePalette()
			paintSwitch(pal.Accent, pal.BgControl)
			onToggle(active)
		end)

		table.insert(self.toggleRegistry, {
			label = lbl,
			paint = paintSwitch,
			isActive = function()
				return active
			end,
		})
		table.insert(self.searchableEntries, {
			widget = row,
			keyword = string.lower(labelText),
			routeId = routeId,
		})
	end

	function self.createRowSlider(parent: Instance, labelText: string, minVal: number, maxVal: number, initial: number, suffix: string, order: number, routeId: string, onChange: (number) -> ())
		local row = Instance.new("Frame")
		row.LayoutOrder = order
		row.Size = UDim2.new(1, 0, 0, 32)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0.42, 0, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 12.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = labelText
		lbl.Parent = row

		local trackBtn = Instance.new("TextButton")
		trackBtn.Size = UDim2.new(0.40, 0, 0, 6)
		trackBtn.Position = UDim2.new(0.44, 0, 0.5, -3)
		trackBtn.Text = ""
		trackBtn.BorderSizePixel = 0
		trackBtn.Parent = row
		Instance.new("UICorner", trackBtn).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BorderSizePixel = 0
		fill.Parent = trackBtn
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local thumb = Instance.new("Frame")
		thumb.Size = UDim2.fromOffset(14, 14)
		thumb.AnchorPoint = Vector2.new(0.5, 0.5)
		thumb.Position = UDim2.new(0, 0, 0.5, 0)
		thumb.BackgroundColor3 = Color3.fromRGB(240, 244, 255)
		thumb.BorderSizePixel = 0
		thumb.Parent = trackBtn
		Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)

		local valBox = Instance.new("TextLabel")
		valBox.Size = UDim2.fromOffset(56, 26)
		valBox.Position = UDim2.new(1, -56, 0.5, -13)
		valBox.Font = Enum.Font.GothamMedium
		valBox.TextSize = 11.5
		valBox.BorderSizePixel = 0
		valBox.Parent = row
		Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 6)

		local valStroke = Instance.new("UIStroke")
		valStroke.Thickness = 1
		valStroke.Parent = valBox

		local current = initial
		local function setVal(v: number)
			current = math.clamp(math.floor(v + 0.5), minVal, maxVal)
			local pct = (maxVal > minVal) and ((current - minVal) / (maxVal - minVal)) or 0
			pct = math.clamp(pct, 0, 1)
			fill.Size = UDim2.fromScale(pct, 1)
			thumb.Position = UDim2.new(pct, 0, 0.5, 0)
			valBox.Text = tostring(current) .. suffix
			onChange(current)
		end
		setVal(initial)

		local sliding = false
		local function updateAtX(xPos: number)
			local rel = math.clamp((xPos - trackBtn.AbsolutePosition.X) / math.max(trackBtn.AbsoluteSize.X, 1), 0, 1)
			setVal(minVal + rel * (maxVal - minVal))
		end

		trackBtn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				sliding = true
				updateAtX(input.Position.X)
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				updateAtX(input.Position.X)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				sliding = false
			end
		end)

		table.insert(self.sliderRegistry, {
			label = lbl,
			track = trackBtn,
			fill = fill,
			valBox = valBox,
			valStroke = valStroke,
		})
		table.insert(self.searchableEntries, {
			widget = row,
			keyword = string.lower(labelText),
			routeId = routeId,
		})
	end

	function self.createRowKeybind(parent: Instance, labelText: string, initialKey: Enum.KeyCode, order: number, routeId: string, onBind: (Enum.KeyCode) -> ())
		local row = Instance.new("Frame")
		row.LayoutOrder = order
		row.Size = UDim2.new(1, 0, 0, 32)
		row.BackgroundTransparency = 1
		row.Parent = parent

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -90, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 12.5
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = labelText
		lbl.Parent = row

		local bindBtn = Instance.new("TextButton")
		bindBtn.Size = UDim2.fromOffset(64, 26)
		bindBtn.Position = UDim2.new(1, -64, 0.5, -13)
		bindBtn.Font = Enum.Font.GothamMedium
		bindBtn.TextSize = 11.5
		bindBtn.Text = (initialKey == Enum.KeyCode.LeftControl) and "LCtrl" or initialKey.Name
		bindBtn.BorderSizePixel = 0
		bindBtn.Parent = row
		Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 6)

		local bindStroke = Instance.new("UIStroke")
		bindStroke.Thickness = 1
		bindStroke.Parent = bindBtn

		local listening = false
		bindBtn.MouseButton1Click:Connect(function()
			listening = true
			bindBtn.Text = "..."
		end)

		UserInputService.InputBegan:Connect(function(input)
			if not listening then
				return
			end
			if input.UserInputType == Enum.UserInputType.Keyboard then
				listening = false
				local kc = input.KeyCode
				bindBtn.Text = (kc == Enum.KeyCode.LeftControl) and "LCtrl" or kc.Name
				onBind(kc)
			end
		end)

		table.insert(self.keybindRegistry, {
			label = lbl,
			btn = bindBtn,
			stroke = bindStroke,
		})
		table.insert(self.searchableEntries, {
			widget = row,
			keyword = string.lower(labelText),
			routeId = routeId,
		})
	end

	return self
end

return Components
end

__MODULES["src/ui/SidebarZigZag.luau"] = function()
--!strict
local RunService = game:GetService("RunService")

local SidebarZigZag = {}

function SidebarZigZag.new(navScroll: Instance?, getSubTabRows: () -> { any }, getNavButtons: () -> { [string]: any }, defaultMuted: Color3)
	local overlay = Instance.new("Frame")
	overlay.Name = "ZigZagOverlay"
	overlay.Size = (typeof(navScroll) == "Instance" and navScroll.Size) or UDim2.fromScale(1, 1)
	overlay.Position = (typeof(navScroll) == "Instance" and navScroll.Position) or UDim2.fromOffset(0, 0)
	overlay.BackgroundTransparency = 1
	overlay.BorderSizePixel = 0
	overlay.ClipsDescendants = false
	overlay.ZIndex = ((typeof(navScroll) == "Instance" and navScroll.ZIndex) or 2) + 3
	if typeof(navScroll) == "Instance" and navScroll.Parent then
		overlay.Parent = navScroll.Parent
	end

	local lastLineCol: Color3? = nil
	local drawToken = 0

	local function syncOverlayBounds()
		if typeof(navScroll) == "Instance" and overlay and overlay.Parent then
			overlay.Size = navScroll.Size
			overlay.Position = navScroll.Position
		end
	end

	local function clearOverlay()
		if overlay and overlay.Parent then
			for _, child in ipairs(overlay:GetChildren()) do
				child:Destroy()
			end
		end
	end

	local function connect(lineCol: Color3)
		lastLineCol = lineCol
		drawToken += 1
		local token = drawToken
		syncOverlayBounds()
		clearOverlay()

		task.spawn(function()
			RunService.Heartbeat:Wait()
			if token ~= drawToken or not overlay or not overlay.Parent then
				return
			end
			syncOverlayBounds()
			clearOverlay()

			local navButtons = getNavButtons()
			local subTabRows = getSubTabRows()
			local visibleItems = {}

			for _, entry in ipairs(subTabRows) do
				local row = entry.row
				local nav = navButtons[entry.routeId]
				if row and row.Visible and nav and nav.ringOuter and nav.ringOuter.Visible then
					table.insert(visibleItems, {
						row = row,
						node = nav.ringOuter,
						order = row.LayoutOrder,
					})
				end
			end

			table.sort(visibleItems, function(a, b)
				return a.order < b.order
			end)

			if #visibleItems < 2 then
				return
			end

			local ovAbs = overlay.AbsolutePosition
			local points = {}
			for _, item in ipairs(visibleItems) do
				local n = item.node
				local cx = (n.AbsolutePosition.X - ovAbs.X) + (n.AbsoluteSize.X * 0.5)
				local cy = (n.AbsolutePosition.Y - ovAbs.Y) + (n.AbsoluteSize.Y * 0.5)
				table.insert(points, { x = cx, y = cy })
			end

			local circleRadius = 7
			local edgeGap = 2

			for i = 1, #points - 1 do
				local ax, ay = points[i].x, points[i].y
				local bx, by = points[i + 1].x, points[i + 1].y

				local dx = bx - ax
				local dy = by - ay
				local dist = math.sqrt(dx * dx + dy * dy)
				local trim = circleRadius + edgeGap
				local segLen = dist - (trim * 2)

				if segLen > 2 then
					local deg = math.deg(math.atan2(dy, dx))
					local seg = Instance.new("Frame")
					seg.Name = "Seg_" .. tostring(i)
					seg.Size = UDim2.fromOffset(segLen, 1.5)
					seg.Position = UDim2.fromOffset((ax + bx) * 0.5, (ay + by) * 0.5)
					seg.AnchorPoint = Vector2.new(0.5, 0.5)
					seg.Rotation = deg
					seg.BackgroundColor3 = (typeof(lineCol) == "Color3") and lineCol or defaultMuted
					seg.BackgroundTransparency = 0.2
					seg.BorderSizePixel = 0
					seg.ZIndex = overlay.ZIndex + 1
					seg.Parent = overlay
				end
			end
		end)
	end

	if typeof(navScroll) == "Instance" then
		pcall(function()
			navScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				if lastLineCol then
					connect(lastLineCol)
				end
			end)
		end)
	end

	return {
		connect = connect,
		getLastLineCol = function()
			return lastLineCol
		end,
	}
end

return SidebarZigZag
end

__MODULES["src/ui/Sidebar.luau"] = function()
-- DivineHub/ui/Sidebar.luau
local Sidebar = {}

local DEFAULT_TEXT = Color3.fromRGB(238, 241, 255)
local DEFAULT_MUTED = Color3.fromRGB(165, 175, 205)
local DEFAULT_SIDEBAR_BG = Color3.fromRGB(16, 18, 28)

local function resolveHelper(name: string)
	local okEnv, env = pcall(function()
		local fn = rawget(_G, "getgenv")
		return (typeof(fn) == "function") and fn() or nil
	end)
	if okEnv and type(env) == "table" then
		local sharedHub = env.DivineHub or env.DivineHubShared
		if type(sharedHub) == "table" and type(sharedHub[name]) == "table" then
			return sharedHub[name]
		end
	end

	local okScript, cur = pcall(function()
		return script and script.Parent or nil
	end)
	if okScript and typeof(cur) == "Instance" then
		local mod = cur:FindFirstChild(name)
		if mod and mod:IsA("ModuleScript") then
			local okReq, loaded = pcall(require, mod)
			if okReq and type(loaded) == "table" then
				return loaded
			end
		end
		if name == "SidebarIcons" then
			local root = cur.Parent
			local assets = root and root:FindFirstChild("assets")
			local assetMod = assets and assets:FindFirstChild("SidebarIcons")
			if assetMod and assetMod:IsA("ModuleScript") then
				local okReq, loaded = pcall(require, assetMod)
				if okReq and type(loaded) == "table" then
					return loaded
				end
			end
		end
	end
	return nil
end

function Sidebar.new(navScroll, contentScroll, iconsMod, helpers: { SidebarIcons: any?, SidebarZigZag: any? }?)
	local sidebarIcons = (helpers and helpers.SidebarIcons) or resolveHelper("SidebarIcons")
	local sidebarZigZagMod = (helpers and helpers.SidebarZigZag) or resolveHelper("SidebarZigZag")
	local activeIcons = (sidebarIcons and type(sidebarIcons.resolveModule) == "function")
		and sidebarIcons.resolveModule(iconsMod)
		or iconsMod

	local self = {
		activeRoute = "Server",
		routePages = {},
		navButtons = {},
		subTabRows = {},
		expandedGroups = {},
		zigZagNodes = {},
		lastLineCol = nil,
	}

	if typeof(navScroll) == "Instance" then
		pcall(function()
			if navScroll:IsA("ScrollingFrame") then
				navScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
				navScroll.ScrollBarThickness = navScroll.ScrollBarThickness > 0 and navScroll.ScrollBarThickness or 3
			end
			if not navScroll:FindFirstChildOfClass("UIListLayout") then
				local list = Instance.new("UIListLayout")
				list.Padding = UDim.new(0, 4)
				list.SortOrder = Enum.SortOrder.LayoutOrder
				list.Parent = navScroll
			end
		end)
	end

	local zigZag = (sidebarZigZagMod and type(sidebarZigZagMod.new) == "function")
		and sidebarZigZagMod.new(
			navScroll,
			function() return self.subTabRows end,
			function() return self.navButtons end,
			DEFAULT_MUTED
		)
		or nil

	function self.connectZigZagLines(lineCol: Color3)
		self.lastLineCol = lineCol
		if zigZag then
			zigZag.connect(lineCol)
		end
	end

	function self.createRoutePage(routeId: string)
		local holder = Instance.new("Frame")
		holder.Name = routeId .. "Page"
		holder.Size = UDim2.new(1, 0, 0, 0)
		holder.AutomaticSize = Enum.AutomaticSize.Y
		holder.BackgroundTransparency = 1
		holder.Visible = false
		if typeof(contentScroll) == "Instance" then
			holder.Parent = contentScroll
		end

		local l = Instance.new("UIListLayout")
		l.Padding = UDim.new(0, 14)
		l.SortOrder = Enum.SortOrder.LayoutOrder
		l.Parent = holder

		self.routePages[routeId] = holder
		return holder
	end

	function self.createMainNavItem(routeId: string, titleText: string, iconKey: string, order: number, _hasChildren: any)
		local btn = Instance.new("TextButton")
		btn.LayoutOrder = order
		btn.Size = UDim2.new(1, -16, 0, 34)
		btn.Position = UDim2.fromOffset(8, 0)
		btn.Text = ""
		btn.BackgroundTransparency = 1
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.ZIndex = 3
		if typeof(navScroll) == "Instance" then
			btn.Parent = navScroll
		end
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

		local bar = Instance.new("Frame")
		bar.Size = UDim2.fromOffset(3, 16)
		bar.Position = UDim2.new(0, 6, 0.5, -8)
		bar.BorderSizePixel = 0
		bar.Visible = false
		bar.ZIndex = 4
		bar.Parent = btn
		Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

		local iconHolder = Instance.new("Frame")
		iconHolder.Name = "NavIconHolder"
		iconHolder.Size = UDim2.fromOffset(18, 18)
		iconHolder.Position = UDim2.new(0, 14, 0.5, -9)
		iconHolder.BackgroundTransparency = 1
		iconHolder.ZIndex = 4
		iconHolder.Parent = btn

		local iconImg: ImageLabel? = nil
		if sidebarIcons and type(sidebarIcons.mount) == "function" then
			iconImg = sidebarIcons.mount(iconHolder, activeIcons, iconKey, titleText, 4, DEFAULT_TEXT)
		else
			local created = Instance.new("ImageLabel")
			created.Size = UDim2.fromOffset(15, 15)
			created.Position = UDim2.fromScale(0.5, 0.5)
			created.AnchorPoint = Vector2.new(0.5, 0.5)
			created.BackgroundTransparency = 1
			created.ImageColor3 = DEFAULT_TEXT
			created.ZIndex = 4
			created.Parent = iconHolder
			iconImg = created
		end

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -56, 1, 0)
		lbl.Position = UDim2.fromOffset(38, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamMedium
		lbl.TextSize = 12.5
		lbl.TextColor3 = DEFAULT_TEXT
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = titleText
		lbl.ZIndex = 4
		lbl.Parent = btn

		local arrow = Instance.new("TextLabel")
		arrow.Size = UDim2.fromOffset(14, 14)
		arrow.Position = UDim2.new(1, -20, 0.5, -7)
		arrow.BackgroundTransparency = 1
		arrow.Font = Enum.Font.GothamBold
		arrow.TextSize = 10
		arrow.TextColor3 = DEFAULT_MUTED
		arrow.Text = ""
		arrow.Visible = false
		arrow.ZIndex = 4
		arrow.Parent = btn

		self.navButtons[routeId] = {
			button = btn,
			bar = bar,
			icon = iconImg,
			label = lbl,
			arrow = arrow,
			title = string.upper(titleText),
			setIconColor = function(col: Color3)
				if iconImg and iconImg.Parent and typeof(col) == "Color3" then
					iconImg.ImageColor3 = col
				end
			end,
		}

		return btn
	end

	function self.createSubNavItem(routeId: string, labelText: string, parentGroup: string, order: number, xOffset: number, _extraOffset: number?)
		local isExpanded = (self.expandedGroups[parentGroup] ~= false)

		local row = Instance.new("Frame")
		row.LayoutOrder = order
		row.Size = UDim2.new(1, 0, 0, 28)
		row.BackgroundTransparency = 1
		row.Visible = isExpanded
		row.ZIndex = 3
		if typeof(navScroll) == "Instance" then
			row.Parent = navScroll
		end

		local hitBtn = Instance.new("TextButton")
		hitBtn.Size = UDim2.fromScale(1, 1)
		hitBtn.BackgroundTransparency = 1
		hitBtn.Text = ""
		hitBtn.ZIndex = 6
		hitBtn.Parent = row

		local ringOuter = Instance.new("Frame")
		ringOuter.Size = UDim2.fromOffset(12, 12)
		ringOuter.Position = UDim2.new(0, xOffset, 0.5, -6)
		ringOuter.BackgroundColor3 = DEFAULT_SIDEBAR_BG
		ringOuter.BorderSizePixel = 0
		ringOuter.ZIndex = 4
		ringOuter.Parent = row
		Instance.new("UICorner", ringOuter).CornerRadius = UDim.new(1, 0)

		local ringStroke = Instance.new("UIStroke")
		ringStroke.Color = DEFAULT_MUTED
		ringStroke.Thickness = 1.4
		ringStroke.Parent = ringOuter

		local centerDot = Instance.new("Frame")
		centerDot.Size = UDim2.fromOffset(4, 4)
		centerDot.Position = UDim2.fromScale(0.5, 0.5)
		centerDot.AnchorPoint = Vector2.new(0.5, 0.5)
		centerDot.BackgroundColor3 = DEFAULT_MUTED
		centerDot.BorderSizePixel = 0
		centerDot.ZIndex = 5
		centerDot.Parent = ringOuter
		Instance.new("UICorner", centerDot).CornerRadius = UDim.new(1, 0)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -(xOffset + 22), 1, 0)
		lbl.Position = UDim2.fromOffset(xOffset + 20, 0)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 12
		lbl.TextColor3 = DEFAULT_MUTED
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = labelText
		lbl.ZIndex = 4
		lbl.Parent = row

		self.navButtons[routeId] = {
			button = hitBtn,
			ringOuter = ringOuter,
			ringStroke = ringStroke,
			centerDot = centerDot,
			label = lbl,
			isSub = true,
			parentGroup = parentGroup,
			title = string.upper(labelText),
		}
		table.insert(self.zigZagNodes, ringOuter)
		table.insert(self.subTabRows, { row = row, parentGroup = parentGroup, routeId = routeId })

		return hitBtn
	end

	function self.setGroupExpanded(parentGroup: string, isExpanded: boolean)
		local expandedBool = (isExpanded == true)
		self.expandedGroups[parentGroup] = expandedBool

		for _, entry in ipairs(self.subTabRows) do
			if entry.parentGroup == parentGroup and entry.row then
				entry.row.Visible = expandedBool
			end
		end

		local parentNav = self.navButtons[parentGroup]
		if parentNav and parentNav.arrow then
			parentNav.arrow.Text = ""
			parentNav.arrow.Visible = false
		end

		if self.lastLineCol then
			self.connectZigZagLines(self.lastLineCol)
		end
	end

	function self.collapseOtherGroups(keepGroup: string?)
		local seenGroups = {}
		for _, entry in ipairs(self.subTabRows) do
			local g = entry.parentGroup
			if g and g ~= keepGroup and not seenGroups[g] then
				seenGroups[g] = true
				self.setGroupExpanded(g, false)
			end
		end
	end

	function self.toggleGroup(parentGroup: string)
		local cur = (self.expandedGroups[parentGroup] ~= false)
		self.setGroupExpanded(parentGroup, not cur)
		return not cur
	end

	return self
end

return Sidebar
end

__MODULES["src/ui/HubShell.luau"] = function()
-- DivineHub/ui/HubShell.luau
local HubShell = {}

local SYSTEM_ORDER_KEYS = { "Server", "Webhook", "Optimize", "UI", "Config" }

local function safeWindowNew(windowMod, pg, st)
	if type(windowMod) == "table" and type(windowMod.new) == "function" then
		local ok, res = pcall(windowMod.new, pg, st)
		if ok and type(res) == "table" then
			return res
		end
		warn("[DivineHub] WindowMod.new failed:", tostring(res))
	end
	return { mainFrame = nil, navScroll = nil, contentScroll = nil }
end

local function safeSidebarNew(sidebarMod, navScroll, contentScroll)
	if type(sidebarMod) == "table" and type(sidebarMod.new) == "function" then
		local ok, res = pcall(sidebarMod.new, navScroll, contentScroll)
		if ok and type(res) == "table" then
			return res
		end
		warn("[DivineHub] SidebarMod.new failed:", tostring(res))
	end

	local fallbackPages = {}
	return {
		navButtons = {},
		routePages = fallbackPages,
		activeRoute = "Server",
		createRoutePage = function(routeId: string)
			local f = Instance.new("Frame")
			f.Name = tostring(routeId) .. "Page"
			f.BackgroundTransparency = 1
			f.Size = UDim2.new(1, 0, 0, 0)
			f.AutomaticSize = Enum.AutomaticSize.Y
			if typeof(contentScroll) == "Instance" then f.Parent = contentScroll end
			fallbackPages[routeId] = f
			return f
		end,
		createMainNavItem = function(_routeId: string, titleText: string, _iconKey: string, order: number)
			local b = Instance.new("TextButton")
			b.LayoutOrder = order
			b.Size = UDim2.new(1, -16, 0, 34)
			b.Text = tostring(titleText or "")
			b.TextColor3 = Color3.fromRGB(238, 241, 255)
			b.BackgroundColor3 = Color3.fromRGB(38, 42, 62)
			b.BorderSizePixel = 0
			if typeof(navScroll) == "Instance" then b.Parent = navScroll end
			return b
		end,
		createSubNavItem = function(_routeId: string, labelText: string, _parentGroup: string, order: number)
			local b = Instance.new("TextButton")
			b.LayoutOrder = order
			b.Size = UDim2.new(1, -16, 0, 28)
			b.Text = "  • " .. tostring(labelText or "")
			b.TextColor3 = Color3.fromRGB(180, 190, 220)
			b.BackgroundColor3 = Color3.fromRGB(28, 31, 46)
			b.BorderSizePixel = 0
			if typeof(navScroll) == "Instance" then b.Parent = navScroll end
			return b
		end,
		connectZigZagLines = function() end,
		setGroupExpanded = function() end,
		collapseOtherGroups = function() end,
		toggleGroup = function() return true end,
	}
end

function HubShell.new(opts)
	local state = opts.state or {}
	local themeMod = opts.themeMod
	local componentsMod = opts.componentsMod
	local ctx = opts.ctx or {}

	local applyDimGame = function() end
	if type(themeMod) == "table" and type(themeMod.createDimOverlay) == "function" then
		local okDim, _, _, dimFn = pcall(themeMod.createDimOverlay, opts.playerGui, state)
		if okDim and type(dimFn) == "function" then
			applyDimGame = dimFn
		end
	end

	local components = (type(componentsMod) == "table" and type(componentsMod.new) == "function")
		and componentsMod.new(function()
			if type(themeMod) == "table" and type(themeMod.getTonedPalette) == "function" then
				local okP, pal = pcall(themeMod.getTonedPalette, state, themeMod)
				if okP and type(pal) == "table" then return pal end
			end
			return {}
		end)
		or {}

	local window = safeWindowNew(opts.windowMod, opts.playerGui, state)
	local sidebar = safeSidebarNew(opts.sidebarMod, window and window.navScroll, window and window.contentScroll)

	local pages = {
		home = sidebar.createRoutePage("Home"),
		steal = sidebar.createRoutePage("Steal"),
		farm = sidebar.createRoutePage("Farm"),
		events = sidebar.createRoutePage("Events"),
		player = sidebar.createRoutePage("Player"),
		sys = sidebar.createRoutePage("System"),
		ui = sidebar.createRoutePage("UI"),
	}

	local navButtons = {
		home = sidebar.createMainNavItem("Home", "Nhà", "home", 1, false),
		steal = sidebar.createMainNavItem("Steal", "Trộm", "egg", 2, false),
		farm = sidebar.createMainNavItem("Farm", "Farm", "farm", 3, false),
		events = sidebar.createMainNavItem("Events", "Sự kiện", "event", 4, false),
		player = sidebar.createMainNavItem("Player", "Người chơi", "player", 5, false),
		sys = sidebar.createMainNavItem("System", "Hệ thống", "settings", 6, true),
		server = sidebar.createSubNavItem("Server", "Server", "System", 7, 16, 48),
		webhook = sidebar.createSubNavItem("Webhook", "Webhook", "System", 8, 28, 48),
		optimize = sidebar.createSubNavItem("Optimize", "Tối ưu", "System", 9, 16, 48),
		ui = sidebar.createSubNavItem("UI", "Giao diện", "System", 10, 28, 48),
		config = sidebar.createSubNavItem("Config", "Cấu hình", "System", 11, 16, 48),
	}

	if type(sidebar.setGroupExpanded) == "function" then
		pcall(sidebar.setGroupExpanded, "System", true)
	end

	local isProgrammaticScroll = false

	local function applyAllStyles()
		if type(themeMod) == "table" and type(themeMod.applyHubStyles) == "function" then
			themeMod.applyHubStyles({
				state = state,
				themeMod = themeMod,
				window = window,
				sidebar = sidebar,
				components = components,
				refs = ctx.refs,
			})
		end
	end

	local function scrollToSystemSection(targetKey: string)
		local systemRefs = ctx.refs and ctx.refs.system
		isProgrammaticScroll = true
		task.defer(function()
			local scroll = window and window.contentScroll
			if not scroll then
				isProgrammaticScroll = false
				return
			end
			if targetKey == "Server" or targetKey == "System" then
				scroll.CanvasPosition = Vector2.new(0, 0)
			else
				local sec = systemRefs and systemRefs.sections and systemRefs.sections[targetKey]
				if sec and sec.AbsolutePosition and scroll.AbsolutePosition then
					local deltaY = sec.AbsolutePosition.Y - scroll.AbsolutePosition.Y
					scroll.CanvasPosition = Vector2.new(0, math.max(0, scroll.CanvasPosition.Y + deltaY - 8))
				end
			end
			task.wait(0.05)
			isProgrammaticScroll = false
		end)
	end

	local function selectRoute(routeId: string)
		if routeId == "Train" then routeId = "Farm" end
		if routeId == "System" then routeId = "Server" end

		local isSystemGroup = (routeId == "Server" or routeId == "Webhook" or routeId == "Optimize" or routeId == "UI" or routeId == "Config")
		local pageKey = isSystemGroup and "System" or routeId

		sidebar.activeRoute = routeId
		for k, page in pairs(sidebar.routePages or {}) do
			if typeof(page) == "Instance" and page:IsA("GuiObject") then
				page.Visible = (k == pageKey)
			end
		end

		if isSystemGroup then
			if type(sidebar.setGroupExpanded) == "function" then pcall(sidebar.setGroupExpanded, "System", true) end
		elseif type(sidebar.collapseOtherGroups) == "function" then
			pcall(sidebar.collapseOtherGroups, nil)
		end

		local navInfo = sidebar.navButtons and sidebar.navButtons[routeId]
		if navInfo and window and window.pageTitleLabel then
			window.pageTitleLabel.Text = isSystemGroup and "HỆ THỐNG" or (navInfo.title or routeId)
		end

		applyAllStyles()

		if isSystemGroup then
			scrollToSystemSection(routeId)
		end
	end

	local function bindNavigation()
		local map = {
			{ navButtons.home, "Home" },
			{ navButtons.steal, "Steal" },
			{ navButtons.farm, "Farm" },
			{ navButtons.events, "Events" },
			{ navButtons.player, "Player" },
			{ navButtons.sys, "System" },
			{ navButtons.server, "Server" },
			{ navButtons.webhook, "Webhook" },
			{ navButtons.optimize, "Optimize" },
			{ navButtons.ui, "UI" },
			{ navButtons.config, "Config" },
		}
		for _, pair in ipairs(map) do
			local btn, routeId = pair[1], pair[2]
			if typeof(btn) == "Instance" and btn:IsA("GuiButton") then
				btn.MouseButton1Click:Connect(function()
					selectRoute(routeId)
				end)
			end
		end

		if window and typeof(window.contentScroll) == "Instance" then
			window.contentScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				local systemRefs = ctx.refs and ctx.refs.system
				if isProgrammaticScroll or not pages.sys.Visible or not systemRefs or not systemRefs.sections then
					return
				end
				local scroll = window.contentScroll
				local scrollTop = scroll.AbsolutePosition.Y + 24
				local matchedKey = "Server"
				for _, key in ipairs(SYSTEM_ORDER_KEYS) do
					local sec = systemRefs.sections[key]
					if sec and sec.Visible and sec.AbsolutePosition.Y <= scrollTop then
						matchedKey = key
					end
				end
				if sidebar.activeRoute ~= matchedKey then
					sidebar.activeRoute = matchedKey
					if type(themeMod) == "table" and type(themeMod.applyNavSelectionStyles) == "function" then
						themeMod.applyNavSelectionStyles(sidebar, themeMod.getTonedPalette(state, themeMod))
					end
				end
			end)
		end
	end

	local function buildFallbackPage(page: Instance, idxTag: string, titleText: string, cardTitle: string, routeId: string)
		if type(components) == "table" then
			if type(components.createSectionHeader) == "function" then
				pcall(components.createSectionHeader, page, idxTag, titleText, 1)
			end
			if type(components.createSubGroupCard) == "function" then
				pcall(components.createSubGroupCard, page, cardTitle, 2, routeId)
			end
		end
	end

	return {
		window = window,
		sidebar = sidebar,
		components = components,
		pages = pages,
		applyDimGame = applyDimGame,
		applyAllStyles = applyAllStyles,
		selectRoute = selectRoute,
		bindNavigation = bindNavigation,
		buildFallbackPage = buildFallbackPage,
	}
end

return HubShell
end

__MODULES["src/ui/Window.luau"] = function()
-- DivineHub/ui/Window.luau
local UserInputService = game:GetService("UserInputService")

local Window = {}

function Window.new(playerGui, state)
	state = type(state) == "table" and state or {}

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "DivineStyleHubUI"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = playerGui

	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainWindow"
	mainFrame.Size = UDim2.fromOffset(780, 480)
	mainFrame.Position = UDim2.fromScale(0.5, 0.5)
	mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mainFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 39)
	mainFrame.BorderSizePixel = 0
	mainFrame.Parent = screenGui
	Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

	local mainStroke = Instance.new("UIStroke")
	mainStroke.Thickness = 1.2
	mainStroke.Color = Color3.fromRGB(56, 58, 88)
	mainStroke.Parent = mainFrame

	local uiScale = Instance.new("UIScale")
	uiScale.Scale = tonumber(state.uiScale) or 1
	uiScale.Parent = mainFrame

	local SIDEBAR_WIDTH = 200

	-- Left Sidebar
	local sidebar = Instance.new("Frame")
	sidebar.Size = UDim2.new(0, SIDEBAR_WIDTH, 1, 0)
	sidebar.BackgroundColor3 = Color3.fromRGB(19, 21, 38)
	sidebar.BorderSizePixel = 0
	sidebar.ClipsDescendants = true
	sidebar.Parent = mainFrame
	Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 14)

	local starCoords = {
		{ 0.14, 0.16, 1.5, 0.45 },
		{ 0.84, 0.11, 1.5, 0.50 },
		{ 0.12, 0.25, 2.0, 0.35 },
		{ 0.78, 0.34, 1.5, 0.40 },
		{ 0.88, 0.48, 1.5, 0.45 },
		{ 0.16, 0.62, 1.5, 0.40 },
		{ 0.82, 0.76, 2.0, 0.38 },
		{ 0.18, 0.84, 1.5, 0.45 },
		{ 0.66, 0.89, 1.5, 0.40 },
	}
	for _, st in ipairs(starCoords) do
		local dot = Instance.new("Frame")
		dot.Size = UDim2.fromOffset(st[3], st[3])
		dot.Position = UDim2.fromScale(st[1], st[2])
		dot.BackgroundColor3 = Color3.fromRGB(220, 226, 255)
		dot.BackgroundTransparency = st[4]
		dot.BorderSizePixel = 0
		dot.ZIndex = 1
		dot.Parent = sidebar
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
	end

	local sideRightBorder = Instance.new("Frame")
	sideRightBorder.Size = UDim2.new(0, 1, 1, 0)
	sideRightBorder.Position = UDim2.new(1, -1, 0, 0)
	sideRightBorder.BackgroundColor3 = Color3.fromRGB(56, 58, 88)
	sideRightBorder.BorderSizePixel = 0
	sideRightBorder.ZIndex = 3
	sideRightBorder.Parent = sidebar

	-- Brand Header
	local brandBox = Instance.new("Frame")
	brandBox.Size = UDim2.new(1, 0, 0, 62)
	brandBox.BackgroundTransparency = 1
	brandBox.ZIndex = 3
	brandBox.Parent = sidebar

	local logoBadge = Instance.new("Frame")
	logoBadge.Size = UDim2.fromOffset(34, 34)
	logoBadge.Position = UDim2.fromOffset(14, 13)
	logoBadge.BackgroundColor3 = Color3.fromRGB(76, 82, 198)
	logoBadge.BackgroundTransparency = 0.72
	logoBadge.BorderSizePixel = 0
	logoBadge.ZIndex = 3
	logoBadge.Parent = brandBox
	Instance.new("UICorner", logoBadge).CornerRadius = UDim.new(1, 0)

	local logoMoon = Instance.new("Frame")
	logoMoon.Size = UDim2.fromOffset(25, 25)
	logoMoon.Position = UDim2.fromScale(0.5, 0.5)
	logoMoon.AnchorPoint = Vector2.new(0.5, 0.5)
	logoMoon.BackgroundColor3 = Color3.fromRGB(244, 246, 255)
	logoMoon.BorderSizePixel = 0
	logoMoon.ZIndex = 4
	logoMoon.Parent = logoBadge
	Instance.new("UICorner", logoMoon).CornerRadius = UDim.new(1, 0)

	local moonGrad = Instance.new("UIGradient")
	moonGrad.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 198, 255))
	moonGrad.Rotation = 135
	moonGrad.Parent = logoMoon

	local logoCutout = Instance.new("Frame")
	logoCutout.Size = UDim2.fromOffset(15, 15)
	logoCutout.Position = UDim2.fromOffset(11, -1)
	logoCutout.BackgroundColor3 = Color3.fromRGB(12, 13, 24)
	logoCutout.BorderSizePixel = 0
	logoCutout.ZIndex = 5
	logoCutout.Parent = logoMoon
	Instance.new("UICorner", logoCutout).CornerRadius = UDim.new(1, 0)

	local cutoutStroke = Instance.new("UIStroke")
	cutoutStroke.Thickness = 1.2
	cutoutStroke.Color = Color3.fromRGB(26, 28, 48)
	cutoutStroke.Parent = logoCutout

	local logoGlyph = Instance.new("TextLabel")
	logoGlyph.Size = UDim2.fromScale(1, 1)
	logoGlyph.Position = UDim2.fromOffset(0, -1)
	logoGlyph.BackgroundTransparency = 1
	logoGlyph.Font = Enum.Font.GothamBold
	logoGlyph.TextSize = 10
	logoGlyph.Text = "×"
	logoGlyph.TextColor3 = Color3.fromRGB(242, 244, 255)
	logoGlyph.ZIndex = 6
	logoGlyph.Parent = logoCutout

	local brandTitle = Instance.new("TextLabel")
	brandTitle.Size = UDim2.new(1, -58, 0, 22)
	brandTitle.Position = UDim2.fromOffset(54, 10)
	brandTitle.BackgroundTransparency = 1
	brandTitle.Font = Enum.Font.GothamBold
	brandTitle.TextSize = 19
	brandTitle.TextXAlignment = Enum.TextXAlignment.Left
	brandTitle.TextColor3 = Color3.fromRGB(242, 244, 255)
	brandTitle.Text = "DIVINE"
	brandTitle.ZIndex = 4
	brandTitle.Parent = brandBox

	local brandSub = Instance.new("TextLabel")
	brandSub.Size = UDim2.new(1, -58, 0, 15)
	brandSub.Position = UDim2.fromOffset(54, 33)
	brandSub.BackgroundTransparency = 1
	brandSub.Font = Enum.Font.Gotham
	brandSub.TextSize = 10.5
	brandSub.TextXAlignment = Enum.TextXAlignment.Left
	brandSub.TextColor3 = Color3.fromRGB(152, 156, 188)
	brandSub.Text = "Steal An Egg  v5.30"
	brandSub.ZIndex = 4
	brandSub.Parent = brandBox

	-- Nav List
	local navScroll = Instance.new("ScrollingFrame")
	navScroll.Size = UDim2.new(1, 0, 1, -114)
	navScroll.Position = UDim2.fromOffset(0, 64)
	navScroll.CanvasSize = UDim2.fromScale(0, 0)
	navScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	navScroll.ScrollBarThickness = 2
	navScroll.BackgroundTransparency = 1
	navScroll.BorderSizePixel = 0
	navScroll.ZIndex = 3
	navScroll.Parent = sidebar

	local navLayout = Instance.new("UIListLayout")
	navLayout.Padding = UDim.new(0, 3)
	navLayout.SortOrder = Enum.SortOrder.LayoutOrder
	navLayout.Parent = navScroll

	local navPad = Instance.new("UIPadding")
	navPad.PaddingLeft = UDim.new(0, 10)
	navPad.PaddingRight = UDim.new(0, 10)
	navPad.Parent = navScroll

	-- Bottom Search Box
	local searchWrap = Instance.new("Frame")
	searchWrap.Size = UDim2.new(1, -24, 0, 33)
	searchWrap.Position = UDim2.new(0, 12, 1, -45)
	searchWrap.BackgroundColor3 = Color3.fromRGB(27, 29, 50)
	searchWrap.BorderSizePixel = 0
	searchWrap.ZIndex = 3
	searchWrap.Parent = sidebar
	Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 9)

	local searchStroke = Instance.new("UIStroke")
	searchStroke.Thickness = 1
	searchStroke.Color = Color3.fromRGB(56, 58, 88)
	searchStroke.Transparency = 0.25
	searchStroke.Parent = searchWrap

	local searchIcon = Instance.new("Frame")
	searchIcon.Size = UDim2.fromOffset(18, 18)
	searchIcon.Position = UDim2.new(0, 9, 0.5, -9)
	searchIcon.BackgroundTransparency = 1
	searchIcon.ZIndex = 4
	searchIcon.Parent = searchWrap

	local searchLens = Instance.new("Frame")
	searchLens.Size = UDim2.fromOffset(9, 9)
	searchLens.Position = UDim2.fromOffset(3, 3)
	searchLens.BackgroundTransparency = 1
	searchLens.ZIndex = 4
	searchLens.Parent = searchIcon
	Instance.new("UICorner", searchLens).CornerRadius = UDim.new(1, 0)

	local searchLensStroke = Instance.new("UIStroke")
	searchLensStroke.Thickness = 1.4
	searchLensStroke.Color = Color3.fromRGB(152, 156, 188)
	searchLensStroke.Parent = searchLens

	local searchHandle = Instance.new("Frame")
	searchHandle.Size = UDim2.fromOffset(5, 1.5)
	searchHandle.Position = UDim2.fromOffset(12.5, 12.5)
	searchHandle.AnchorPoint = Vector2.new(0.5, 0.5)
	searchHandle.Rotation = 45
	searchHandle.BackgroundColor3 = Color3.fromRGB(152, 156, 188)
	searchHandle.BorderSizePixel = 0
	searchHandle.ZIndex = 4
	searchHandle.Parent = searchIcon
	Instance.new("UICorner", searchHandle).CornerRadius = UDim.new(1, 0)

	local sparkleH = Instance.new("Frame")
	sparkleH.Size = UDim2.fromOffset(5, 1)
	sparkleH.Position = UDim2.fromOffset(0, -1)
	sparkleH.BackgroundColor3 = Color3.fromRGB(152, 156, 188)
	sparkleH.BorderSizePixel = 0
	sparkleH.BackgroundTransparency = 0.35
	sparkleH.ZIndex = 4
	sparkleH.Parent = searchWrap

	local sparkleV = Instance.new("Frame")
	sparkleV.Size = UDim2.fromOffset(1, 5)
	sparkleV.Position = UDim2.fromOffset(2, -3)
	sparkleV.BackgroundColor3 = Color3.fromRGB(152, 156, 188)
	sparkleV.BorderSizePixel = 0
	sparkleV.BackgroundTransparency = 0.35
	sparkleV.ZIndex = 4
	sparkleV.Parent = searchWrap

	local searchBox = Instance.new("TextBox")
	searchBox.Size = UDim2.new(1, -36, 1, 0)
	searchBox.Position = UDim2.fromOffset(32, 0)
	searchBox.BackgroundTransparency = 1
	searchBox.Font = Enum.Font.Gotham
	searchBox.TextSize = 11.5
	searchBox.TextXAlignment = Enum.TextXAlignment.Left
	searchBox.TextColor3 = Color3.fromRGB(242, 244, 255)
	searchBox.PlaceholderColor3 = Color3.fromRGB(152, 156, 188)
	searchBox.PlaceholderText = "Search features"
	searchBox.Text = ""
	searchBox.ClearTextOnFocus = false
	searchBox.ZIndex = 4
	searchBox.Parent = searchWrap

	-- Right Panel
	local rightPanel = Instance.new("Frame")
	rightPanel.Size = UDim2.new(1, -SIDEBAR_WIDTH, 1, 0)
	rightPanel.Position = UDim2.fromOffset(SIDEBAR_WIDTH, 0)
	rightPanel.BackgroundTransparency = 1
	rightPanel.Parent = mainFrame

	local topBar = Instance.new("Frame")
	topBar.Size = UDim2.new(1, 0, 0, 48)
	topBar.BackgroundTransparency = 1
	topBar.Parent = rightPanel

	local topDivider = Instance.new("Frame")
	topDivider.Size = UDim2.new(1, 0, 0, 1)
	topDivider.Position = UDim2.new(0, 0, 1, -1)
	topDivider.BackgroundColor3 = Color3.fromRGB(56, 58, 88)
	topDivider.BorderSizePixel = 0
	topDivider.Parent = topBar

	local pageTitleLabel = Instance.new("TextLabel")
	pageTitleLabel.Size = UDim2.new(1, -240, 1, 0)
	pageTitleLabel.Position = UDim2.fromOffset(22, 0)
	pageTitleLabel.BackgroundTransparency = 1
	pageTitleLabel.Font = Enum.Font.GothamBold
	pageTitleLabel.TextSize = 14
	pageTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	pageTitleLabel.TextColor3 = Color3.fromRGB(242, 244, 255)
	pageTitleLabel.Text = "TRAIN"
	pageTitleLabel.Parent = topBar

	local collapseBtn = Instance.new("TextButton")
	collapseBtn.Size = UDim2.fromOffset(26, 24)
	collapseBtn.Position = UDim2.new(1, -38, 0.5, -12)
	collapseBtn.BackgroundColor3 = Color3.fromRGB(36, 38, 63)
	collapseBtn.TextColor3 = Color3.fromRGB(242, 244, 255)
	collapseBtn.Font = Enum.Font.GothamBold
	collapseBtn.TextSize = 14
	collapseBtn.Text = "-"
	collapseBtn.BorderSizePixel = 0
	collapseBtn.Parent = topBar
	Instance.new("UICorner", collapseBtn).CornerRadius = UDim.new(0, 6)

	local statusPill = Instance.new("TextLabel")
	statusPill.Size = UDim2.fromOffset(132, 24)
	statusPill.Position = UDim2.new(1, -178, 0.5, -12)
	statusPill.AnchorPoint = Vector2.new(1, 0)
	statusPill.BackgroundColor3 = Color3.fromRGB(27, 29, 50)
	statusPill.TextColor3 = Color3.fromRGB(152, 156, 188)
	statusPill.Font = Enum.Font.GothamMedium
	statusPill.TextSize = 11
	statusPill.Text = "IDLE"
	statusPill.BorderSizePixel = 0
	statusPill.Parent = topBar
	Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1, 0)

	local pillPad = Instance.new("UIPadding")
	pillPad.PaddingLeft = UDim.new(0, 10)
	pillPad.PaddingRight = UDim.new(0, 10)
	pillPad.Parent = statusPill

	-- Dragging TopBar
	do
		local dragging = false
		local dragStart, startPos
		topBar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = mainFrame.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				mainFrame.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)
	end

	local contentScroll = Instance.new("ScrollingFrame")
	contentScroll.Size = UDim2.new(1, 0, 1, -48)
	contentScroll.Position = UDim2.fromOffset(0, 48)
	contentScroll.CanvasSize = UDim2.fromScale(0, 0)
	contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	contentScroll.ScrollBarThickness = 4
	contentScroll.BackgroundTransparency = 1
	contentScroll.BorderSizePixel = 0
	contentScroll.Parent = rightPanel

	local contentLayout = Instance.new("UIListLayout")
	contentLayout.Padding = UDim.new(0, 12)
	contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
	contentLayout.Parent = contentScroll

	local contentPad = Instance.new("UIPadding")
	contentPad.PaddingTop = UDim.new(0, 14)
	contentPad.PaddingBottom = UDim.new(0, 18)
	contentPad.PaddingLeft = UDim.new(0, 22)
	contentPad.PaddingRight = UDim.new(0, 22)
	contentPad.Parent = contentScroll

	collapseBtn.MouseButton1Click:Connect(function()
		state.minimized = not state.minimized
		sidebar.Visible = not state.minimized
		contentScroll.Visible = not state.minimized
		rightPanel.Size = state.minimized and UDim2.fromScale(1, 1) or UDim2.new(1, -SIDEBAR_WIDTH, 1, 0)
		rightPanel.Position = state.minimized and UDim2.fromOffset(0, 0) or UDim2.fromOffset(SIDEBAR_WIDTH, 0)
		mainFrame.Size = state.minimized and UDim2.fromOffset(420, 48) or UDim2.fromOffset(780, 480)
		collapseBtn.Text = state.minimized and "+" or "-"
	end)

	return {
		screenGui = screenGui,
		mainFrame = mainFrame,
		mainStroke = mainStroke,
		uiScale = uiScale,
		sidebar = sidebar,
		sideRightBorder = sideRightBorder,
		logoBadge = logoBadge,
		logoCutout = logoCutout,
		cutoutStroke = cutoutStroke,
		logoGlyph = logoGlyph,
		brandTitle = brandTitle,
		brandSub = brandSub,
		navScroll = navScroll,
		searchWrap = searchWrap,
		searchStroke = searchStroke,
		searchIcon = searchIcon,
		searchIconParts = {
			strokes = { searchLensStroke },
			fills = { searchHandle, sparkleH, sparkleV },
		},
		searchBox = searchBox,
		topBar = topBar,
		topDivider = topDivider,
		pageTitleLabel = pageTitleLabel,
		statusPill = statusPill,
		collapseBtn = collapseBtn,
		contentScroll = contentScroll,
	}
end

return Window
end

__MODULES["src/tabs/SystemTab.luau"] = function()
-- DivineHub/tabs/SystemTab.luau
local SystemTab = {}

function SystemTab.build(parentPage, ctx)
	local Assembler = ctx.loadModule("tabs/system/SystemAssembler.luau")
	return Assembler.assemble(parentPage, ctx)
end

return SystemTab
end

__MODULES["src/tabs/UITab.luau"] = function()
-- DivineHub/tabs/UITab.luau
local UITab = {}

function UITab.build(parentPage, ctx)
	local comp = ctx.components
	local state = ctx.state
	local theme = ctx.theme
	local window = ctx.window
	local applyDimGame = ctx.applyDimGame
	local applyAllStyles = ctx.applyAllStyles

	if type(state.hueTone) ~= "number" then
		state.hueTone = 0
	end
	if type(state.dimGamePercent) ~= "number" then
		state.dimGamePercent = 0
	end

	comp.createSectionHeader(parentPage, "04", "GIAO DIỆN", 1)
	local uiCard = comp.createSubGroupCard(parentPage, "GIAO DIỆN", 2, "UI", "sliders")

	comp.createRowSlider(uiCard, "Tỉ lệ UI", 75, 125, math.floor((tonumber(state.uiScale) or 1) * 100), "%", 2, "UI", function(pct)
		state.uiScale = pct / 100
		if window and window.uiScale then
			window.uiScale.Scale = state.uiScale
		end
	end)

	comp.createRowKeybind(uiCard, "Hiện / ẩn UI", state.toggleKey, 3, "UI", function(kc)
		state.toggleKey = kc
	end)

	comp.createRowSlider(uiCard, "Độ mờ", 50, 100, tonumber(state.opacityPercent) or 96, "%", 4, "UI", function(pct)
		state.opacityPercent = pct
		if type(applyAllStyles) == "function" then
			applyAllStyles()
		end
	end)

	comp.createRowSlider(uiCard, "Tông màu", -100, 100, state.hueTone, "", 5, "UI", function(val)
		state.hueTone = val
		if type(applyAllStyles) == "function" then
			applyAllStyles()
		end
	end)

	comp.createRowSlider(uiCard, "Làm tối game", 0, 100, state.dimGamePercent, "%", 6, "UI", function(pct)
		state.dimGamePercent = pct
		if type(applyDimGame) == "function" then
			applyDimGame()
		end
	end)

	local colorCard = comp.createSubGroupCard(parentPage, "GIAO DIỆN MÀU", 3, "UI", "palette")

	local colorGridFrame = Instance.new("Frame")
	colorGridFrame.LayoutOrder = 4
	colorGridFrame.Size = UDim2.new(1, 0, 0, 196)
	colorGridFrame.BackgroundTransparency = 1
	colorGridFrame.Parent = colorCard or parentPage

	local gridLayout = Instance.new("UIGridLayout")
	gridLayout.CellSize = UDim2.new(0.25, -9, 0, 90)
	gridLayout.CellPadding = UDim2.fromOffset(10, 10)
	gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	gridLayout.Parent = colorGridFrame

	local swatchCards = {}
	local palettes = (type(theme) == "table" and type(theme.PALETTES) == "table") and theme.PALETTES or {}
	for idx, pal in ipairs(palettes) do
		local cardBtn = Instance.new("TextButton")
		cardBtn.LayoutOrder = idx
		cardBtn.Text = ""
		cardBtn.BorderSizePixel = 0
		cardBtn.AutoButtonColor = false
		cardBtn.Parent = colorGridFrame
		Instance.new("UICorner", cardBtn).CornerRadius = UDim.new(0, 10)

		local cStroke = Instance.new("UIStroke")
		cStroke.Thickness = 1
		cStroke.Parent = cardBtn

		local orbOuter = Instance.new("Frame")
		orbOuter.Size = UDim2.fromOffset(38, 38)
		orbOuter.Position = UDim2.new(0.5, -19, 0, 12)
		orbOuter.BorderSizePixel = 0
		orbOuter.Parent = cardBtn
		Instance.new("UICorner", orbOuter).CornerRadius = UDim.new(1, 0)

		local orbGrad = Instance.new("UIGradient")
		orbGrad.Color = ColorSequence.new(pal.OrbA, pal.OrbB)
		orbGrad.Rotation = 135
		orbGrad.Parent = orbOuter

		local orbHighlight = Instance.new("Frame")
		orbHighlight.Size = UDim2.fromOffset(7, 7)
		orbHighlight.Position = UDim2.fromOffset(15, 7)
		orbHighlight.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		orbHighlight.BackgroundTransparency = 0.25
		orbHighlight.BorderSizePixel = 0
		orbHighlight.Parent = orbOuter
		Instance.new("UICorner", orbHighlight).CornerRadius = UDim.new(1, 0)

		local nameLbl = Instance.new("TextLabel")
		nameLbl.Size = UDim2.new(1, -8, 0, 20)
		nameLbl.Position = UDim2.new(0, 4, 1, -26)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Font = Enum.Font.GothamMedium
		nameLbl.TextSize = 11.5
		nameLbl.Text = pal.Label
		nameLbl.Parent = cardBtn

		cardBtn.MouseButton1Click:Connect(function()
			state.paletteIndex = idx
			if type(applyAllStyles) == "function" then
				applyAllStyles()
			end
		end)

		table.insert(swatchCards, {
			index = idx,
			btn = cardBtn,
			stroke = cStroke,
			label = nameLbl,
		})
	end

	return {
		swatchCards = swatchCards,
	}
end

return UITab
end

__MODULES["src/init.lua"] = function()
-- src/init.lua
-- Entry point for DivineHub (Studio + bundled executor safe)

local Players = game:GetService("Players")

local NAV_ORDER = { "Server", "Webhook", "Optimize", "UI", "Config" }

local function getGuiParent()
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end

	local okCore, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore and coreGui then
		return coreGui
	end

	local lp = Players.LocalPlayer
	return lp and lp:FindFirstChildOfClass("PlayerGui") or nil
end

local function makeLoader()
	return function(path)
		if type(__require) == "function" then
			local candidates = {
				path,
				"src/" .. path,
				"src/tabs/" .. path,
			}
			for _, key in ipairs(candidates) do
				local ok, mod = pcall(__require, key)
				if ok and mod ~= nil then
					return mod
				end
			end
		end

		if typeof(script) == "Instance" and type(require) == "function" then
			local root = script.Parent and script.Parent.Parent
			local distFolder = root and root:FindFirstChild("dist")
			local bundleScript = distFolder and distFolder:FindFirstChild("divine_bundle")
			if bundleScript then
				local ok, mod = pcall(require, bundleScript)
				if ok and mod ~= nil then
					return mod
				end
			end
		end

		return nil
	end
end

local function clearNavButtons(navScroll)
	if not navScroll then
		return
	end
	for _, child in ipairs(navScroll:GetChildren()) do
		if child:IsA("TextButton") and string.sub(child.Name, 1, 4) == "Nav_" then
			child:Destroy()
		end
	end
end

local function bindNavButtons(win, sections)
	if not (win and win.navScroll and type(sections) == "table") then
		return
	end

	clearNavButtons(win.navScroll)

	local idx = 1
	for _, key in ipairs(NAV_ORDER) do
		local sec = sections[key]
		if sec then
			local btn = Instance.new("TextButton")
			btn.Name = "Nav_" .. key
			btn.Size = UDim2.new(1, -12, 0, 32)
			btn.LayoutOrder = idx
			btn.BackgroundColor3 = Color3.fromRGB(32, 37, 52)
			btn.TextColor3 = Color3.fromRGB(235, 240, 255)
			btn.Font = Enum.Font.GothamMedium
			btn.TextSize = 13
			btn.Text = key
			btn.AutoButtonColor = true
			btn.Parent = win.navScroll

			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 6)
			corner.Parent = btn

			idx += 1

			btn.MouseButton1Click:Connect(function()
				if win.pageTitleLabel then
					win.pageTitleLabel.Text = string.upper(key)
				end

				local content = win.contentScroll
				if content and sec:IsA("GuiObject") then
					local targetY = math.max(
						0,
						sec.AbsolutePosition.Y - content.AbsolutePosition.Y + content.CanvasPosition.Y
					)
					content.CanvasPosition = Vector2.new(0, targetY)
				end
			end)
		end
	end
end

local function resolveInitialState(ConfigManager, NetReader)
	local config = {}
	if type(ConfigManager) == "table" then
		if type(ConfigManager.load) == "function" then
			local ok, loaded = pcall(ConfigManager.load)
			if ok and type(loaded) == "table" then
				config = loaded
			end
		elseif type(ConfigManager.new) == "function" then
			local ok, mgr = pcall(ConfigManager.new)
			if ok and type(mgr) == "table" and type(mgr.load) == "function" then
				local okLoad, loaded = pcall(mgr.load, mgr)
				if okLoad and type(loaded) == "table" then
					config = loaded
				end
			end
		end
	end

	return {
		config = config,
		net = NetReader,
	}
end

local function resolveTheme(ThemeManager)
	if type(ThemeManager) == "table" then
		if type(ThemeManager.get) == "function" then
			local ok, t = pcall(ThemeManager.get)
			if ok and type(t) == "table" then
				return t
			end
		elseif type(ThemeManager.current) == "table" then
			return ThemeManager.current
		end
	end
	return {}
end

local function mountDivineHub()
	local loadModule = makeLoader()
	local WindowMod = loadModule("ui/Window.luau")
	if type(WindowMod) ~= "table" or type(WindowMod.new) ~= "function" then
		return nil
	end

	local win = WindowMod.new()
	if type(win) ~= "table" then
		return nil
	end

	local sg = win.screenGui
	if sg then
		sg.Enabled = true
		sg.DisplayOrder = 999999
		local parent = getGuiParent()
		if parent then
			sg.Parent = parent
		end
	end

	if win.mainFrame then
		win.mainFrame.Visible = true
	end

	local ThemeManager = loadModule("core/ThemeManager.lua")
	local ConfigManager = loadModule("core/ConfigManager.lua")
	local NetReader = loadModule("core/NetReader.lua")
	local SystemAssembler = loadModule("tabs/system/SystemAssembler.luau")

	local state = resolveInitialState(ConfigManager, NetReader)
	local theme = resolveTheme(ThemeManager)

	local function applyAllStyles()
		if type(ThemeManager) == "table" and type(ThemeManager.apply) == "function" then
			pcall(ThemeManager.apply, win, theme)
		end
	end

	local ctx = {
		win = win,
		loadModule = loadModule,
		theme = theme,
		state = state,
		applyAllStyles = applyAllStyles,
		features = {
			AutoTrain = loadModule("features/AutoTrain.lua"),
			ServerTools = loadModule("features/ServerTools.lua"),
			WebhookNotifier = loadModule("features/WebhookNotifier.lua"),
			OptimizeTools = loadModule("features/OptimizeTools.lua"),
		},
	}

	if type(SystemAssembler) == "table" and type(SystemAssembler.assemble) == "function" and win.contentScroll then
		local ok, assembled = pcall(SystemAssembler.assemble, win.contentScroll, ctx)
		if ok then
			win.assembled = assembled
			if type(assembled) == "table" and type(assembled.sections) == "table" then
				bindNavButtons(win, assembled.sections)
			end
		else
			warn("[DivineHub] SystemAssembler error:", assembled)
		end
	end

	local env = (type(getgenv) == "function" and getgenv()) or _G
	env.DivineWin = win

	return win
end

return mountDivineHub()
end

return __require("src/init.lua")

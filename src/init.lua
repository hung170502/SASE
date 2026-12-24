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
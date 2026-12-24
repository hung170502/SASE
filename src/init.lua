-- Entry point for Antigravity / Roblox modular loader (Studio + bundled safe)
local function loadModules()
	if type(__require) == "function" then
		local ok, windowMod = pcall(__require, "src/ui/Window.luau")
		if ok and windowMod ~= nil then
			return windowMod
		end
	end

	if typeof(script) == "Instance" and script.Parent then
		local root = script.Parent.Parent
		local distFolder = root and root:FindFirstChild("dist")
		local bundleScript = distFolder and distFolder:FindFirstChild("divine_bundle")
		if bundleScript and type(require) == "function" then
			return require(bundleScript)
		end
	end

	return nil
end

return loadModules()
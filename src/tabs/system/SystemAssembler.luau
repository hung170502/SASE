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
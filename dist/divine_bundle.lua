-- DIVINE (Steal An Egg v5.30) - Standalone Bundled UI + Auto Train
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local uiParent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")

if uiParent:FindFirstChild("DivineMenuUI") then
	uiParent.DivineMenuUI:Destroy()
end

local THEMES = {
	Nightfall  = { Bg = Color3.fromRGB(16,18,32), Side = Color3.fromRGB(20,22,40), Card = Color3.fromRGB(28,31,54), Accent = Color3.fromRGB(99,102,241), Swatch = Color3.fromRGB(59,89,214) },
	Moonstone  = { Bg = Color3.fromRGB(18,24,34), Side = Color3.fromRGB(22,30,42), Card = Color3.fromRGB(30,40,56), Accent = Color3.fromRGB(100,165,210), Swatch = Color3.fromRGB(112,148,178) },
	Stardust   = { Bg = Color3.fromRGB(24,16,38), Side = Color3.fromRGB(30,20,48), Card = Color3.fromRGB(40,28,62), Accent = Color3.fromRGB(168,85,247), Swatch = Color3.fromRGB(147,51,234) },
	Eclipse    = { Bg = Color3.fromRGB(18,20,36), Side = Color3.fromRGB(23,26,46), Card = Color3.fromRGB(31,35,60), Accent = Color3.fromRGB(79,70,229), Swatch = Color3.fromRGB(67,56,202) },
	NebulaRose = { Bg = Color3.fromRGB(30,18,30), Side = Color3.fromRGB(38,22,38), Card = Color3.fromRGB(50,30,48), Accent = Color3.fromRGB(236,72,153), Swatch = Color3.fromRGB(219,39,119) },
	Polaris    = { Bg = Color3.fromRGB(15,23,42), Side = Color3.fromRGB(19,29,52), Card = Color3.fromRGB(27,40,68), Accent = Color3.fromRGB(37,99,235), Swatch = Color3.fromRGB(29,78,216) },
	Comet      = { Bg = Color3.fromRGB(15,30,34), Side = Color3.fromRGB(18,38,42), Card = Color3.fromRGB(24,50,56), Accent = Color3.fromRGB(13,148,136), Swatch = Color3.fromRGB(15,118,110) },
	Dawnlight  = { Bg = Color3.fromRGB(26,24,44), Side = Color3.fromRGB(32,30,54), Card = Color3.fromRGB(43,40,70), Accent = Color3.fromRGB(167,139,250), Swatch = Color3.fromRGB(139,92,246) },
}
local THEME_ORDER = { "Nightfall","Moonstone","Stardust","Eclipse","NebulaRose","Polaris","Comet","Dawnlight" }

local Cfg = {
	Theme = "Nightfall",
	Scale = 100,
	JobId = "",
	AutoRejoin = false,
	AutoLoad = false,
	Webhook = "",
	PingEveryone = false,
	PingUser = "",
	PingRole = "",
	SendStolen = false,
	LowGfx = false,
	Disable3D = false,
	HideOthersPets = false,
	HideMyPets = false,
	ShowStealHud = true,
	ShowChilliHud = false,
	AutoTrain = false,
	TrainTarget = LocalPlayer.Name,
	GraceDelay = 1.5,
}

local function makeCorner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = parent
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "DivineMenuUI"
Gui.ResetOnSpawn = false
Gui.Parent = uiParent

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 780, 0, 500)
Main.Position = UDim2.new(0.5, -390, 0.5, -250)
Main.BackgroundColor3 = THEMES[Cfg.Theme].Bg
Main.BorderSizePixel = 0
Main.Parent = Gui
makeCorner(Main, 12)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 210, 1, 0)
Sidebar.BackgroundColor3 = THEMES[Cfg.Theme].Side
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
makeCorner(Sidebar, 12)

local BrandTitle = Instance.new("TextLabel")
BrandTitle.Size = UDim2.new(1, -56, 0, 24)
BrandTitle.Position = UDim2.new(0, 48, 0, 14)
BrandTitle.BackgroundTransparency = 1
BrandTitle.Text = "DIVINE"
BrandTitle.TextColor3 = Color3.new(1, 1, 1)
BrandTitle.Font = Enum.Font.GothamBold
BrandTitle.TextSize = 16
BrandTitle.TextXAlignment = Enum.TextXAlignment.Left
BrandTitle.Parent = Sidebar

local BrandSub = Instance.new("TextLabel")
BrandSub.Size = UDim2.new(1, -56, 0, 16)
BrandSub.Position = UDim2.new(0, 48, 0, 34)
BrandSub.BackgroundTransparency = 1
BrandSub.Text = "Steal An Egg v5.30"
BrandSub.TextColor3 = Color3.fromRGB(150, 158, 192)
BrandSub.Font = Enum.Font.Gotham
BrandSub.TextSize = 11
BrandSub.TextXAlignment = Enum.TextXAlignment.Left
BrandSub.Parent = Sidebar

local MoonBadge = Instance.new("Frame")
MoonBadge.Size = UDim2.new(0, 28, 0, 28)
MoonBadge.Position = UDim2.new(0, 14, 0, 18)
MoonBadge.BackgroundColor3 = THEMES[Cfg.Theme].Accent
MoonBadge.Parent = Sidebar
makeCorner(MoonBadge, 14)

local NavScroll = Instance.new("ScrollingFrame")
NavScroll.Size = UDim2.new(1, -16, 1, -116)
NavScroll.Position = UDim2.new(0, 8, 0, 64)
NavScroll.BackgroundTransparency = 1
NavScroll.ScrollBarThickness = 2
NavScroll.Parent = Sidebar

local NavList = Instance.new("UIListLayout")
NavList.Padding = UDim.new(0, 4)
NavList.Parent = NavScroll

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -218, 1, -16)
Content.Position = UDim2.new(0, 214, 0, 8)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Topbar = Instance.new("Frame")
Topbar.Size = UDim2.new(1, 0, 0, 40)
Topbar.BackgroundColor3 = THEMES[Cfg.Theme].Card
Topbar.Parent = Content
makeCorner(Topbar, 8)

local SectionTitle = Instance.new("TextLabel")
SectionTitle.Size = UDim2.new(0.45, 0, 1, 0)
SectionTitle.Position = UDim2.new(0, 14, 0, 0)
SectionTitle.BackgroundTransparency = 1
SectionTitle.Text = "HỆ THỐNG"
SectionTitle.TextColor3 = Color3.new(1, 1, 1)
SectionTitle.Font = Enum.Font.GothamBold
SectionTitle.TextSize = 14
SectionTitle.TextXAlignment = Enum.TextXAlignment.Left
SectionTitle.Parent = Topbar

local StatusPill = Instance.new("TextLabel")
StatusPill.Size = UDim2.new(0, 140, 0, 24)
StatusPill.Position = UDim2.new(0.5, -70, 0.5, -12)
StatusPill.BackgroundColor3 = THEMES[Cfg.Theme].Side
StatusPill.Text = "IDLE"
StatusPill.TextColor3 = Color3.fromRGB(160, 170, 210)
StatusPill.Font = Enum.Font.GothamBold
StatusPill.TextSize = 11
StatusPill.Parent = Topbar
makeCorner(StatusPill, 6)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -36, 0.5, -12)
MinBtn.BackgroundColor3 = THEMES[Cfg.Theme].Side
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.new(1, 1, 1)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = Topbar
makeCorner(MinBtn, 6)

local PageScroll = Instance.new("ScrollingFrame")
PageScroll.Size = UDim2.new(1, 0, 1, -48)
PageScroll.Position = UDim2.new(0, 0, 0, 48)
PageScroll.BackgroundTransparency = 1
PageScroll.ScrollBarThickness = 4
PageScroll.Parent = Content

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0, 8)
PageLayout.Parent = PageScroll

do
	local dragging, dragStart, startPos
	Topbar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = Main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local d = input.Position - dragStart
			Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local function clearPage()
	for _, c in ipairs(PageScroll:GetChildren()) do
		if c:IsA("GuiObject") and c ~= PageLayout then c:Destroy() end
	end
end

local function addSectionHeader(label: string)
	local h = Instance.new("TextLabel")
	h.Size = UDim2.new(1, -6, 0, 28)
	h.BackgroundColor3 = THEMES[Cfg.Theme].Card
	h.Text = "  " .. label
	h.TextColor3 = Color3.fromRGB(205, 212, 240)
	h.Font = Enum.Font.GothamBold
	h.TextSize = 12
	h.TextXAlignment = Enum.TextXAlignment.Left
	h.Parent = PageScroll
	makeCorner(h, 6)
end

local function addToggle(label: string, initial: boolean, onChange: (boolean) -> ())
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 38)
	row.BackgroundColor3 = THEMES[Cfg.Theme].Card
	row.Parent = PageScroll
	makeCorner(row, 7)

	local txt = Instance.new("TextLabel")
	txt.Size = UDim2.new(1, -74, 1, 0)
	txt.Position = UDim2.new(0, 12, 0, 0)
	txt.BackgroundTransparency = 1
	txt.Text = label
	txt.TextColor3 = Color3.new(1, 1, 1)
	txt.Font = Enum.Font.Gotham
	txt.TextSize = 13
	txt.TextXAlignment = Enum.TextXAlignment.Left
	txt.Parent = row

	local state = initial
	local pill = Instance.new("TextButton")
	pill.Size = UDim2.new(0, 44, 0, 22)
	pill.Position = UDim2.new(1, -56, 0.5, -11)
	pill.BackgroundColor3 = state and Color3.fromRGB(235, 238, 255) or Color3.fromRGB(70, 74, 98)
	pill.Text = state and "ON" or "OFF"
	pill.TextColor3 = state and Color3.fromRGB(20, 22, 35) or Color3.fromRGB(210, 215, 235)
	pill.Font = Enum.Font.GothamBold
	pill.TextSize = 10
	pill.Parent = row
	makeCorner(pill, 11)

	pill.MouseButton1Click:Connect(function()
		state = not state
		pill.Text = state and "ON" or "OFF"
		pill.BackgroundColor3 = state and Color3.fromRGB(235, 238, 255) or Color3.fromRGB(70, 74, 98)
		pill.TextColor3 = state and Color3.fromRGB(20, 22, 35) or Color3.fromRGB(210, 215, 235)
		onChange(state)
	end)
end

local function addButtonRow(label: string, btnText: string, onClick: () -> ())
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 38)
	row.BackgroundColor3 = THEMES[Cfg.Theme].Card
	row.Parent = PageScroll
	makeCorner(row, 7)

	local txt = Instance.new("TextLabel")
	txt.Size = UDim2.new(1, -120, 1, 0)
	txt.Position = UDim2.new(0, 12, 0, 0)
	txt.BackgroundTransparency = 1
	txt.Text = label
	txt.TextColor3 = Color3.new(1, 1, 1)
	txt.Font = Enum.Font.Gotham
	txt.TextSize = 13
	txt.TextXAlignment = Enum.TextXAlignment.Left
	txt.Parent = row

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 96, 0, 26)
	btn.Position = UDim2.new(1, -108, 0.5, -13)
	btn.BackgroundColor3 = THEMES[Cfg.Theme].Side
	btn.Text = btnText
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 12
	btn.Parent = row
	makeCorner(btn, 6)
	btn.MouseButton1Click:Connect(onClick)
end

local function addInputRow(label: string, placeholder: string, initial: string, onCommit: (string) -> ())
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 38)
	row.BackgroundColor3 = THEMES[Cfg.Theme].Card
	row.Parent = PageScroll
	makeCorner(row, 7)

	local txt = Instance.new("TextLabel")
	txt.Size = UDim2.new(0.45, 0, 1, 0)
	txt.Position = UDim2.new(0, 12, 0, 0)
	txt.BackgroundTransparency = 1
	txt.Text = label
	txt.TextColor3 = Color3.new(1, 1, 1)
	txt.Font = Enum.Font.Gotham
	txt.TextSize = 13
	txt.TextXAlignment = Enum.TextXAlignment.Left
	txt.Parent = row

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0.48, 0, 0, 26)
	box.Position = UDim2.new(0.5, 0, 0.5, -13)
	box.BackgroundColor3 = THEMES[Cfg.Theme].Side
	box.PlaceholderText = placeholder
	box.Text = initial
	box.TextColor3 = Color3.new(1, 1, 1)
	box.Font = Enum.Font.Gotham
	box.TextSize = 12
	box.Parent = row
	makeCorner(box, 6)
	box.FocusLost:Connect(function() onCommit(box.Text) end)
end

local function renderPage(tabKey: string)
	clearPage()
	SectionTitle.Text = string.upper(tabKey)

	if tabKey == "Farm" then
		addSectionHeader("AUTO TRAIN • TREADMILL")
		addToggle("Bật Auto Train (theo người chơi)", Cfg.AutoTrain, function(v)
			Cfg.AutoTrain = v
			StatusPill.Text = v and "TRAINING" or "IDLE"
		end)
		addInputRow("Người chơi mục tiêu", "Tên player", Cfg.TrainTarget, function(v)
			if v ~= "" then Cfg.TrainTarget = v end
		end)
		addButtonRow("Teleport tới Belt mục tiêu", "TP ngay", function()
			local target = Players:FindFirstChild(Cfg.TrainTarget) or LocalPlayer
			local baseNum = target:GetAttribute("Base")
			local belt = baseNum and workspace:FindFirstChild("Bases")
				and workspace.Bases:FindFirstChild("Base" .. tostring(baseNum))
				and workspace.Bases["Base" .. tostring(baseNum)]:FindFirstChild("Treadmill")
				and workspace.Bases["Base" .. tostring(baseNum)].Treadmill:FindFirstChild("Belt")
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp and belt then hrp.CFrame = belt.CFrame + Vector3.new(0, 3, 0) end
		end)
	elseif tabKey == "Server" then
		addSectionHeader("SERVER")
		addButtonRow(string.format("%d/%d players - %s", #Players:GetPlayers(), Players.MaxPlayers, string.sub(tostring(game.JobId), 1, 13)), "Đổi server", function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
		addButtonRow("Vào lại server này", "Vào lại", function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
		end)
		addButtonRow("Sao chép Job ID", "Sao chép", function()
			if type(setclipboard) == "function" then setclipboard(tostring(game.JobId)) end
		end)
		addSectionHeader("VÀO VÀ Ở LẠI")
		addInputRow("Job ID", "Dán Job ID", Cfg.JobId, function(v) Cfg.JobId = v end)
		addButtonRow("Vào server đó", "Vào", function()
			if Cfg.JobId ~= "" then TeleportService:TeleportToPlaceInstance(game.PlaceId, Cfg.JobId, LocalPlayer) end
		end)
		addToggle("Vào lại khi bị kick", Cfg.AutoRejoin, function(v) Cfg.AutoRejoin = v end)
		addToggle("Auto load script", Cfg.AutoLoad, function(v) Cfg.AutoLoad = v end)
	elseif tabKey == "Webhook" then
		addSectionHeader("DISCORD WEBHOOK")
		addInputRow("Webhook URL", "https://discord.com/api/webhooks/...", Cfg.Webhook, function(v) Cfg.Webhook = v end)
		addToggle("Ping everyone", Cfg.PingEveryone, function(v) Cfg.PingEveryone = v end)
		addInputRow("ID user để ping", "ID user Discord", Cfg.PingUser, function(v) Cfg.PingUser = v end)
		addInputRow("ID role để ping", "ID role Discord", Cfg.PingRole, function(v) Cfg.PingRole = v end)
	elseif tabKey == "Tối ưu" then
		addSectionHeader("ĐỒ HỌA")
		addToggle("Đồ họa thấp", Cfg.LowGfx, function(v) Cfg.LowGfx = v end)
		addToggle("Tắt render 3D", Cfg.Disable3D, function(v)
			Cfg.Disable3D = v
			pcall(function() RunService:Set3dRenderingEnabled(not v) end)
		end)
		addSectionHeader("BASES")
		addToggle("Ẩn pet và trứng của người khác", Cfg.HideOthersPets, function(v) Cfg.HideOthersPets = v end)
		addToggle("Ẩn pet và trứng của tôi", Cfg.HideMyPets, function(v) Cfg.HideMyPets = v end)
	elseif tabKey == "Giao diện" then
		addSectionHeader("GIAO DIỆN MÀU")
		local grid = Instance.new("Frame")
		grid.Size = UDim2.new(1, -6, 0, 118)
		grid.BackgroundColor3 = THEMES[Cfg.Theme].Card
		grid.Parent = PageScroll
		makeCorner(grid, 7)

		local gl = Instance.new("UIGridLayout")
		gl.CellSize = UDim2.new(0, 120, 0, 48)
		gl.CellPadding = UDim2.new(0, 8, 0, 8)
		gl.Parent = grid

		for _, name in ipairs(THEME_ORDER) do
			local btn = Instance.new("TextButton")
			btn.BackgroundColor3 = THEMES[name].Swatch
			btn.Text = name
			btn.TextColor3 = Color3.new(1, 1, 1)
			btn.Font = Enum.Font.GothamBold
			btn.TextSize = 11
			btn.Parent = grid
			makeCorner(btn, 6)
			btn.MouseButton1Click:Connect(function()
				Cfg.Theme = name
				Main.BackgroundColor3 = THEMES[name].Bg
				Sidebar.BackgroundColor3 = THEMES[name].Side
				Topbar.BackgroundColor3 = THEMES[name].Card
				MoonBadge.BackgroundColor3 = THEMES[name].Accent
				renderPage("Giao diện")
			end)
		end
	else
		addSectionHeader(tabKey)
		addButtonRow("Trạng thái module", "Sẵn sàng", function() end)
	end
	task.defer(function()
		PageScroll.CanvasSize = UDim2.new(0, 0, 0, PageLayout.AbsoluteContentSize.Y + 20)
	end)
end

local NAV = {
	{ key = "Nhà", label = "Nhà" },
	{ key = "Trộm", label = "Trộm" },
	{ key = "Farm", label = "Farm" },
	{ key = "Sự kiện", label = "Sự kiện" },
	{ key = "Người chơi", label = "Người chơi" },
	{ key = "Hệ thống", label = "Hệ thống", subs = { "Server", "Webhook", "Tối ưu", "Giao diện", "Cấu hình" } },
}

for _, item in ipairs(NAV) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundColor3 = THEMES[Cfg.Theme].Card
	btn.Text = "  " .. item.label
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 13
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = NavScroll
	makeCorner(btn, 6)
	btn.MouseButton1Click:Connect(function()
		renderPage(item.subs and item.subs[1] or item.key)
	end)

	if item.subs then
		for _, sub in ipairs(item.subs) do
			local sb = Instance.new("TextButton")
			sb.Size = UDim2.new(1, -16, 0, 26)
			sb.Position = UDim2.new(0, 16, 0, 0)
			sb.BackgroundTransparency = 1
			sb.Text = "    • " .. sub
			sb.TextColor3 = Color3.fromRGB(178, 186, 220)
			sb.Font = Enum.Font.Gotham
			sb.TextSize = 12
			sb.TextXAlignment = Enum.TextXAlignment.Left
			sb.Parent = NavScroll
			sb.MouseButton1Click:Connect(function() renderPage(sub) end)
		end
	end
end

NavScroll.CanvasSize = UDim2.new(0, 0, 0, NavList.AbsoluteContentSize.Y + 20)
renderPage("Server")

MinBtn.MouseButton1Click:Connect(function()
	PageScroll.Visible = not PageScroll.Visible
	Main.Size = PageScroll.Visible and UDim2.new(0, 780, 0, 500) or UDim2.new(0, 780, 0, 56)
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.LeftControl then
		Main.Visible = not Main.Visible
	end
end)

task.spawn(function()
	local offSince = nil
	while Gui.Parent do
		if Cfg.AutoTrain then
			local target = Players:FindFirstChild(Cfg.TrainTarget) or LocalPlayer
			local baseNum = target:GetAttribute("Base")
			local belt = baseNum and workspace:FindFirstChild("Bases")
				and workspace.Bases:FindFirstChild("Base" .. tostring(baseNum))
				and workspace.Bases["Base" .. tostring(baseNum)]:FindFirstChild("Treadmill")
				and workspace.Bases["Base" .. tostring(baseNum)].Treadmill:FindFirstChild("Belt")
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp and belt then
				local onT = LocalPlayer:GetAttribute("OnTreadmill")
				if (hrp.Position - belt.Position).Magnitude > 12 then
					hrp.CFrame = belt.CFrame + Vector3.new(0, 3, 0)
					offSince = nil
				elseif onT == false then
					offSince = offSince or os.clock()
					if (os.clock() - offSince) >= Cfg.GraceDelay then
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
		task.wait(0.25)
	end
end)

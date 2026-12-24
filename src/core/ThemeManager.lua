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

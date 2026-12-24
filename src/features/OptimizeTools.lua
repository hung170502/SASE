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

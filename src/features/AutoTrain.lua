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

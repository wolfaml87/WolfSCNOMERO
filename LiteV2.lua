-- =====================================================================
-- WOLF-MENU - LITE SUITE V51
-- (HANYA TAB COMBAT DARI V50 + TAB SETTING BESAR KECIL MENU)
-- =====================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function getCam()
	return workspace.CurrentCamera
end

local safeParent = playerGui
pcall(function()
	if gethui then
		safeParent = gethui()
	elseif game:GetService("CoreGui") then
		safeParent = game:GetService("CoreGui")
	end
end)

for _, parentObj in ipairs({playerGui, safeParent}) do
	local oldGui = parentObj:FindFirstChild("WolfMenuLiteV51")
	if oldGui then
		oldGui:Destroy()
	end
end

-- ================= KONFIGURASI & STATE (SEMUA DEFAULT OFF/AMAN) =================
local baseMainSize = {W = 560, H = 350}
local menuScale = 1.0

local config = {
	AimbotEnabled = false,
	NPCAimbotEnabled = false,
	NPCAimPriority = "FOV",
	NPCMaxDistance = 600,
	ShowCircle = false,
	FOVSize = 140,
	Smoothness = 2,
	TargetPart = "Head",
	WallCheck = false,
	SilentAimAssist = false,
	FOVFilled = false,
	HitboxExpander = false,
	HitboxSize = 8,
	DynamicFOV = false,
	PredictionMode = false,
	TriggerBot = false,
	StickyTarget = false,
	FOVShape = "Circle",
	TeamCheck = false
}

local stickyTargetPart = nil

-- ================= ROOT GUI & TOGGLE BUTTON =================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WolfMenuLiteV51"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 99999
screenGui.Parent = safeParent

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleButton"
toggleBtn.Size = UDim2.new(0, 48, 0, 48)
toggleBtn.Position = UDim2.new(0, 20, 0.5, -24)
toggleBtn.BackgroundColor3 = Color3.fromRGB(22, 26, 38)
toggleBtn.BorderColor3 = Color3.fromRGB(255, 170, 0)
toggleBtn.BorderSizePixel = 2
toggleBtn.Text = "🐺"
toggleBtn.TextColor3 = Color3.fromRGB(255, 170, 0)
toggleBtn.TextSize = 22
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, baseMainSize.W, 0, baseMainSize.H)
mainFrame.Position = UDim2.new(0.5, -(baseMainSize.W / 2), 0.5, -(baseMainSize.H / 2))
mainFrame.BackgroundColor3 = Color3.fromRGB(16, 19, 28)
mainFrame.BorderColor3 = Color3.fromRGB(255, 170, 0)
mainFrame.BorderSizePixel = 2
mainFrame.Visible = true
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 8)

local uiScale = Instance.new("UIScale")
uiScale.Name = "MenuScale"
uiScale.Scale = menuScale
uiScale.Parent = mainFrame

toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

-- ================= HEADER =================
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 38)
header.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
header.BorderSizePixel = 0
header.Parent = mainFrame
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 8)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -80, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "WOLF-MENU V51 (LITE - COMBAT & SETTING)"
titleLabel.TextColor3 = Color3.fromRGB(255, 170, 0)
titleLabel.TextSize = 13
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 26)
closeBtn.Position = UDim2.new(1, -36, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(190, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 12
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- ================= TAB BAR (HANYA COMBAT & SETTING) =================
local tabBar = Instance.new("Frame")
tabBar.Name = "TabBar"
tabBar.Size = UDim2.new(1, -20, 0, 34)
tabBar.Position = UDim2.new(0, 10, 0, 44)
tabBar.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
tabBar.BorderSizePixel = 0
tabBar.Parent = mainFrame
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 6)

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = tabBar

local tabPad = Instance.new("UIPadding")
tabPad.PaddingLeft = UDim.new(0, 6)
tabPad.PaddingRight = UDim.new(0, 6)
tabPad.PaddingTop = UDim.new(0, 4)
tabPad.PaddingBottom = UDim.new(0, 4)
tabPad.Parent = tabBar

local tabContainers = {}
local tabButtons = {}
local activeTabNames = {"Combat", "Setting"}

local function selectTab(tabName)
	for name, container in pairs(tabContainers) do
		container.Visible = (name == tabName)
	end
	for name, btn in pairs(tabButtons) do
		local isSelected = (name == tabName)
		btn.BackgroundColor3 = isSelected and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(36, 42, 58)
		btn.TextColor3 = isSelected and Color3.fromRGB(18, 18, 18) or Color3.fromRGB(225, 230, 240)
	end
end

for _, name in ipairs(activeTabNames) do
	local btn = Instance.new("TextButton")
	btn.Name = name .. "TabBtn"
	btn.Size = UDim2.new(0, 120, 1, 0)
	btn.BackgroundColor3 = Color3.fromRGB(36, 42, 58)
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(225, 230, 240)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.Parent = tabBar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
	tabButtons[name] = btn

	local scroller = Instance.new("ScrollingFrame")
	scroller.Name = name .. "Container"
	scroller.Size = UDim2.new(1, -20, 1, -88)
	scroller.Position = UDim2.new(0, 10, 0, 84)
	scroller.BackgroundTransparency = 1
	scroller.BorderSizePixel = 0
	scroller.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroller.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroller.ScrollBarThickness = 5
	scroller.ScrollingDirection = Enum.ScrollingDirection.Y
	scroller.Visible = false
	scroller.Parent = mainFrame

	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, 6)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = scroller

	local listPad = Instance.new("UIPadding")
	listPad.PaddingRight = UDim.new(0, 6)
	listPad.PaddingBottom = UDim.new(0, 10)
	listPad.Parent = scroller

	tabContainers[name] = scroller

	btn.MouseButton1Click:Connect(function()
		selectTab(name)
	end)
end

-- ================= UI BUILDERS =================
local function createSectionHeader(tabName, titleText)
	local parent = tabContainers[tabName]
	if not parent then return end

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 22)
	lbl.BackgroundTransparency = 1
	lbl.Text = titleText
	lbl.TextColor3 = Color3.fromRGB(255, 170, 0)
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parent
end

local function createToggle(tabName, labelText, defaultState, callback)
	local parent = tabContainers[tabName]
	if not parent then return end

	local state = defaultState
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 36)
	frame.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
	frame.BorderSizePixel = 0
	frame.Parent = parent
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.68, 0, 1, 0)
	label.Position = UDim2.new(0, 12, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(230, 235, 245)
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 68, 0, 24)
	btn.Position = UDim2.new(1, -80, 0.5, -12)
	btn.BackgroundColor3 = state and Color3.fromRGB(0, 175, 90) or Color3.fromRGB(52, 58, 76)
	btn.Text = state and "ON" or "OFF"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 11
	btn.Font = Enum.Font.GothamBold
	btn.Parent = frame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.BackgroundColor3 = state and Color3.fromRGB(0, 175, 90) or Color3.fromRGB(52, 58, 76)
		btn.Text = state and "ON" or "OFF"
		if callback then
			pcall(callback, state)
		end
	end)
end

local function createSelector(tabName, labelText, options, defaultIndex, callback)
	local parent = tabContainers[tabName]
	if not parent then return end

	local idx = defaultIndex or 1
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 36)
	frame.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
	frame.BorderSizePixel = 0
	frame.Parent = parent
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.52, 0, 1, 0)
	label.Position = UDim2.new(0, 12, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(230, 235, 245)
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 130, 0, 24)
	btn.Position = UDim2.new(1, -142, 0.5, -12)
	btn.BackgroundColor3 = Color3.fromRGB(40, 46, 64)
	btn.Text = tostring(options[idx])
	btn.TextColor3 = Color3.fromRGB(255, 170, 0)
	btn.TextSize = 11
	btn.Font = Enum.Font.GothamBold
	btn.Parent = frame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

	btn.MouseButton1Click:Connect(function()
		idx = idx + 1
		if idx > #options then
			idx = 1
		end
		btn.Text = tostring(options[idx])
		if callback then
			pcall(callback, options[idx])
		end
	end)
end

local function createSlider(tabName, labelText, minVal, maxVal, defaultVal, stepVal, callback)
	local parent = tabContainers[tabName]
	if not parent then return end

	local step = stepVal or 1
	local currentVal = defaultVal
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 50)
	frame.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
	frame.BorderSizePixel = 0
	frame.Parent = parent
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -24, 0, 20)
	label.Position = UDim2.new(0, 12, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = labelText .. ": " .. tostring(currentVal)
	label.TextColor3 = Color3.fromRGB(230, 235, 245)
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame

	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, -24, 0, 8)
	track.Position = UDim2.new(0, 12, 0, 30)
	track.BackgroundColor3 = Color3.fromRGB(44, 50, 68)
	track.BorderSizePixel = 0
	track.Parent = frame
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local initPercent = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(initPercent, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
	fill.BorderSizePixel = 0
	fill.Parent = track
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

	local dragging = false
	local function applyInput(input)
		local posX = math.clamp(input.Position.X, track.AbsolutePosition.X, track.AbsolutePosition.X + track.AbsoluteSize.X)
		local pct = (posX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
		local raw = minVal + (maxVal - minVal) * pct
		local snapped = math.clamp(math.floor((raw / step) + 0.5) * step, minVal, maxVal)
		local finalPct = (snapped - minVal) / (maxVal - minVal)
		fill.Size = UDim2.new(finalPct, 0, 1, 0)
		label.Text = labelText .. ": " .. tostring(snapped)
		currentVal = snapped
		if callback then
			pcall(callback, snapped)
		end
	end

	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			applyInput(input)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			applyInput(input)
		end
	end)
end

-- ================= ISI TAB COMBAT (DARI V50) =================
createSectionHeader("Combat", "AIMBOT & TARGETING")
createToggle("Combat", "Aimbot Master Lock", false, function(v)
	config.AimbotEnabled = v
	if not v then stickyTargetPart = nil end
end)
createToggle("Combat", "Aimbot NPC", false, function(v)
	config.NPCAimbotEnabled = v
	if not v then stickyTargetPart = nil end
end)
createToggle("Combat", "Silent Aim Assist", false, function(v)
	config.SilentAimAssist = v
end)
createToggle("Combat", "Show FOV Circle", false, function(v)
	config.ShowCircle = v
end)
createToggle("Combat", "FOV Filled", false, function(v)
	config.FOVFilled = v
end)
createToggle("Combat", "Wall Check", false, function(v)
	config.WallCheck = v
end)
createToggle("Combat", "Team Check", false, function(v)
	config.TeamCheck = v
end)
createToggle("Combat", "Dynamic FOV", false, function(v)
	config.DynamicFOV = v
end)
createToggle("Combat", "Prediction Mode", false, function(v)
	config.PredictionMode = v
end)
createToggle("Combat", "Trigger Bot", false, function(v)
	config.TriggerBot = v
end)
createToggle("Combat", "Sticky Target", false, function(v)
	config.StickyTarget = v
	if not v then stickyTargetPart = nil end
end)
createToggle("Combat", "Hitbox Expander", false, function(v)
	config.HitboxExpander = v
	if not v then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Size = Vector3.new(2, 2, 1)
					hrp.Transparency = 1
				end
			end
		end
	end
end)

createSectionHeader("Combat", "PENGATURAN TARGET & FOV")
createSelector("Combat", "Target Bone", {"Head", "UpperTorso", "HumanoidRootPart"}, 1, function(val)
	config.TargetPart = val
end)
createSelector("Combat", "FOV Shape", {"Circle", "Square"}, 1, function(val)
	config.FOVShape = val
end)
createSelector("Combat", "NPC Aim Priority", {"FOV", "Distance"}, 1, function(val)
	config.NPCAimPriority = val
end)
createSlider("Combat", "FOV Size", 40, 400, 140, 5, function(val)
	config.FOVSize = val
end)
createSlider("Combat", "Smoothness", 1, 10, 2, 1, function(val)
	config.Smoothness = val
end)
createSlider("Combat", "NPC Max Distance", 100, 1500, 600, 50, function(val)
	config.NPCMaxDistance = val
end)
createSlider("Combat", "Hitbox Size", 4, 25, 8, 1, function(val)
	config.HitboxSize = val
end)

-- ================= ISI TAB SETTING (CUMA BESAR KECIL MENU) =================
createSectionHeader("Setting", "UKURAN BESAR KECIL MENU")
createSlider("Setting", "Besar Kecil Menu (Scale)", 0.6, 1.5, 1.0, 0.05, function(val)
	menuScale = val
	uiScale.Scale = val
end)
createSelector("Setting", "Preset Ukuran Menu", {"Kecil (0.8x)", "Normal (1.0x)", "Besar (1.25x)"}, 2, function(preset)
	local targetScale = 1.0
	if preset == "Kecil (0.8x)" then
		targetScale = 0.8
	elseif preset == "Besar (1.25x)" then
		targetScale = 1.25
	end
	menuScale = targetScale
	uiScale.Scale = targetScale
end)

-- ================= VISUAL FOV & LOGIKA COMBAT =================
local fovFrame = Instance.new("Frame")
fovFrame.Name = "CombatFOVVisual"
fovFrame.AnchorPoint = Vector2.new(0.5, 0.5)
fovFrame.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
fovFrame.BackgroundTransparency = 1
fovFrame.Visible = false
fovFrame.Parent = screenGui

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 170, 0)
fovStroke.Thickness = 1.5
fovStroke.Parent = fovFrame

local fovCorner = Instance.new("UICorner")
fovCorner.Parent = fovFrame

local function getActiveFOVRadius()
	local radius = config.FOVSize
	if config.DynamicFOV and player.Character then
		local hum = player.Character:FindFirstChildOfClass("Humanoid")
		local hrp = player.Character:FindFirstChild("HumanoidRootPart")
		if hum and hrp then
			local speedBoost = math.clamp(hrp.AssemblyLinearVelocity.Magnitude * 0.45, 0, 60)
			radius = radius + speedBoost
		end
	end
	return radius
end

local function isVisibleFromCam(targetPart)
	if not config.WallCheck then return true end
	local cam = getCam()
	if not cam then return true end

	local origin = cam.CFrame.Position
	local direction = targetPart.Position - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude

	local ignoreList = {}
	if player.Character then table.insert(ignoreList, player.Character) end
	if targetPart.Parent then table.insert(ignoreList, targetPart.Parent) end
	params.FilterDescendantsInstances = ignoreList

	local hit = workspace:Raycast(origin, direction, params)
	return hit == nil
end

local function isWithinFOV(screenPos, center2D, radius, shape)
	if shape == "Square" then
		local dx = math.abs(screenPos.X - center2D.X)
		local dy = math.abs(screenPos.Y - center2D.Y)
		return dx <= radius and dy <= radius, math.max(dx, dy)
	else
		local dist = (Vector2.new(screenPos.X, screenPos.Y) - center2D).Magnitude
		return dist <= radius, dist
	end
end

local function getAimPosition(part)
	local pos = part.Position
	if config.PredictionMode and part.AssemblyLinearVelocity then
		pos = pos + (part.AssemblyLinearVelocity * 0.12)
	end
	return pos
end

local function isValidPart(part)
	if not part or not part:IsA("BasePart") or not part.Parent then return false end
	local hum = part.Parent:FindFirstChildOfClass("Humanoid")
	return hum and hum.Health > 0
end

local function getClosestCombatTarget(radius)
	local cam = getCam()
	if not cam then return nil end

	local center2D = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)

	if config.StickyTarget and isValidPart(stickyTargetPart) then
		local aimPos = getAimPosition(stickyTargetPart)
		local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
		if onScreen then
			local inside = select(1, isWithinFOV(screenPos, center2D, radius * 1.25, config.FOVShape))
			if inside and isVisibleFromCam(stickyTargetPart) then
				return stickyTargetPart
			end
		end
		stickyTargetPart = nil
	end

	local bestPart = nil
	local bestMetric = math.huge

	if config.AimbotEnabled or config.SilentAimAssist then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				if config.TeamCheck and plr.Team and player.Team and plr.Team == player.Team then
					continue
				end
				local hum = plr.Character:FindFirstChildOfClass("Humanoid")
				local part = plr.Character:FindFirstChild(config.TargetPart)
					or plr.Character:FindFirstChild("Head")
					or plr.Character:FindFirstChild("HumanoidRootPart")
				if hum and hum.Health > 0 and part then
					local aimPos = getAimPosition(part)
					local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
					if onScreen then
						local inside, metric = isWithinFOV(screenPos, center2D, radius, config.FOVShape)
						if inside and metric < bestMetric and isVisibleFromCam(part) then
							bestMetric = metric
							bestPart = part
						end
					end
				end
			end
		end
	end

	if config.NPCAimbotEnabled then
		local myHRP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		for _, desc in ipairs(workspace:GetDescendants()) do
			if desc:IsA("Humanoid") and desc.Health > 0 and desc.Parent then
				local model = desc.Parent
				if not Players:GetPlayerFromCharacter(model) and model ~= player.Character then
					local part = model:FindFirstChild(config.TargetPart)
						or model:FindFirstChild("Head")
						or model:FindFirstChild("HumanoidRootPart")
					if part then
						local worldDist = myHRP and (part.Position - myHRP.Position).Magnitude or 0
						if worldDist <= config.NPCMaxDistance then
							local aimPos = getAimPosition(part)
							local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
							if onScreen then
								local inside, fovMetric = isWithinFOV(screenPos, center2D, radius, config.FOVShape)
								if inside and isVisibleFromCam(part) then
									local metric = (config.NPCAimPriority == "Distance") and worldDist or fovMetric
									if metric < bestMetric then
										bestMetric = metric
										bestPart = part
									end
								end
							end
						end
					end
				end
			end
		end
	end

	if config.StickyTarget and bestPart then
		stickyTargetPart = bestPart
	end

	return bestPart
end

local lastTriggerTime = 0

RunService.RenderStepped:Connect(function()
	local cam = getCam()
	if not cam then return end

	local radius = getActiveFOVRadius()

	if config.ShowCircle then
		fovFrame.Visible = true
		fovFrame.Size = UDim2.new(0, radius * 2, 0, radius * 2)
		fovFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		fovFrame.BackgroundTransparency = config.FOVFilled and 0.8 or 1
		fovCorner.CornerRadius = (config.FOVShape == "Square") and UDim.new(0, 4) or UDim.new(1, 0)
	else
		fovFrame.Visible = false
	end

	if config.HitboxExpander then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				if not (config.TeamCheck and plr.Team and player.Team and plr.Team == player.Team) then
					local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
					if hrp then
						hrp.Size = Vector3.new(config.HitboxSize, config.HitboxSize, config.HitboxSize)
						hrp.Transparency = 0.7
					end
				end
			end
		end
	end

	local aimActive = config.AimbotEnabled or config.NPCAimbotEnabled or config.SilentAimAssist
	if aimActive then
		local target = getClosestCombatTarget(radius)
		if target then
			local aimPos = getAimPosition(target)
			if config.AimbotEnabled or config.NPCAimbotEnabled then
				local targetCF = CFrame.lookAt(cam.CFrame.Position, aimPos)
				local smooth = math.clamp(config.Smoothness, 1, 10)
				if smooth <= 1 then
					cam.CFrame = targetCF
				else
					cam.CFrame = cam.CFrame:Lerp(targetCF, 1 / smooth)
				end
			end

			if config.TriggerBot and (os.clock() - lastTriggerTime) >= 0.12 then
				local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
				if onScreen then
					local center2D = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
					local delta = Vector2.new(screenPos.X, screenPos.Y) - center2D
					if math.abs(delta.X) <= 28 and math.abs(delta.Y) <= 28 then
						lastTriggerTime = os.clock()
						pcall(function()
							VirtualUser:CaptureController()
							VirtualUser:ClickButton1(Vector2.new(center2D.X, center2D.Y))
						end)
					end
				end
			end
		end
	end
end)

selectTab("Combat")

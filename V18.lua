local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()

local config = {
	AimbotEnabled = false,
	TargetBone = "Head",
	FOVRadius = 140,
	ShowFOV = false,
	DynamicFOV = false,
	Prediction = false,
	ESPEnabled = false,
	ESPTeamCheck = false,
	ESPTracer = false,
	ESPChams = false,
	ESPCornerBox = false,
	Watermark = false,
	FPSCounter = false,
	Crosshair = false,
	AntiAFK = false,
	Bhop = false,
	AutoRespawn = false,
	LowGraphics = false,
	NoShadows = false,
	FullBright = false,
	NoFog = false,
	FPSBoost = false,
	SmoothTextures = false,
	DisableParticles = false,
	DisableDecals = false,
	LowerWater = false,
	CapFPS60 = false,
	Theme = "WolfAmber",
	CreatorName = "Isi Nama Kamu",
	DiscordLink = "https://discord.gg/isi-link-kamu",
	WebsiteLink = "https://isi-website-kamu.com"
}

local themes = {
	WolfAmber = {
		Main = Color3.fromRGB(20, 22, 28),
		Top = Color3.fromRGB(28, 31, 40),
		Accent = Color3.fromRGB(235, 145, 35),
		Text = Color3.fromRGB(240, 242, 248),
		Item = Color3.fromRGB(34, 38, 50)
	},
	DarkSlate = {
		Main = Color3.fromRGB(18, 20, 24),
		Top = Color3.fromRGB(26, 30, 36),
		Accent = Color3.fromRGB(70, 145, 255),
		Text = Color3.fromRGB(235, 240, 245),
		Item = Color3.fromRGB(32, 36, 44)
	},
	LightClean = {
		Main = Color3.fromRGB(240, 243, 248),
		Top = Color3.fromRGB(225, 230, 238),
		Accent = Color3.fromRGB(30, 90, 160),
		Text = Color3.fromRGB(20, 24, 30),
		Item = Color3.fromRGB(215, 221, 232)
	}
}

local activeTheme = themes[config.Theme]

local oldGui = player:WaitForChild("PlayerGui"):FindFirstChild("WolfScriptHubV18")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WolfScriptHubV18"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 46, 0, 46)
toggleBtn.Position = UDim2.new(0, 16, 0.5, -23)
toggleBtn.BackgroundColor3 = activeTheme.Top
toggleBtn.Text = "🐺"
toggleBtn.TextColor3 = activeTheme.Accent
toggleBtn.TextSize = 22
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 10)

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 560, 0, 360)
mainFrame.Position = UDim2.new(0.5, -280, 0.5, -180)
mainFrame.BackgroundColor3 = activeTheme.Main
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = activeTheme.Top
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -20, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "WOLF SCRIPT HUB MASTER SUITE V18"
titleLabel.TextColor3 = activeTheme.Accent
titleLabel.TextSize = 14
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local tabBar = Instance.new("ScrollingFrame")
tabBar.Size = UDim2.new(1, -16, 0, 32)
tabBar.Position = UDim2.new(0, 8, 0, 44)
tabBar.BackgroundTransparency = 1
tabBar.ScrollBarThickness = 3
tabBar.ScrollingDirection = Enum.ScrollingDirection.Horizontal
tabBar.CanvasSize = UDim2.new(0, 920, 0, 32)
tabBar.Parent = mainFrame

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = tabBar

local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -16, 1, -86)
contentArea.Position = UDim2.new(0, 8, 0, 80)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame

local tabNames = {
	"Aimbot",
	"ESP",
	"Visual",
	"Player",
	"Troll",
	"Misc",
	"Grafik",
	"Executor",
	"Settings",
	"Credits"
}

local tabContainers = {}
local tabButtons = {}

local function switchTab(name)
	for tName, container in pairs(tabContainers) do
		container.Visible = (tName == name)
	end
	for tName, btn in pairs(tabButtons) do
		btn.BackgroundColor3 = (tName == name) and activeTheme.Accent or activeTheme.Item
		btn.TextColor3 = (tName == name) and Color3.fromRGB(15, 15, 15) or activeTheme.Text
	end
end

for _, name in ipairs(tabNames) do
	local tBtn = Instance.new("TextButton")
	tBtn.Size = UDim2.new(0, 84, 1, -2)
	tBtn.BackgroundColor3 = activeTheme.Item
	tBtn.Text = name
	tBtn.TextColor3 = activeTheme.Text
	tBtn.TextSize = 11
	tBtn.Font = Enum.Font.GothamBold
	tBtn.Parent = tabBar
	Instance.new("UICorner", tBtn).CornerRadius = UDim.new(0, 6)
	tabButtons[name] = tBtn

	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.ScrollBarThickness = 4
	page.CanvasSize = UDim2.new(0, 0, 0, 720)
	page.Visible = false
	page.Parent = contentArea
	tabContainers[name] = page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.Parent = page

	tBtn.MouseButton1Click:Connect(function()
		switchTab(name)
	end)
end

local function createToggle(tabName, labelText, defaultState, callback)
	local parent = tabContainers[tabName]
	local state = defaultState
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 34)
	btn.BackgroundColor3 = activeTheme.Item
	btn.Text = labelText .. " : " .. (state and "ON" or "OFF")
	btn.TextColor3 = activeTheme.Text
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.Text = labelText .. " : " .. (state and "ON" or "OFF")
		pcall(callback, state)
	end)
end

local function createActionButton(tabName, labelText, callback)
	local parent = tabContainers[tabName]
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 34)
	btn.BackgroundColor3 = activeTheme.Item
	btn.Text = labelText
	btn.TextColor3 = activeTheme.Text
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	btn.MouseButton1Click:Connect(function()
		pcall(callback)
	end)
end

local fovCircle = Drawing and Drawing.new("Circle")
if fovCircle then
	fovCircle.Visible = false
	fovCircle.Thickness = 1.5
	fovCircle.NumSides = 60
	fovCircle.Color = Color3.fromRGB(255, 170, 0)
end

local function getClosestTarget()
	local closestPart = nil
	local shortestDist = config.FOVRadius
	local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			if config.ESPTeamCheck and plr.Team and player.Team and plr.Team == player.Team then
				continue
			end
			local part = plr.Character:FindFirstChild(config.TargetBone) or plr.Character:FindFirstChild("HumanoidRootPart")
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if part and hum and hum.Health > 0 then
				local targetPos = part.Position
				if config.Prediction and part.AssemblyLinearVelocity then
					targetPos = targetPos + (part.AssemblyLinearVelocity * 0.12)
				end
				local screenPos, onScreen = camera:WorldToViewportPoint(targetPos)
				if onScreen then
					local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
					if dist <= shortestDist then
						shortestDist = dist
						closestPart = part
					end
				end
			end
		end
	end
	return closestPart
end

createToggle("Aimbot", "1. Aimbot Lock", false, function(v) config.AimbotEnabled = v end)
createToggle("Aimbot", "2. Show FOV Circle", false, function(v) config.ShowFOV = v end)
createToggle("Aimbot", "3. Dynamic FOV Scaling", false, function(v) config.DynamicFOV = v end)
createToggle("Aimbot", "4. Movement Prediction", false, function(v) config.Prediction = v end)
createActionButton("Aimbot", "5. Switch Target Bone (Head / UpperTorso)", function()
	config.TargetBone = (config.TargetBone == "Head") and "UpperTorso" or "Head"
end)

local chamsFolder = Instance.new("Folder")
chamsFolder.Name = "WolfESPChams"
chamsFolder.Parent = screenGui

local function refreshChams()
	chamsFolder:ClearAllChildren()
	if not config.ESPEnabled or not config.ESPChams then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			if config.ESPTeamCheck and plr.Team and player.Team and plr.Team == player.Team then
				continue
			end
			local hl = Instance.new("Highlight")
			hl.Adornee = plr.Character
			hl.FillColor = Color3.fromRGB(255, 80, 80)
			hl.OutlineColor = Color3.fromRGB(255, 255, 255)
			hl.FillTransparency = 0.45
			hl.Parent = chamsFolder
		end
	end
end

createToggle("ESP", "1. Master ESP Toggle", false, function(v) config.ESPEnabled = v refreshChams() end)
createToggle("ESP", "2. ESP Team Check", false, function(v) config.ESPTeamCheck = v refreshChams() end)
createToggle("ESP", "3. ESP Chams / Highlight", false, function(v) config.ESPChams = v refreshChams() end)
createToggle("ESP", "4. ESP Corner Box (Info)", false, function(v) config.ESPCornerBox = v end)
createToggle("ESP", "5. ESP Tracer Line (Drawing)", false, function(v) config.ESPTracer = v end)

createToggle("Visual", "1. Watermark", false, function(v) config.Watermark = v end)
createToggle("Visual", "2. FPS Counter", false, function(v) config.FPSCounter = v end)
createToggle("Visual", "3. Center Crosshair", false, function(v) config.Crosshair = v end)

local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, -6, 0, 180)
playerListFrame.BackgroundColor3 = activeTheme.Item
playerListFrame.Parent = tabContainers["Player"]
Instance.new("UICorner", playerListFrame).CornerRadius = UDim.new(0, 6)

local playerListLayout = Instance.new("UIListLayout")
playerListLayout.Padding = UDim.new(0, 4)
playerListLayout.Parent = playerListFrame

local function rebuildPlayerList()
	for _, child in ipairs(playerListFrame:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then
			child:Destroy()
		end
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		local row = Instance.new("TextButton")
		row.Size = UDim2.new(1, -8, 0, 26)
		row.Position = UDim2.new(0, 4, 0, 0)
		row.BackgroundColor3 = activeTheme.Main
		row.Text = plr.Name .. " (Spectate)"
		row.TextColor3 = activeTheme.Text
		row.TextSize = 11
		row.Font = Enum.Font.Gotham
		row.Parent = playerListFrame
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

		row.MouseButton1Click:Connect(function()
			if plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") then
				camera.CameraSubject = plr.Character:FindFirstChildOfClass("Humanoid")
			end
		end)
	end
end

createActionButton("Player", "Refresh Player List & Reset Spectate", function()
	rebuildPlayerList()
	if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
		camera.CameraSubject = player.Character:FindFirstChildOfClass("Humanoid")
	end
end)
rebuildPlayerList()

local spinning = false
createActionButton("Troll", "1. Spin Character (Putar Badan)", function()
	spinning = not spinning
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		task.spawn(function()
			while spinning and hrp.Parent do
				hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(25), 0)
				task.wait()
			end
		end)
	end
end)

createActionButton("Troll", "2. Fake Lag (Freeze Simulation)", function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		hrp.Anchored = not hrp.Anchored
	end
end)

createActionButton("Troll", "3. Jumpscare Flash Screen", function()
	local flash = Instance.new("Frame")
	flash.Size = UDim2.new(1, 0, 1, 0)
	flash.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	flash.BackgroundTransparency = 0.2
	flash.Parent = screenGui
	task.wait(0.15)
	flash:Destroy()
end)

createActionButton("Troll", "4. Tiny Head Trick (Kecilin Kepala)", function()
	local head = player.Character and player.Character:FindFirstChild("Head")
	if head then
		head.Size = Vector3.new(0.5, 0.5, 0.5)
	end
end)

createActionButton("Troll", "5. Giant Scale Mode (Badan Raksasa)", function()
	local char = player.Character
	if char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.Size = part.Size * 1.5
			end
		end
	end
end)

createActionButton("Troll", "6. Prank Chat Spam Message", function()
	StarterGui:SetCore("ChatMakeSystemMessage", {
		Text = "[WOLF TROLL SYSTEM]: Player bergabung dengan mode rahasia!",
		Color = Color3.fromRGB(255, 0, 0),
		Font = Enum.Font.SourceSansBold,
		TextSize = 16
	})
end)

createActionButton("Troll", "7. Launch Up (Lompat ke Langit)", function()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		hrp.Velocity = Vector3.new(0, 350, 0)
	end
end)

createActionButton("Troll", "8. Fake Death (Rebah / Pura Mati)", function()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = not hum.PlatformStand
	end
end)

local trollDebounce = false
createActionButton("Troll", "9. Camera Shake Prank (Guncang Kamera)", function()
	if trollDebounce then return end
	trollDebounce = true
	task.spawn(function()
		local originalCF = camera.CFrame
		for _ = 1, 25 do
			local offsetX = math.random(-15, 15) * 0.03
			local offsetY = math.random(-15, 15) * 0.03
			camera.CFrame = camera.CFrame * CFrame.new(offsetX, offsetY, 0) * CFrame.Angles(0, 0, math.rad(math.random(-4, 4)))
			task.wait(0.02)
		end
		camera.CFrame = originalCF
		trollDebounce = false
	end)
end)

local camFlipped = false
createActionButton("Troll", "10. Flip Camera Upside Down (Balik Kamera)", function()
	camFlipped = not camFlipped
	if camFlipped then
		camera.CFrame = camera.CFrame * CFrame.Angles(0, 0, math.rad(180))
	else
		camera.CFrame = camera.CFrame * CFrame.Angles(0, 0, math.rad(-180))
	end
end)

local reverseMove = false
createActionButton("Troll", "11. Moonwalk / Reverse Walk (Jalan Mundur)", function()
	reverseMove = not reverseMove
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		task.spawn(function()
			while reverseMove and hum.Parent do
				local moveDir = hum.MoveDirection
				if moveDir.Magnitude > 0 then
					hum:Move(-moveDir, false)
				end
				task.wait()
			end
		end)
	end
end)

createActionButton("Troll", "12. Disco FOV Pulse (Denyut FOV)", function()
	local baseFov = camera.FieldOfView
	task.spawn(function()
		for i = 1, 16 do
			camera.FieldOfView = (i % 2 == 0) and (baseFov + 25) or (baseFov - 20)
			task.wait(0.05)
		end
		camera.FieldOfView = baseFov
	end)
end)

createActionButton("Troll", "13. Sit Prank Loop (Duduk Acak Singkat)", function()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		task.spawn(function()
			for _ = 1, 8 do
				hum.Sit = not hum.Sit
				task.wait(0.18)
			end
			hum.Sit = false
		end)
	end
end)

createToggle("Misc", "1. Anti AFK Kick", false, function(state)
	config.AntiAFK = state
end)

player.Idled:Connect(function()
	if config.AntiAFK then
		local vu = game:GetService("VirtualUser")
		vu:Button2Down(Vector2.new(0, 0), camera.CFrame)
		task.wait(1)
		vu:Button2Up(Vector2.new(0, 0), camera.CFrame)
	end
end)

createToggle("Misc", "2. Bunny Hop (Bhop)", false, function(state)
	config.Bhop = state
end)

createToggle("Misc", "3. Auto Respawn Cepat", false, function(state)
	config.AutoRespawn = state
end)

createActionButton("Misc", "4. Rejoin Server Game", function()
	TeleportService:Teleport(game.PlaceId, player)
end)

createActionButton("Misc", "5. Server Hop (Cari Server Lain)", function()
	TeleportService:Teleport(game.PlaceId)
end)

createActionButton("Misc", "6. Reset Character Instan", function()
	if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
		player.Character.Humanoid.Health = 0
	end
end)

createActionButton("Misc", "7. Copy Game JobId ke Clipboard", function()
	if setclipboard then
		setclipboard(game.JobId)
	end
end)

createToggle("Grafik", "1. Low Graphics", false, function(v)
	config.LowGraphics = v
	if v then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.Material = Enum.Material.SmoothPlastic
			end
		end
	end
end)

createToggle("Grafik", "2. No Shadows", false, function(v)
	config.NoShadows = v
	Lighting.GlobalShadows = not v
end)

createToggle("Grafik", "3. FullBright", false, function(v)
	config.FullBright = v
	Lighting.Brightness = v and 2.5 or 1
end)

createToggle("Grafik", "4. No Fog", false, function(v)
	config.NoFog = v
	Lighting.FogEnd = v and 100000 or 1000
end)

createToggle("Grafik", "5. FPS Boost Mode", false, function(v)
	config.FPSBoost = v
	if settings() and settings().Rendering then
		settings().Rendering.QualityLevel = v and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
	end
end)

createToggle("Grafik", "6. Smooth Textures", false, function(v) config.SmoothTextures = v end)
createToggle("Grafik", "7. Disable Particles", false, function(v)
	config.DisableParticles = v
	for _, p in ipairs(workspace:GetDescendants()) do
		if p:IsA("ParticleEmitter") or p:IsA("Trail") then
			p.Enabled = not v
		end
	end
end)
createToggle("Grafik", "8. Disable Decals", false, function(v)
	config.DisableDecals = v
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("Decal") or d:IsA("Texture") then
			d.Transparency = v and 1 or 0
		end
	end
end)
createToggle("Grafik", "9. Lower Water Quality", false, function(v)
	config.LowerWater = v
	local terrain = workspace:FindFirstChildOfClass("Terrain")
	if terrain then
		terrain.WaterWaveSize = v and 0 or 0.15
		terrain.WaterReflectance = v and 0 or 1
	end
end)
createToggle("Grafik", "10. Cap FPS 60", false, function(v)
	config.CapFPS60 = v
	if setfpscap then
		setfpscap(v and 60 or 144)
	end
end)

local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(1, -6, 0, 120)
codeBox.BackgroundColor3 = activeTheme.Item
codeBox.Text = "-- Masukkan kode Luau di sini"
codeBox.TextColor3 = activeTheme.Text
codeBox.TextSize = 11
codeBox.Font = Enum.Font.Code
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.Parent = tabContainers["Executor"]
Instance.new("UICorner", codeBox).CornerRadius = UDim.new(0, 6)

createActionButton("Executor", "Execute Script", function()
	local fn = loadstring and loadstring(codeBox.Text)
	if fn then fn() end
end)

createActionButton("Executor", "Clear Editor", function()
	codeBox.Text = ""
end)

createActionButton("Settings", "Switch Theme (WolfAmber / DarkSlate / LightClean)", function()
	if config.Theme == "WolfAmber" then
		config.Theme = "DarkSlate"
	elseif config.Theme == "DarkSlate" then
		config.Theme = "LightClean"
	else
		config.Theme = "WolfAmber"
	end
	activeTheme = themes[config.Theme]
	mainFrame.BackgroundColor3 = activeTheme.Main
	topBar.BackgroundColor3 = activeTheme.Top
	titleLabel.TextColor3 = activeTheme.Accent
end)

createActionButton("Credits", "Creator: " .. config.CreatorName, function() end)
createActionButton("Credits", "Discord: " .. config.DiscordLink, function()
	if setclipboard then setclipboard(config.DiscordLink) end
end)
createActionButton("Credits", "Website: " .. config.WebsiteLink, function()
	if setclipboard then setclipboard(config.WebsiteLink) end
end)

RunService.RenderStepped:Connect(function()
	if fovCircle then
		fovCircle.Visible = config.ShowFOV
		fovCircle.Position = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
		fovCircle.Radius = config.FOVRadius
	end

	if config.AimbotEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
		local targetPart = getClosestTarget()
		if targetPart then
			camera.CFrame = CFrame.lookAt(camera.CFrame.Position, targetPart.Position)
		end
	end

	if config.Bhop and player.Character then
		local hum = player.Character:FindFirstChildOfClass("Humanoid")
		if hum and hum.FloorMaterial ~= Enum.Material.Air and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			hum.Jump = true
		end
	end
end)

switchTab("Aimbot")

-- =====================================================================
-- WOLF-MENU - ULTIMATE MASTER SUITE V50 (UTUH GABUNGAN)
-- (GABUNGAN SEMUA FITUR V49 + TAB CONFIG, CROSSHAIR CONFIG,
--  MENU BG TRANSPARENCY & NON-TOGGLE REJOIN / SERVER HOP DI MISC)
-- =====================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")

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
	for _, guiName in ipairs({
		"WolfScriptHubMasterUltimateV16",
		"WolfScriptHubMasterUltimateV17",
		"WolfScriptHubMasterUltimateV18",
		"WolfScriptHubMasterUltimateV19",
		"WolfScriptHubMasterUltimateV20",
		"WolfScriptHubMasterUltimateV21",
		"WolfScriptHubMasterUltimateV22",
		"WolfScriptHubMasterUltimateV23",
		"WolfScriptHubMasterUltimateV24",
		"WolfScriptHubMasterUltimateV25",
		"WolfScriptHubMasterUltimateV26",
		"WolfMenuMasterSuiteV27",
		"WolfMenuMasterSuiteV28",
		"WolfMenuMasterSuiteV29",
		"WolfMenuMasterSuiteV30",
		"WolfMenuMasterSuiteV31",
		"WolfMenuMasterSuiteV32",
		"WolfMenuMasterSuiteV33",
		"WolfMenuMasterSuiteV34",
		"WolfMenuMasterSuiteV35",
		"WolfMenuMasterSuiteV36",
		"WolfMenuMasterSuiteV37",
		"WolfMenuMasterSuiteV38",
		"WolfMenuMasterSuiteV39",
		"WolfMenuMasterSuiteV40",
		"WolfMenuMasterSuiteV41",
		"WolfMenuMasterSuiteV42",
		"WolfMenuMasterSuiteV43",
		"WolfMenuMasterSuiteV44",
		"WolfMenuMasterSuiteV45",
		"WolfMenuMasterSuiteV46",
		"WolfMenuMasterSuiteV47",
		"WolfMenuMasterSuiteV48",
		"WolfMenuMasterSuiteV49",
		"WolfMenuMasterSuiteV50"
	}) do
		local oldGui = parentObj:FindFirstChild(guiName)
		if oldGui then
			oldGui:Destroy()
		end
	end
end

-- ================= DAFTAR SCRIPT LOADER AWAL (URL LOADER & LUA) =================
local scriptLoaderItems = {
	{
		Name = "Test Print Console",
		Desc = "Menampilkan pesan uji coba di Output / Console",
		Code = [[
			print("[Wolf-Menu V50] ScriptLoader aktif dan berjalan!")
		]]
	},
	{
		Name = "Reset Karakter Cepat",
		Desc = "Mengatur ulang kesehatan karakter ke 0 (respawn)",
		Code = [[
			local lp = game:GetService("Players").LocalPlayer
			local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum.Health = 0 end
		]]
	},
	{
		Name = "Contoh URL Loader (Isi Link)",
		Desc = "URL Loader (HttpGet) - masukkan link raw script",
		Url = ""
	}
}

-- ================= KONFIGURASI & STATE (SEMUA DEFAULT OFF/AMAN) =================
local defaultMainSize = {W = 746, H = 377}
local defaultOpenPos = {X = 24, Y = 180}
local leftSidebarWidth = 126

local config = {
	-- Tab Combat (Aimbot Player + Aimbot NPC + ESP Player & ESP NPC)
	AimbotEnabled = false,
	NPCAimbotEnabled = false,
	NPCAimPriority = "FOV",
	NPCMaxDistance = 600,
	ShowCircle = false,
	FOVSize = 140,
	Smoothness = 2,
	TargetPart = "Head",
	WallCheck = false,
	VisibilityMode = "Raycast",
	SilentAimAssist = false,
	FOVFilled = false,
	HitboxExpander = false,
	DynamicFOV = false,
	PredictionMode = false,
	TriggerBot = false,
	StickyTarget = false,
	FOVShape = "Circle",

	-- ESP Player
	ESPBoxEnabled = false,
	ESPBoxOutline = false,
	ESPCornerBox = false,
	ESPNameEnabled = false,
	ESPHealthEnabled = false,
	ESPHealthText = false,
	ESPBoxFill = false,
	ESPDistanceEnabled = false,
	ESPSkeletonEnabled = false,
	ESPTracerEnabled = false,
	ESPLookLine = false,
	ESPSnapRing = false,
	ESPVisDot = false,
	ESPChams = false,
	ESPHeadDot = false,
	ESPTeamColor = false,
	TeamCheck = false,
	ESPRadius = 1200,
	ESPShowTool = false,
	ESPShowState = false,
	ESPArrows = false,

	-- ESP NPC
	ESPNPCBox = false,
	ESPNPCBoxOutline = false,
	ESPNPCCornerBox = false,
	ESPNPCName = false,
	ESPNPCHealth = false,
	ESPNPCHealthText = false,
	ESPNPCBoxFill = false,
	ESPNPCDistance = false,
	ESPNPCSkeleton = false,
	ESPNPCTracer = false,
	ESPNPCLookLine = false,
	ESPNPCSnapRing = false,
	ESPNPCVisDot = false,
	ESPNPCChams = false,
	ESPNPCHeadDot = false,
	ESPNPCShowState = false,
	ESPNPCArrows = false,

	-- Pengaturan Config (ESP Setting, FOV Color, & Parameter Konfigurasi)
	ESPColor = "NeonBlue",
	ESPBoxStroke = 1.5,
	ESPFillAlpha = 0.5,
	TracerOrigin = "Bottom",
	TracerThickness = 2,
	TracerOutline = false,
	ESPTracerMaxDist = 1200,
	LookLineLength = 8,
	ESPTextSize = 11,
	ESPTextOutline = false,
	ShowESPCount = false,

	-- Tab Tools (Spectate & Crosshair)
	SpectateEnabled = false,
	SpectateTargetName = "None",
	Crosshair = false,
	CrosshairShape = "Cross",
	CrosshairSize = 24,
	CrosshairThickness = 2,
	CrosshairRotation = 0,
	CrosshairTransparency = 0,
	CrosshairCenterDot = false,
	CrosshairPreset = "Center",
	CrosshairPosX = 50,
	CrosshairPosY = 50,
	CrosshairColor = "NeonBlue",

	-- Tab Shortcut Button
	ShortcutAimbot = false,
	ShortcutNPCAimbot = false,
	LockShortcutCircle = false,
	ShortcutCircleSize = 52,

	-- Tab Player
	WalkSpeed = 16,
	JumpPower = 50,
	InfiniteJump = false,
	FlyMode = false,
	Noclip = false,
	GodMode = false,
	JumpMultiplier = 1,
	AutoClicker = false,
	SpinCharacter = false,
	SwimAir = false,
	PlatformWalk = false,

	-- Tab Misc
	AntiAFK = false,
	ChatSpam = false,
	Bhop = false,
	InvisibleTool = false,
	AutoInteract = false,
	Freecam = false,
	SpeedHackAnim = false,
	AutoRespawn = false,

	-- Tab Visual
	Fullbright = false,
	NoFog = false,
	PotatoGraphics = false,
	NightMode = false,
	CinematicBlur = false,
	HDRLighting = false,
	FPSBoost = false,
	RemoveShadows = false,
	CustomFOV = false,
	CameraFOVValue = 70,
	RetroFilter = false,
	SunRaysEffect = false,
	ColorGradingBoost = false,
	RemoveTerrainDecals = false,
	ClearSkyMode = false,

	-- Tab Troll
	TrollSpinbot = false,
	TrollFlingAura = false,
	TrollOrbitTarget = false,
	TrollFollowTarget = false,
	TrollFakeLag = false,
	TrollRagdollShake = false,
	TrollTinyCharacter = false,
	TrollGiantCharacter = false,
	TrollHeadlessVisual = false,
	TrollDiscoLight = false,
	TrollScreenShake = false,
	TrollJumpScareFlash = false,
	TrollMoonGravity = false,
	TrollReverseWalk = false,
	TrollAutoSit = false,
	TrollSpamJump = false,

	-- Tab Setting UI & Config
	Theme = "NeonBlue",
	FOVColor = "NeonBlue",
	AimbotFOVStep = 4,
	AutoCloseOnExecute = false,
	FPSCounter = false,
	PingCounter = false,
	Watermark = false,
	RainbowMode = false,
	UIWidth = 746,
	UIHeight = 377,
	HeaderHeight = 42,
	RowPadding = 8,
	BorderWidth = 2,
	CompactMode = false,
	ShowTabIcons = true,
	AutoFocusSearch = false,
	UITransparency = 0,
	MenuBgTransparency = 0,
	CornerRadius = 8,
	TextScale = 12,
	FloatButtonSize = 52,
	ShowFloatButton = true,
	LockMenuDrag = false,
	LockFloatButton = false,
	MenuSnapCenter = false,
	FOVOutline = true,
	FOVThickness = 2,
	SidebarPosition = "Left"
}

local themes = {
	NeonBlue = {
		Bg = Color3.fromRGB(12, 20, 30),
		Header = Color3.fromRGB(18, 32, 48),
		Row = Color3.fromRGB(22, 38, 58),
		Control = Color3.fromRGB(32, 56, 84),
		Border = Color3.fromRGB(0, 220, 255),
		Accent = Color3.fromRGB(0, 220, 255),
		Text = Color3.fromRGB(220, 245, 255),
		SubText = Color3.fromRGB(140, 180, 205)
	},
	Dark = {
		Bg = Color3.fromRGB(15, 17, 26),
		Header = Color3.fromRGB(22, 25, 37),
		Row = Color3.fromRGB(24, 28, 42),
		Control = Color3.fromRGB(42, 48, 66),
		Border = Color3.fromRGB(255, 170, 0),
		Accent = Color3.fromRGB(255, 170, 0),
		Text = Color3.fromRGB(230, 232, 240),
		SubText = Color3.fromRGB(160, 165, 180)
	},
	White = {
		Bg = Color3.fromRGB(240, 242, 245),
		Header = Color3.fromRGB(220, 224, 230),
		Row = Color3.fromRGB(252, 253, 255),
		Control = Color3.fromRGB(226, 230, 236),
		Border = Color3.fromRGB(160, 170, 185),
		Accent = Color3.fromRGB(30, 35, 45),
		Text = Color3.fromRGB(25, 28, 35),
		SubText = Color3.fromRGB(95, 102, 118)
	},
	Purple = { Bg = Color3.fromRGB(20, 15, 28), Header = Color3.fromRGB(30, 22, 42), Row = Color3.fromRGB(36, 27, 50), Control = Color3.fromRGB(54, 40, 75), Border = Color3.fromRGB(170, 0, 255), Accent = Color3.fromRGB(170, 0, 255), Text = Color3.fromRGB(235, 225, 245), SubText = Color3.fromRGB(170, 155, 190) },
	Gold = { Bg = Color3.fromRGB(25, 22, 15), Header = Color3.fromRGB(38, 33, 22), Row = Color3.fromRGB(45, 39, 26), Control = Color3.fromRGB(65, 56, 38), Border = Color3.fromRGB(255, 215, 0), Accent = Color3.fromRGB(255, 215, 0), Text = Color3.fromRGB(245, 240, 220), SubText = Color3.fromRGB(185, 175, 145) },
	Crimson = { Bg = Color3.fromRGB(25, 12, 12), Header = Color3.fromRGB(40, 18, 18), Row = Color3.fromRGB(48, 22, 22), Control = Color3.fromRGB(70, 32, 32), Border = Color3.fromRGB(255, 50, 50), Accent = Color3.fromRGB(255, 50, 50), Text = Color3.fromRGB(245, 225, 225), SubText = Color3.fromRGB(190, 150, 150) },
	Emerald = { Bg = Color3.fromRGB(12, 25, 18), Header = Color3.fromRGB(18, 38, 27), Row = Color3.fromRGB(22, 46, 33), Control = Color3.fromRGB(32, 68, 49), Border = Color3.fromRGB(50, 255, 120), Accent = Color3.fromRGB(50, 255, 120), Text = Color3.fromRGB(225, 250, 235), SubText = Color3.fromRGB(145, 185, 160) }
}

local paletteColors = {
	NeonBlue = Color3.fromRGB(0, 220, 255),
	Blue = Color3.fromRGB(40, 130, 255),
	Red = Color3.fromRGB(255, 65, 65),
	White = Color3.fromRGB(255, 255, 255),
	Orange = Color3.fromRGB(255, 170, 0),
	Cyan = Color3.fromRGB(0, 220, 255),
	Green = Color3.fromRGB(50, 255, 90),
	Yellow = Color3.fromRGB(255, 255, 50),
	Magenta = Color3.fromRGB(255, 0, 255)
}

local activeTheme = themes[config.Theme] or themes.NeonBlue

-- ================= UI UTAMA =================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WolfMenuMasterSuiteV50"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999999
screenGui.Parent = safeParent

local openButton = Instance.new("TextButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, config.FloatButtonSize, 0, config.FloatButtonSize)
openButton.Position = UDim2.new(0, defaultOpenPos.X, 0, defaultOpenPos.Y)
openButton.BackgroundColor3 = activeTheme.Bg
openButton.BorderColor3 = activeTheme.Border
openButton.BorderSizePixel = config.BorderWidth
openButton.Text = "🐺"
openButton.TextColor3 = activeTheme.Accent
openButton.TextSize = 22
openButton.Font = Enum.Font.GothamBold
openButton.Active = true
openButton.Draggable = not config.LockFloatButton
openButton.ZIndex = 45
openButton.Visible = config.ShowFloatButton
openButton.Parent = screenGui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0)
openCorner.Parent = openButton

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Size = UDim2.new(0, config.UIWidth, 0, config.UIHeight)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.BackgroundColor3 = activeTheme.Bg
mainFrame.BackgroundTransparency = config.MenuBgTransparency
mainFrame.BorderColor3 = activeTheme.Border
mainFrame.BorderSizePixel = config.BorderWidth
mainFrame.ZIndex = 20
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Draggable = not config.LockMenuDrag
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, config.CornerRadius)
mainCorner.Parent = mainFrame

local uiScale = Instance.new("UIScale")
uiScale.Name = "ResponsiveUIScale"
uiScale.Scale = 1
uiScale.Parent = mainFrame

local function updateResponsiveScale()
	local cam = getCam()
	if not cam then return end
	local vp = cam.ViewportSize
	local scaleX = (vp.X - 24) / math.max(config.UIWidth, 1)
	local scaleY = (vp.Y - 24) / math.max(config.UIHeight, 1)
	uiScale.Scale = math.clamp(math.min(scaleX, scaleY, 1), 0.45, 1.25)
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, config.HeaderHeight)
header.BackgroundColor3 = activeTheme.Header
header.BackgroundTransparency = config.MenuBgTransparency
header.BorderSizePixel = 0
header.ZIndex = 22
header.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -90, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "WOLF HUB - V50"
titleLabel.TextColor3 = activeTheme.Accent
titleLabel.TextSize = config.TextScale + 1
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 23
titleLabel.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 28, 0, 28)
closeButton.Position = UDim2.new(1, -36, 0.5, -14)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 12
closeButton.Font = Enum.Font.GothamBold
closeButton.ZIndex = 24
closeButton.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeButton

-- ================= SISTEM SHORTCUT BUTTON BULAT =================
local shortcutCircles = {}
local toggleVisualSync = {}

local function isAimbotWallShortcutActive()
	return config.AimbotEnabled and config.WallCheck
end

local function isNPCAimbotWallShortcutActive()
	return config.NPCAimbotEnabled and config.WallCheck
end

local function createShortcutCircle(idKey, displayLabel, posX, posY, getActiveFn, setActiveFn, onSynced)
	local btn = Instance.new("TextButton")
	btn.Name = "ShortcutCircle_" .. idKey
	btn.AnchorPoint = Vector2.new(0.5, 0.5)
	btn.Size = UDim2.new(0, config.ShortcutCircleSize, 0, config.ShortcutCircleSize)
	btn.Position = UDim2.new(0, posX, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(22, 32, 46)
	btn.BorderColor3 = Color3.fromRGB(0, 220, 255)
	btn.BorderSizePixel = 2
	btn.Text = displayLabel
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = math.clamp(math.floor(config.ShortcutCircleSize * 0.19), 8, 13)
	btn.TextWrapped = true
	btn.Font = Enum.Font.GothamBold
	btn.Active = true
	btn.Draggable = not config.LockShortcutCircle
	btn.ZIndex = 40
	btn.Visible = false
	btn.Parent = screenGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = btn

	local function refreshCircleVisual()
		local isOn = getActiveFn()
		btn.Size = UDim2.new(0, config.ShortcutCircleSize, 0, config.ShortcutCircleSize)
		btn.TextSize = math.clamp(math.floor(config.ShortcutCircleSize * 0.19), 8, 13)
		btn.Draggable = not config.LockShortcutCircle
		if isOn then
			btn.BackgroundColor3 = Color3.fromRGB(35, 195, 85)
			btn.BorderColor3 = Color3.fromRGB(150, 255, 180)
			btn.TextColor3 = Color3.fromRGB(10, 20, 12)
		else
			btn.BackgroundColor3 = Color3.fromRGB(22, 32, 46)
			btn.BorderColor3 = activeTheme.Border
			btn.TextColor3 = Color3.fromRGB(225, 240, 255)
		end
	end

	btn.MouseButton1Click:Connect(function()
		local nextState = not getActiveFn()
		setActiveFn(nextState)
		refreshCircleVisual()
		if onSynced then
			onSynced()
		end
		if toggleVisualSync["WallCheck"] then
			toggleVisualSync["WallCheck"](config.WallCheck)
		end
	end)

	shortcutCircles[idKey] = {
		Button = btn,
		Refresh = refreshCircleVisual
	}
	return btn
end

createShortcutCircle("AimbotWall", "Aimbot\n+ Wall", 115, 210, isAimbotWallShortcutActive, function(v)
	config.AimbotEnabled = v
	config.WallCheck = v
end, function()
	if toggleVisualSync["Aimbot"] then
		toggleVisualSync["Aimbot"](config.AimbotEnabled)
	end
end)

createShortcutCircle("NPCAimbotWall", "NPC Aim\n+ Wall", 185, 210, isNPCAimbotWallShortcutActive, function(v)
	config.NPCAimbotEnabled = v
	config.WallCheck = v
end, function()
	if toggleVisualSync["NPCAimbot"] then
		toggleVisualSync["NPCAimbot"](config.NPCAimbotEnabled)
	end
end)

local function syncShortcutCircles()
	local aimWallCircle = shortcutCircles["AimbotWall"]
	if aimWallCircle then
		aimWallCircle.Button.Visible = config.ShortcutAimbot
		aimWallCircle.Refresh()
	end
	local npcAimWallCircle = shortcutCircles["NPCAimbotWall"]
	if npcAimWallCircle then
		npcAimWallCircle.Button.Visible = config.ShortcutNPCAimbot
		npcAimWallCircle.Refresh()
	end
end

-- ================= SISTEM 14 BENTUK CROSSHAIR =================
local crosshairRoot = Instance.new("Frame")
crosshairRoot.Name = "CrosshairOverlay"
crosshairRoot.AnchorPoint = Vector2.new(0.5, 0.5)
crosshairRoot.Position = UDim2.new(0.5, 0, 0.5, 0)
crosshairRoot.Size = UDim2.new(0, 24, 0, 24)
crosshairRoot.BackgroundTransparency = 1
crosshairRoot.BorderSizePixel = 0
crosshairRoot.ZIndex = 35
crosshairRoot.Visible = config.Crosshair
crosshairRoot.Parent = screenGui

local chLineH = Instance.new("Frame")
chLineH.AnchorPoint = Vector2.new(0.5, 0.5)
chLineH.Position = UDim2.new(0.5, 0, 0.5, 0)
chLineH.BorderSizePixel = 0
chLineH.ZIndex = 36
chLineH.Parent = crosshairRoot

local chLineV = Instance.new("Frame")
chLineV.AnchorPoint = Vector2.new(0.5, 0.5)
chLineV.Position = UDim2.new(0.5, 0, 0.5, 0)
chLineV.BorderSizePixel = 0
chLineV.ZIndex = 36
chLineV.Parent = crosshairRoot

local chGapLeft = Instance.new("Frame")
chGapLeft.AnchorPoint = Vector2.new(1, 0.5)
chGapLeft.BorderSizePixel = 0
chGapLeft.ZIndex = 36
chGapLeft.Parent = crosshairRoot

local chGapRight = Instance.new("Frame")
chGapRight.AnchorPoint = Vector2.new(0, 0.5)
chGapRight.BorderSizePixel = 0
chGapRight.ZIndex = 36
chGapRight.Parent = crosshairRoot

local chGapTop = Instance.new("Frame")
chGapTop.AnchorPoint = Vector2.new(0.5, 1)
chGapTop.BorderSizePixel = 0
chGapTop.ZIndex = 36
chGapTop.Parent = crosshairRoot

local chGapBottom = Instance.new("Frame")
chGapBottom.AnchorPoint = Vector2.new(0.5, 0)
chGapBottom.BorderSizePixel = 0
chGapBottom.ZIndex = 36
chGapBottom.Parent = crosshairRoot

local chDot = Instance.new("Frame")
chDot.AnchorPoint = Vector2.new(0.5, 0.5)
chDot.Position = UDim2.new(0.5, 0, 0.5, 0)
chDot.BorderSizePixel = 0
chDot.ZIndex = 37
chDot.Parent = crosshairRoot
local chDotCorner = Instance.new("UICorner")
chDotCorner.CornerRadius = UDim.new(1, 0)
chDotCorner.Parent = chDot

local chCenterDot = Instance.new("Frame")
chCenterDot.Name = "CrosshairCenterDot"
chCenterDot.AnchorPoint = Vector2.new(0.5, 0.5)
chCenterDot.Position = UDim2.new(0.5, 0, 0.5, 0)
chCenterDot.BorderSizePixel = 0
chCenterDot.ZIndex = 38
chCenterDot.Visible = false
chCenterDot.Parent = crosshairRoot
local chCenterDotCorner = Instance.new("UICorner")
chCenterDotCorner.CornerRadius = UDim.new(1, 0)
chCenterDotCorner.Parent = chCenterDot

local chRing = Instance.new("Frame")
chRing.AnchorPoint = Vector2.new(0.5, 0.5)
chRing.Position = UDim2.new(0.5, 0, 0.5, 0)
chRing.Size = UDim2.new(1, 0, 1, 0)
chRing.BackgroundTransparency = 1
chRing.BorderSizePixel = 0
chRing.ZIndex = 35
chRing.Parent = crosshairRoot
local chRingCorner = Instance.new("UICorner")
chRingCorner.CornerRadius = UDim.new(1, 0)
chRingCorner.Parent = chRing
local chRingStroke = Instance.new("UIStroke")
chRingStroke.Thickness = 2
chRingStroke.Parent = chRing

local chBox = Instance.new("Frame")
chBox.AnchorPoint = Vector2.new(0.5, 0.5)
chBox.Position = UDim2.new(0.5, 0, 0.5, 0)
chBox.BackgroundTransparency = 1
chBox.BorderSizePixel = 0
chBox.ZIndex = 35
chBox.Parent = crosshairRoot
local chBoxStroke = Instance.new("UIStroke")
chBoxStroke.Thickness = 2
chBoxStroke.Parent = chBox

local chDiagA = Instance.new("Frame")
chDiagA.AnchorPoint = Vector2.new(0.5, 0.5)
chDiagA.Position = UDim2.new(0.5, 0, 0.5, 0)
chDiagA.Rotation = 45
chDiagA.BorderSizePixel = 0
chDiagA.ZIndex = 36
chDiagA.Parent = crosshairRoot

local chDiagB = Instance.new("Frame")
chDiagB.AnchorPoint = Vector2.new(0.5, 0.5)
chDiagB.Position = UDim2.new(0.5, 0, 0.5, 0)
chDiagB.Rotation = -45
chDiagB.BorderSizePixel = 0
chDiagB.ZIndex = 36
chDiagB.Parent = crosshairRoot

local chBrLeft = Instance.new("Frame")
chBrLeft.AnchorPoint = Vector2.new(0, 0.5)
chBrLeft.BorderSizePixel = 0
chBrLeft.ZIndex = 36
chBrLeft.Parent = crosshairRoot

local chBrRight = Instance.new("Frame")
chBrRight.AnchorPoint = Vector2.new(1, 0.5)
chBrRight.BorderSizePixel = 0
chBrRight.ZIndex = 36
chBrRight.Parent = crosshairRoot

local allCrosshairParts = {
	chLineH, chLineV, chGapLeft, chGapRight, chGapTop, chGapBottom,
	chDot, chRing, chBox, chDiagA, chDiagB, chBrLeft, chBrRight
}

local function hideAllCrosshairParts()
	for _, p in ipairs(allCrosshairParts) do
		p.Visible = false
	end
end

local function updateCrosshairVisual()
	crosshairRoot.Visible = config.Crosshair
	if not config.Crosshair then
		chCenterDot.Visible = false
		return
	end

	local sizePx = math.clamp(config.CrosshairSize, 10, 80)
	local thick = math.clamp(config.CrosshairThickness, 1, 8)
	local transp = math.clamp(config.CrosshairTransparency, 0, 0.85)
	local posXScale = math.clamp(config.CrosshairPosX / 100, 0, 1)
	local posYScale = math.clamp(config.CrosshairPosY / 100, 0, 1)

	local col = paletteColors[config.CrosshairColor] or paletteColors.NeonBlue
	if config.RainbowMode then
		col = Color3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1)
	end

	crosshairRoot.Size = UDim2.new(0, sizePx, 0, sizePx)
	crosshairRoot.Position = UDim2.new(posXScale, 0, posYScale, 0)
	crosshairRoot.Rotation = config.CrosshairRotation

	hideAllCrosshairParts()
	local shape = config.CrosshairShape

	if shape == "Cross" then
		chLineH.Size = UDim2.new(1, 0, 0, thick)
		chLineH.Position = UDim2.new(0.5, 0, 0.5, 0)
		chLineH.BackgroundColor3 = col
		chLineH.BackgroundTransparency = transp
		chLineH.Visible = true
		chLineV.Size = UDim2.new(0, thick, 1, 0)
		chLineV.Position = UDim2.new(0.5, 0, 0.5, 0)
		chLineV.BackgroundColor3 = col
		chLineV.BackgroundTransparency = transp
		chLineV.Visible = true
	elseif shape == "Dot" then
		local dotSz = math.clamp(math.floor(sizePx * 0.28 + thick * 0.5), 4, 20)
		chDot.Size = UDim2.new(0, dotSz, 0, dotSz)
		chDot.BackgroundColor3 = col
		chDot.BackgroundTransparency = transp
		chDot.Visible = true
	elseif shape == "PlusGap" then
		local gapHalf = math.max(3, math.floor(sizePx * 0.16))
		local armLen = math.max(3, math.floor(sizePx * 0.5) - gapHalf)
		chGapLeft.Size = UDim2.new(0, armLen, 0, thick)
		chGapLeft.Position = UDim2.new(0.5, -gapHalf, 0.5, 0)
		chGapLeft.BackgroundColor3 = col
		chGapLeft.BackgroundTransparency = transp
		chGapLeft.Visible = true
		chGapRight.Size = UDim2.new(0, armLen, 0, thick)
		chGapRight.Position = UDim2.new(0.5, gapHalf, 0.5, 0)
		chGapRight.BackgroundColor3 = col
		chGapRight.BackgroundTransparency = transp
		chGapRight.Visible = true
		chGapTop.Size = UDim2.new(0, thick, 0, armLen)
		chGapTop.Position = UDim2.new(0.5, 0, 0.5, -gapHalf)
		chGapTop.BackgroundColor3 = col
		chGapTop.BackgroundTransparency = transp
		chGapTop.Visible = true
		chGapBottom.Size = UDim2.new(0, thick, 0, armLen)
		chGapBottom.Position = UDim2.new(0.5, 0, 0.5, gapHalf)
		chGapBottom.BackgroundColor3 = col
		chGapBottom.BackgroundTransparency = transp
		chGapBottom.Visible = true
	elseif shape == "Circle" then
		chRingStroke.Thickness = thick
		chRingStroke.Color = col
		chRingStroke.Transparency = transp
		chRing.Visible = true
	elseif shape == "CircleDot" then
		chRingStroke.Thickness = thick
		chRingStroke.Color = col
		chRingStroke.Transparency = transp
		chRing.Visible = true
		local dotSz = math.clamp(math.floor(sizePx * 0.2 + thick * 0.4), 3, 14)
		chDot.Size = UDim2.new(0, dotSz, 0, dotSz)
		chDot.BackgroundColor3 = col
		chDot.BackgroundTransparency = transp
		chDot.Visible = true
	elseif shape == "Square" then
		local sqSz = math.floor(sizePx * 0.85)
		chBox.Size = UDim2.new(0, sqSz, 0, sqSz)
		chBox.Rotation = 0
		chBoxStroke.Thickness = thick
		chBoxStroke.Color = col
		chBoxStroke.Transparency = transp
		chBox.Visible = true
	elseif shape == "Diamond" then
		local dmSz = math.floor(sizePx * 0.72)
		chBox.Size = UDim2.new(0, dmSz, 0, dmSz)
		chBox.Rotation = 45
		chBoxStroke.Thickness = thick
		chBoxStroke.Color = col
		chBoxStroke.Transparency = transp
		chBox.Visible = true
	elseif shape == "XShape" then
		local diagLen = math.floor(sizePx * 0.95)
		chDiagA.Size = UDim2.new(0, diagLen, 0, thick)
		chDiagA.BackgroundColor3 = col
		chDiagA.BackgroundTransparency = transp
		chDiagA.Visible = true
		chDiagB.Size = UDim2.new(0, diagLen, 0, thick)
		chDiagB.BackgroundColor3 = col
		chDiagB.BackgroundTransparency = transp
		chDiagB.Visible = true
	elseif shape == "TShape" then
		chLineH.Size = UDim2.new(1, 0, 0, thick)
		chLineH.Position = UDim2.new(0.5, 0, 0.25, 0)
		chLineH.BackgroundColor3 = col
		chLineH.BackgroundTransparency = transp
		chLineH.Visible = true
		chGapBottom.Size = UDim2.new(0, thick, 0, math.floor(sizePx * 0.75))
		chGapBottom.Position = UDim2.new(0.5, 0, 0.25, 0)
		chGapBottom.BackgroundColor3 = col
		chGapBottom.BackgroundTransparency = transp
		chGapBottom.Visible = true
	elseif shape == "Brackets" then
		local capW = math.max(thick + 1, math.floor(sizePx * 0.22))
		chBrLeft.Size = UDim2.new(0, capW, 1, 0)
		chBrLeft.Position = UDim2.new(0, 0, 0.5, 0)
		chBrLeft.BackgroundColor3 = col
		chBrLeft.BackgroundTransparency = transp
		chBrLeft.Visible = true
		chBrRight.Size = UDim2.new(0, capW, 1, 0)
		chBrRight.Position = UDim2.new(1, 0, 0.5, 0)
		chBrRight.BackgroundColor3 = col
		chBrRight.BackgroundTransparency = transp
		chBrRight.Visible = true
	elseif shape == "TargetScope" then
		chRingStroke.Thickness = thick
		chRingStroke.Color = col
		chRingStroke.Transparency = transp
		chRing.Visible = true
		local arm = math.max(4, math.floor(sizePx * 0.25))
		chGapLeft.Size = UDim2.new(0, arm, 0, thick)
		chGapLeft.Position = UDim2.new(0, 0, 0.5, 0)
		chGapLeft.BackgroundColor3 = col
		chGapLeft.BackgroundTransparency = transp
		chGapLeft.Visible = true
		chGapRight.Size = UDim2.new(0, arm, 0, thick)
		chGapRight.Position = UDim2.new(1, -arm, 0.5, 0)
		chGapRight.BackgroundColor3 = col
		chGapRight.BackgroundTransparency = transp
		chGapRight.Visible = true
		chGapTop.Size = UDim2.new(0, thick, 0, arm)
		chGapTop.Position = UDim2.new(0.5, 0, 0, 0)
		chGapTop.BackgroundColor3 = col
		chGapTop.BackgroundTransparency = transp
		chGapTop.Visible = true
		chGapBottom.Size = UDim2.new(0, thick, 0, arm)
		chGapBottom.Position = UDim2.new(0.5, 0, 1, -arm)
		chGapBottom.BackgroundColor3 = col
		chGapBottom.BackgroundTransparency = transp
		chGapBottom.Visible = true
	elseif shape == "CrossCircle" then
		chRingStroke.Thickness = thick
		chRingStroke.Color = col
		chRingStroke.Transparency = transp
		chRing.Visible = true
		chLineH.Size = UDim2.new(1, 0, 0, thick)
		chLineH.Position = UDim2.new(0.5, 0, 0.5, 0)
		chLineH.BackgroundColor3 = col
		chLineH.BackgroundTransparency = transp
		chLineH.Visible = true
		chLineV.Size = UDim2.new(0, thick, 1, 0)
		chLineV.Position = UDim2.new(0.5, 0, 0.5, 0)
		chLineV.BackgroundColor3 = col
		chLineV.BackgroundTransparency = transp
		chLineV.Visible = true
	elseif shape == "HexRing" then
		chRingStroke.Thickness = thick
		chRingStroke.Color = col
		chRingStroke.Transparency = transp
		chRing.Visible = true
		local dotSz = math.clamp(math.floor(sizePx * 0.22 + thick * 0.4), 4, 16)
		chDot.Size = UDim2.new(0, dotSz, 0, dotSz)
		chDot.BackgroundColor3 = col
		chDot.BackgroundTransparency = transp
		chDot.Visible = true
		local diagLen = math.max(6, math.floor(sizePx * 0.32))
		chDiagA.Size = UDim2.new(0, diagLen, 0, thick)
		chDiagA.BackgroundColor3 = col
		chDiagA.BackgroundTransparency = transp
		chDiagA.Visible = true
		chDiagB.Size = UDim2.new(0, diagLen, 0, thick)
		chDiagB.BackgroundColor3 = col
		chDiagB.BackgroundTransparency = transp
		chDiagB.Visible = true
	elseif shape == "CrossDotGap" then
		local gapHalf = math.max(4, math.floor(sizePx * 0.18))
		local armLen = math.max(3, math.floor(sizePx * 0.5) - gapHalf)
		chGapLeft.Size = UDim2.new(0, armLen, 0, thick)
		chGapLeft.Position = UDim2.new(0.5, -gapHalf, 0.5, 0)
		chGapLeft.BackgroundColor3 = col
		chGapLeft.BackgroundTransparency = transp
		chGapLeft.Visible = true
		chGapRight.Size = UDim2.new(0, armLen, 0, thick)
		chGapRight.Position = UDim2.new(0.5, gapHalf, 0.5, 0)
		chGapRight.BackgroundColor3 = col
		chGapRight.BackgroundTransparency = transp
		chGapRight.Visible = true
		chGapTop.Size = UDim2.new(0, thick, 0, armLen)
		chGapTop.Position = UDim2.new(0.5, 0, 0.5, -gapHalf)
		chGapTop.BackgroundColor3 = col
		chGapTop.BackgroundTransparency = transp
		chGapTop.Visible = true
		chGapBottom.Size = UDim2.new(0, thick, 0, armLen)
		chGapBottom.Position = UDim2.new(0.5, 0, 0.5, gapHalf)
		chGapBottom.BackgroundColor3 = col
		chGapBottom.BackgroundTransparency = transp
		chGapBottom.Visible = true
		local dotSz = math.clamp(math.floor(sizePx * 0.14 + thick * 0.4), 3, 12)
		chDot.Size = UDim2.new(0, dotSz, 0, dotSz)
		chDot.BackgroundColor3 = col
		chDot.BackgroundTransparency = transp
		chDot.Visible = true
	end

	if config.CrosshairCenterDot then
		local cDotSz = math.clamp(thick + 2, 3, 12)
		chCenterDot.Size = UDim2.new(0, cDotSz, 0, cDotSz)
		chCenterDot.BackgroundColor3 = col
		chCenterDot.BackgroundTransparency = transp
		chCenterDot.Visible = true
	else
		chCenterDot.Visible = false
	end
end

local flashOverlay = Instance.new("Frame")
flashOverlay.Name = "TrollFlashOverlay"
flashOverlay.Size = UDim2.new(1, 0, 1, 0)
flashOverlay.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
flashOverlay.BackgroundTransparency = 0.65
flashOverlay.BorderSizePixel = 0
flashOverlay.ZIndex = 50
flashOverlay.Visible = false
flashOverlay.Parent = screenGui

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Name = "FPSCounterLabel"
fpsLabel.Size = UDim2.new(0, 110, 0, 22)
fpsLabel.Position = UDim2.new(1, -120, 0, 10)
fpsLabel.BackgroundColor3 = Color3.fromRGB(15, 25, 38)
fpsLabel.BackgroundTransparency = 0.35
fpsLabel.Text = "FPS: 60"
fpsLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
fpsLabel.TextSize = 12
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.Visible = config.FPSCounter
fpsLabel.Parent = screenGui

local fpsCorner = Instance.new("UICorner")
fpsCorner.CornerRadius = UDim.new(0, 5)
fpsCorner.Parent = fpsLabel

local pingLabel = Instance.new("TextLabel")
pingLabel.Name = "PingCounterLabel"
pingLabel.Size = UDim2.new(0, 110, 0, 22)
pingLabel.Position = UDim2.new(1, -120, 0, 36)
pingLabel.BackgroundColor3 = Color3.fromRGB(15, 25, 38)
pingLabel.BackgroundTransparency = 0.35
pingLabel.Text = "Ping: 0 ms"
pingLabel.TextColor3 = Color3.fromRGB(50, 255, 130)
pingLabel.TextSize = 12
pingLabel.Font = Enum.Font.GothamBold
pingLabel.Visible = config.PingCounter
pingLabel.Parent = screenGui

local pingCorner = Instance.new("UICorner")
pingCorner.CornerRadius = UDim.new(0, 5)
pingCorner.Parent = pingLabel

local espCountLabel = Instance.new("TextLabel")
espCountLabel.Name = "ESPCountLabel"
espCountLabel.Size = UDim2.new(0, 175, 0, 22)
espCountLabel.Position = UDim2.new(1, -185, 0, 62)
espCountLabel.BackgroundColor3 = Color3.fromRGB(15, 25, 38)
espCountLabel.BackgroundTransparency = 0.35
espCountLabel.Text = "ESP: 0 Plr | 0 NPC"
espCountLabel.TextColor3 = Color3.fromRGB(255, 200, 60)
espCountLabel.TextSize = 11
espCountLabel.Font = Enum.Font.GothamBold
espCountLabel.Visible = config.ShowESPCount
espCountLabel.Parent = screenGui

local espCountCorner = Instance.new("UICorner")
espCountCorner.CornerRadius = UDim.new(0, 5)
espCountCorner.Parent = espCountLabel

local watermarkLabel = Instance.new("TextLabel")
watermarkLabel.Name = "WatermarkLabel"
watermarkLabel.Size = UDim2.new(0, 220, 0, 22)
watermarkLabel.Position = UDim2.new(0, 12, 1, -32)
watermarkLabel.BackgroundColor3 = Color3.fromRGB(15, 25, 38)
watermarkLabel.BackgroundTransparency = 0.35
watermarkLabel.Text = "WOLF-MENU V50 | SUITE"
watermarkLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
watermarkLabel.TextSize = 11
watermarkLabel.Font = Enum.Font.GothamBold
watermarkLabel.Visible = config.Watermark
watermarkLabel.Parent = screenGui

local wmCorner = Instance.new("UICorner")
wmCorner.CornerRadius = UDim.new(0, 5)
wmCorner.Parent = watermarkLabel

local platformPart = Instance.new("Part")
platformPart.Name = "WolfMenuPlatformWalk"
platformPart.Size = Vector3.new(8, 1, 8)
platformPart.Anchored = true
platformPart.CanCollide = true
platformPart.Transparency = 0.7
platformPart.Material = Enum.Material.Neon
platformPart.Color = Color3.fromRGB(0, 220, 255)
platformPart.Parent = nil

-- ================= SIDEBAR TAB & CONTAINERS =================
local tabBar = Instance.new("ScrollingFrame")
tabBar.Name = "TabSidebar"
tabBar.Size = UDim2.new(0, leftSidebarWidth, 1, -(config.HeaderHeight + 14))
tabBar.Position = UDim2.new(0, 8, 0, config.HeaderHeight + 6)
tabBar.BackgroundColor3 = activeTheme.Header
tabBar.BackgroundTransparency = config.MenuBgTransparency
tabBar.BorderSizePixel = 0
tabBar.CanvasSize = UDim2.new(0, 0, 0, 520)
tabBar.ScrollBarThickness = 3
tabBar.ZIndex = 22
tabBar.Parent = mainFrame

local tabBarCorner = Instance.new("UICorner")
tabBarCorner.CornerRadius = UDim.new(0, 6)
tabBarCorner.Parent = tabBar

local tabPad = Instance.new("UIPadding")
tabPad.PaddingTop = UDim.new(0, 6)
tabPad.PaddingBottom = UDim.new(0, 6)
tabPad.PaddingLeft = UDim.new(0, 6)
tabPad.PaddingRight = UDim.new(0, 6)
tabPad.Parent = tabBar

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Vertical
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = tabBar

local tabDefs = {
	{Name = "Info", Icon = "ℹ️"},
	{Name = "Combat", Icon = "⚔️"},
	{Name = "Player", Icon = "🏃"},
	{Name = "Misc", Icon = "⚙️"},
	{Name = "Visual", Icon = "🎨"},
	{Name = "Troll", Icon = "🎭"},
	{Name = "Tools", Icon = "🛠️"},
	{Name = "Config", Icon = "🧩"},
	{Name = "Setting", Icon = "🎛️"},
	{Name = "Scripts", Icon = "📜"},
	{Name = "Shortcut", Icon = "🔘"},
	{Name = "Credits", Icon = "⭐"}
}

local tabContainers = {}
local tabLayouts = {}
local tabButtons = {}
local rowFrames = {}
local rowLabels = {}
local rowCorners = {}
local activeTabName = "Info"
local directUrlBoxRef = nil

local function refreshTabCanvasSize(tabName)
	local scroller = tabContainers[tabName]
	local layout = tabLayouts[tabName]
	if not scroller or not layout then return end
	local contentHeight = layout.AbsoluteContentSize.Y + 24
	scroller.CanvasSize = UDim2.new(0, 0, 0, math.max(contentHeight, 260))
end

local function refreshAllTabCanvasSizes()
	for name in pairs(tabContainers) do
		refreshTabCanvasSize(name)
	end
end

local function applyAllUISettings()
	local th = themes[config.Theme] or themes.NeonBlue
	activeTheme = th
	leftSidebarWidth = math.clamp(leftSidebarWidth, 105, 175)
	local isRightSidebar = (config.SidebarPosition == "Right")
	local menuBgTransp = math.clamp(config.MenuBgTransparency or 0, 0, 0.9)

	mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mainFrame.Size = UDim2.new(0, config.UIWidth, 0, config.UIHeight)
	if config.MenuSnapCenter then
		mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	end
	mainFrame.BackgroundColor3 = th.Bg
	mainFrame.BackgroundTransparency = menuBgTransp
	mainFrame.BorderColor3 = th.Border
	mainFrame.BorderSizePixel = config.BorderWidth
	mainFrame.Draggable = not config.LockMenuDrag
	updateResponsiveScale()

	mainCorner.CornerRadius = UDim.new(0, config.CornerRadius)
	tabBarCorner.CornerRadius = UDim.new(0, math.max(2, config.CornerRadius - 2))

	header.Size = UDim2.new(1, 0, 0, config.HeaderHeight)
	header.BackgroundColor3 = th.Header
	header.BackgroundTransparency = menuBgTransp
	titleLabel.TextColor3 = th.Accent
	titleLabel.TextSize = config.TextScale + 1

	tabBar.Size = UDim2.new(0, leftSidebarWidth, 1, -(config.HeaderHeight + 14))
	if isRightSidebar then
		tabBar.Position = UDim2.new(1, -(leftSidebarWidth + 8), 0, config.HeaderHeight + 6)
	else
		tabBar.Position = UDim2.new(0, 8, 0, config.HeaderHeight + 6)
	end
	tabBar.BackgroundColor3 = th.Header
	tabBar.BackgroundTransparency = math.clamp(menuBgTransp + 0.05, 0, 0.95)

	openButton.Size = UDim2.new(0, config.FloatButtonSize, 0, config.FloatButtonSize)
	openButton.Visible = config.ShowFloatButton
	openButton.Draggable = not config.LockFloatButton
	openButton.BackgroundColor3 = th.Bg
	openButton.BorderColor3 = th.Border
	openButton.BorderSizePixel = config.BorderWidth
	openButton.TextColor3 = th.Accent

	for _, tDef in ipairs(tabDefs) do
		local btnName = tDef.Name
		local btn = tabButtons[btnName]
		if btn then
			local isSelected = (btnName == activeTabName)
			btn.BackgroundColor3 = th.Control
			btn.BackgroundTransparency = isSelected and math.clamp(config.UITransparency, 0, 0.85) or math.clamp(config.UITransparency + 0.45, 0, 0.95)
			btn.TextColor3 = isSelected and th.Accent or th.SubText
			btn.TextSize = math.max(10, config.TextScale - 1)
			btn.Text = config.ShowTabIcons and (tDef.Icon .. " " .. btnName) or btnName
		end
	end

	for name, scroller in pairs(tabContainers) do
		scroller.Size = UDim2.new(1, -(leftSidebarWidth + 22), 1, -(config.HeaderHeight + 14))
		if isRightSidebar then
			scroller.Position = UDim2.new(0, 14, 0, config.HeaderHeight + 6)
		else
			scroller.Position = UDim2.new(0, leftSidebarWidth + 14, 0, config.HeaderHeight + 6)
		end
		scroller.Visible = (name == activeTabName)
	end

	for _, layout in pairs(tabLayouts) do
		layout.Padding = UDim.new(0, config.RowPadding)
	end

	for _, r in ipairs(rowFrames) do
		r.BackgroundColor3 = th.Row
		r.BackgroundTransparency = config.UITransparency
		if r:GetAttribute("IsToggleOrSelectorRow") then
			r.Size = UDim2.new(1, -6, 0, config.CompactMode and 30 or 38)
		end
	end

	for _, c in ipairs(rowCorners) do
		c.CornerRadius = UDim.new(0, math.max(2, config.CornerRadius - 2))
	end

	for _, l in ipairs(rowLabels) do
		l.TextColor3 = th.Text
		l.TextSize = config.TextScale
	end

	updateCrosshairVisual()
	fpsLabel.Visible = config.FPSCounter
	pingLabel.Visible = config.PingCounter
	espCountLabel.Visible = config.ShowESPCount
	watermarkLabel.Visible = config.Watermark
	refreshAllTabCanvasSizes()
	syncShortcutCircles()
end

for i, tDef in ipairs(tabDefs) do
	local name = tDef.Name
	local tabBtn = Instance.new("TextButton")
	tabBtn.Name = name .. "TabBtn"
	tabBtn.Size = UDim2.new(1, 0, 0, 34)
	tabBtn.BackgroundColor3 = activeTheme.Control
	tabBtn.BackgroundTransparency = (i == 1) and 0 or 0.45
	tabBtn.Text = config.ShowTabIcons and (tDef.Icon .. " " .. name) or name
	tabBtn.TextColor3 = (i == 1) and activeTheme.Accent or activeTheme.SubText
	tabBtn.TextSize = 11
	tabBtn.Font = Enum.Font.GothamBold
	tabBtn.ZIndex = 23
	tabBtn.Parent = tabBar

	local tCorner = Instance.new("UICorner")
	tCorner.CornerRadius = UDim.new(0, 5)
	tCorner.Parent = tabBtn

	local scroller = Instance.new("ScrollingFrame")
	scroller.Name = name .. "Container"
	scroller.Size = UDim2.new(1, -(leftSidebarWidth + 22), 1, -(config.HeaderHeight + 14))
	scroller.Position = UDim2.new(0, leftSidebarWidth + 14, 0, config.HeaderHeight + 6)
	scroller.BackgroundTransparency = 1
	scroller.BorderSizePixel = 0
	scroller.CanvasSize = UDim2.new(0, 0, 0, 300)
	scroller.ScrollBarThickness = 4
	scroller.ZIndex = 22
	scroller.Visible = (i == 1)
	scroller.Parent = mainFrame

	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, config.RowPadding)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = scroller

	listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		refreshTabCanvasSize(name)
	end)

	tabContainers[name] = scroller
	tabLayouts[name] = listLayout
	tabButtons[name] = tabBtn

	tabBtn.MouseButton1Click:Connect(function()
		activeTabName = name
		for _, c in pairs(tabContainers) do
			c.Visible = false
		end
		scroller.Visible = true
		applyAllUISettings()
		if name == "Scripts" and config.AutoFocusSearch and directUrlBoxRef then
			pcall(function()
				directUrlBoxRef:CaptureFocus()
			end)
		end
	end)
end

-- ================= HELPER UI BUILDER =================
local function createSectionHeader(tabName, titleText)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return end

	local secRow = Instance.new("Frame")
	secRow.Size = UDim2.new(1, -6, 0, 26)
	secRow.BackgroundColor3 = activeTheme.Header
	secRow.BorderSizePixel = 0
	secRow.ZIndex = 23
	secRow.Parent = parentContainer
	table.insert(rowFrames, secRow)

	local sCorner = Instance.new("UICorner")
	sCorner.CornerRadius = UDim.new(0, 5)
	sCorner.Parent = secRow
	table.insert(rowCorners, sCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -16, 1, 0)
	lbl.Position = UDim2.new(0, 10, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = titleText
	lbl.TextColor3 = activeTheme.Accent
	lbl.TextSize = math.max(10, config.TextScale - 1)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 24
	lbl.Parent = secRow
	refreshTabCanvasSize(tabName)
end

local function createInfoRow(tabName, defaultText)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return nil end

	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 36)
	row.BackgroundColor3 = activeTheme.Row
	row.BorderSizePixel = 0
	row.ZIndex = 23
	row.Parent = parentContainer
	table.insert(rowFrames, row)

	local rCorner = Instance.new("UICorner")
	rCorner.CornerRadius = UDim.new(0, 6)
	rCorner.Parent = row
	table.insert(rowCorners, rCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -24, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = defaultText
	lbl.TextColor3 = activeTheme.Text
	lbl.TextSize = config.TextScale
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd
	lbl.ZIndex = 24
	lbl.Parent = row
	table.insert(rowLabels, lbl)

	refreshTabCanvasSize(tabName)
	return lbl
end

local function createToggle(tabName, name, defaultState, callback, syncKey)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return end

	local row = Instance.new("Frame")
	row:SetAttribute("IsToggleOrSelectorRow", true)
	row.Size = UDim2.new(1, -6, 0, config.CompactMode and 30 or 38)
	row.BackgroundColor3 = activeTheme.Row
	row.BorderSizePixel = 0
	row.ZIndex = 23
	row.Parent = parentContainer
	table.insert(rowFrames, row)

	local rCorner = Instance.new("UICorner")
	rCorner.CornerRadius = UDim.new(0, 6)
	rCorner.Parent = row
	table.insert(rowCorners, rCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.72, 0, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = name
	lbl.TextColor3 = activeTheme.Text
	lbl.TextSize = config.TextScale
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 24
	lbl.Parent = row
	table.insert(rowLabels, lbl)

	local state = defaultState
	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Size = UDim2.new(0, 64, 0, 24)
	toggleBtn.Position = UDim2.new(1, -74, 0.5, -12)
	toggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 175, 90) or Color3.fromRGB(115, 122, 138)
	toggleBtn.Text = state and "ON" or "OFF"
	toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	toggleBtn.TextSize = 11
	toggleBtn.Font = Enum.Font.GothamBold
	toggleBtn.ZIndex = 24
	toggleBtn.Parent = row

	local bCorner = Instance.new("UICorner")
	bCorner.CornerRadius = UDim.new(0, 4)
	bCorner.Parent = toggleBtn

	local function setVisualState(newState)
		state = newState
		toggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 175, 90) or Color3.fromRGB(115, 122, 138)
		toggleBtn.Text = state and "ON" or "OFF"
	end

	if syncKey then
		toggleVisualSync[syncKey] = function(newState)
			setVisualState(newState)
			if callback then callback(newState) end
		end
	end

	toggleBtn.MouseButton1Click:Connect(function()
		setVisualState(not state)
		if callback then callback(state) end
	end)
	refreshTabCanvasSize(tabName)
end

local function createSelector(tabName, name, options, defaultIndex, callback)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return nil end

	local row = Instance.new("Frame")
	row:SetAttribute("IsToggleOrSelectorRow", true)
	row.Size = UDim2.new(1, -6, 0, config.CompactMode and 30 or 38)
	row.BackgroundColor3 = activeTheme.Row
	row.BorderSizePixel = 0
	row.ZIndex = 23
	row.Parent = parentContainer
	table.insert(rowFrames, row)

	local rCorner = Instance.new("UICorner")
	rCorner.CornerRadius = UDim.new(0, 6)
	rCorner.Parent = row
	table.insert(rowCorners, rCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.55, 0, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = name
	lbl.TextColor3 = activeTheme.Text
	lbl.TextSize = config.TextScale
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 24
	lbl.Parent = row
	table.insert(rowLabels, lbl)

	local currentOptions = options
	local idx = math.clamp(defaultIndex or 1, 1, math.max(#currentOptions, 1))
	local selBtn = Instance.new("TextButton")
	selBtn.Size = UDim2.new(0, 130, 0, 24)
	selBtn.Position = UDim2.new(1, -140, 0.5, -12)
	selBtn.BackgroundColor3 = activeTheme.Control
	selBtn.Text = tostring(currentOptions[idx] or "None")
	selBtn.TextColor3 = activeTheme.Accent
	selBtn.TextSize = 11
	selBtn.Font = Enum.Font.GothamBold
	selBtn.ZIndex = 24
	selBtn.Parent = row

	local sCorner = Instance.new("UICorner")
	sCorner.CornerRadius = UDim.new(0, 4)
	sCorner.Parent = selBtn

	selBtn.MouseButton1Click:Connect(function()
		if #currentOptions == 0 then return end
		idx = idx + 1
		if idx > #currentOptions then idx = 1 end
		selBtn.Text = tostring(currentOptions[idx])
		if callback then callback(currentOptions[idx]) end
	end)
	refreshTabCanvasSize(tabName)

	return {
		Button = selBtn,
		SetOptions = function(newOptions, selectedValue)
			currentOptions = newOptions or {}
			if #currentOptions == 0 then
				idx = 1
				selBtn.Text = "None"
				if callback then callback("None") end
				return
			end
			local foundIdx = 1
			if selectedValue then
				for i, opt in ipairs(currentOptions) do
					if opt == selectedValue then
						foundIdx = i
						break
					end
				end
			end
			idx = foundIdx
			selBtn.Text = tostring(currentOptions[idx])
		end,
		SetValue = function(valText)
			for i, opt in ipairs(currentOptions) do
				if opt == valText then
					idx = i
					selBtn.Text = tostring(opt)
					break
				end
			end
		end
	}
end

local function createSlider(tabName, name, minVal, maxVal, defaultVal, stepDecimals, callback)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return nil end

	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -6, 0, 52)
	row.BackgroundColor3 = activeTheme.Row
	row.BorderSizePixel = 0
	row.ZIndex = 23
	row.Parent = parentContainer
	table.insert(rowFrames, row)

	local rCorner = Instance.new("UICorner")
	rCorner.CornerRadius = UDim.new(0, 6)
	rCorner.Parent = row
	table.insert(rowCorners, rCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -24, 0, 20)
	lbl.Position = UDim2.new(0, 12, 0, 4)
	lbl.BackgroundTransparency = 1
	lbl.Text = name .. ": " .. tostring(defaultVal)
	lbl.TextColor3 = activeTheme.Text
	lbl.TextSize = config.TextScale
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 24
	lbl.Parent = row
	table.insert(rowLabels, lbl)

	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, -24, 0, 8)
	track.Position = UDim2.new(0, 12, 0, 31)
	track.BackgroundColor3 = activeTheme.Control
	track.BorderSizePixel = 0
	track.ZIndex = 24
	track.Parent = row

	local tCorner = Instance.new("UICorner")
	tCorner.CornerRadius = UDim.new(1, 0)
	tCorner.Parent = track

	local initRatio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(initRatio, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	fill.BorderSizePixel = 0
	fill.ZIndex = 25
	fill.Parent = track

	local fCorner = Instance.new("UICorner")
	fCorner.CornerRadius = UDim.new(1, 0)
	fCorner.Parent = fill

	local dragging = false
	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local clampedX = math.clamp(input.Position.X, track.AbsolutePosition.X, track.AbsolutePosition.X + track.AbsoluteSize.X)
			local ratio = (clampedX - track.AbsolutePosition.X) / track.AbsoluteSize.X
			local rawVal = minVal + (maxVal - minVal) * ratio
			local value
			if stepDecimals and stepDecimals > 0 then
				local mult = 10 ^ stepDecimals
				value = math.floor(rawVal * mult + 0.5) / mult
			else
				value = math.floor(rawVal + 0.5)
			end
			fill.Size = UDim2.new(ratio, 0, 1, 0)
			lbl.Text = name .. ": " .. tostring(value)
			if callback then callback(value) end
		end
	end)
	refreshTabCanvasSize(tabName)

	return {
		SetValue = function(newVal)
			local clamped = math.clamp(newVal, minVal, maxVal)
			local r = (clamped - minVal) / math.max(maxVal - minVal, 1)
			fill.Size = UDim2.new(r, 0, 1, 0)
			lbl.Text = name .. ": " .. tostring(clamped)
		end
	}
end

local function createActionButton(tabName, name, btnText, callback)
	local parentContainer = tabContainers[tabName]
	if not parentContainer then return end

	local row = Instance.new("Frame")
	row:SetAttribute("IsToggleOrSelectorRow", true)
	row.Size = UDim2.new(1, -6, 0, config.CompactMode and 30 or 38)
	row.BackgroundColor3 = activeTheme.Row
	row.BorderSizePixel = 0
	row.ZIndex = 23
	row.Parent = parentContainer
	table.insert(rowFrames, row)

	local rCorner = Instance.new("UICorner")
	rCorner.CornerRadius = UDim.new(0, 6)
	rCorner.Parent = row
	table.insert(rowCorners, rCorner)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.65, 0, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = name
	lbl.TextColor3 = activeTheme.Text
	lbl.TextSize = config.TextScale
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 24
	lbl.Parent = row
	table.insert(rowLabels, lbl)

	local actBtn = Instance.new("TextButton")
	actBtn.Size = UDim2.new(0, 102, 0, 24)
	actBtn.Position = UDim2.new(1, -112, 0.5, -12)
	actBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	actBtn.Text = btnText
	actBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	actBtn.TextSize = 11
	actBtn.Font = Enum.Font.GothamBold
	actBtn.ZIndex = 24
	actBtn.Parent = row

	local aCorner = Instance.new("UICorner")
	aCorner.CornerRadius = UDim.new(0, 4)
	aCorner.Parent = actBtn

	actBtn.MouseButton1Click:Connect(function()
		if callback then callback(actBtn) end
	end)
	refreshTabCanvasSize(tabName)
end

-- ================= HELPER VISUAL & KARAKTER =================
local origLighting = {
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	FogEnd = Lighting.FogEnd,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	Gravity = workspace.Gravity
}

local blurEffect = Instance.new("BlurEffect")
blurEffect.Name = "WolfMenuCinematicBlur"
blurEffect.Size = 8
blurEffect.Enabled = false
blurEffect.Parent = Lighting

local retroEffect = Instance.new("ColorCorrectionEffect")
retroEffect.Name = "WolfMenuRetroFilter"
retroEffect.Saturation = -0.55
retroEffect.Contrast = 0.25
retroEffect.TintColor = Color3.fromRGB(255, 238, 205)
retroEffect.Enabled = false
retroEffect.Parent = Lighting

local colorGradeEffect = Instance.new("ColorCorrectionEffect")
colorGradeEffect.Name = "WolfMenuColorGradingBoost"
colorGradeEffect.Saturation = 0.35
colorGradeEffect.Contrast = 0.22
colorGradeEffect.TintColor = Color3.fromRGB(255, 255, 255)
colorGradeEffect.Enabled = false
colorGradeEffect.Parent = Lighting

local sunRaysEffect = Instance.new("SunRaysEffect")
sunRaysEffect.Name = "WolfMenuSunRays"
sunRaysEffect.Intensity = 0.25
sunRaysEffect.Spread = 0.75
sunRaysEffect.Enabled = false
sunRaysEffect.Parent = Lighting

local hdrEffect = Instance.new("BloomEffect")
hdrEffect.Name = "WolfMenuHDRBloom"
hdrEffect.Intensity = 0.8
hdrEffect.Size = 24
hdrEffect.Threshold = 1.1
hdrEffect.Enabled = false
hdrEffect.Parent = Lighting

local hiddenSkyInstances = {}

local function applyClearSkyMode(enabled)
	if enabled then
		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Sky") then
				table.insert(hiddenSkyInstances, {Sky = child, Parent = child.Parent})
				child.Parent = nil
			end
		end
	else
		for i = #hiddenSkyInstances, 1, -1 do
			local item = hiddenSkyInstances[i]
			if item.Sky and item.Sky.Parent == nil then
				pcall(function()
					item.Sky.Parent = item.Parent or Lighting
				end)
			end
			table.remove(hiddenSkyInstances, i)
		end
	end
end

local function applyVisualSettings()
	if config.TrollDiscoLight then
		Lighting.ClockTime = (os.clock() * 8) % 24
		Lighting.Brightness = 2.5
	elseif config.Fullbright then
		Lighting.Brightness = 2.5
		Lighting.ClockTime = 14
		Lighting.Ambient = Color3.fromRGB(180, 180, 180)
		Lighting.OutdoorAmbient = Color3.fromRGB(180, 180, 180)
	elseif config.NightMode then
		Lighting.Brightness = 0.4
		Lighting.ClockTime = 0
		Lighting.Ambient = Color3.fromRGB(25, 30, 50)
		Lighting.OutdoorAmbient = Color3.fromRGB(25, 30, 50)
	else
		Lighting.Brightness = origLighting.Brightness
		Lighting.ClockTime = origLighting.ClockTime
		Lighting.Ambient = origLighting.Ambient
		Lighting.OutdoorAmbient = origLighting.OutdoorAmbient
	end

	Lighting.GlobalShadows = not (config.RemoveShadows or config.Fullbright or config.FPSBoost)
	Lighting.FogEnd = config.NoFog and 100000 or origLighting.FogEnd

	blurEffect.Enabled = config.CinematicBlur
	retroEffect.Enabled = config.RetroFilter
	colorGradeEffect.Enabled = config.ColorGradingBoost
	sunRaysEffect.Enabled = config.SunRaysEffect
	hdrEffect.Enabled = config.HDRLighting
	applyClearSkyMode(config.ClearSkyMode)

	local cam = getCam()
	if cam then
		cam.FieldOfView = config.CustomFOV and math.clamp(config.CameraFOVValue or 70, 30, 120) or 70
	end
end

local function applyCharacterScale(scaleMultiplier)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	for _, propName in ipairs({"BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale"}) do
		local valObj = hum:FindFirstChild(propName)
		if valObj and valObj:IsA("NumberValue") then
			valObj.Value = scaleMultiplier
		end
	end
end

local function setVisualHeadState(hidden)
	local char = player.Character
	local head = char and char:FindFirstChild("Head")
	if head and head:IsA("BasePart") then
		head.Transparency = hidden and 1 or 0
		local face = head:FindFirstChildWhichIsA("Decal")
		if face then
			face.Transparency = hidden and 1 or 0
		end
	end
end

-- ================= HELPER REJOIN & SERVER HOP (ACTION BUTTON) =================
local isTeleportingAction = false

local function performRejoinAction(btn)
	if isTeleportingAction then return end
	isTeleportingAction = true
	local origText = btn and btn.Text or "Rejoin"
	if btn then btn.Text = "Rejoining..." end

	local ok = pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
	end)
	if not ok then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, player)
		end)
	end

	task.delay(3, function()
		isTeleportingAction = false
		if btn and btn.Parent then btn.Text = origText end
	end)
end

local function performServerHopAction(btn)
	if isTeleportingAction then return end
	isTeleportingAction = true
	local origText = btn and btn.Text or "Server Hop"
	if btn then btn.Text = "Hopping..." end

	local hopped = false
	local okFetch, rawServers = pcall(function()
		local url = string.format(
			"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
			game.PlaceId
		)
		return game:HttpGet(url)
	end)

	if okFetch and type(rawServers) == "string" then
		local okDecode, decoded = pcall(function()
			return HttpService:JSONDecode(rawServers)
		end)
		if okDecode and type(decoded) == "table" and type(decoded.data) == "table" then
			local candidates = {}
			for _, srv in ipairs(decoded.data) do
				if type(srv) == "table" and type(srv.id) == "string" and srv.id ~= game.JobId then
					local playing = tonumber(srv.playing) or 0
					local maxPlayers = tonumber(srv.maxPlayers) or 0
					if maxPlayers > 0 and playing < maxPlayers then
						table.insert(candidates, srv.id)
					end
				end
			end
			if #candidates > 0 then
				local chosenJobId = candidates[math.random(1, #candidates)]
				hopped = pcall(function()
					TeleportService:TeleportToPlaceInstance(game.PlaceId, chosenJobId, player)
				end)
			end
		end
	end

	if not hopped then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, player)
		end)
	end

	task.delay(3, function()
		isTeleportingAction = false
		if btn and btn.Parent then btn.Text = origText end
	end)
end

-- ================= FITUR PER TAB =================

-- 0. TAB INFO (PALING ATAS & TAB PERTAMA SAAT LOAD)
createSectionHeader("Info", "APA YANG BARU DI V50")
createInfoRow("Info", "• Tab Config ditambahkan untuk mengatur ESP Setting, FOV Color & parameter fitur")
createInfoRow("Info", "• Crosshair Toggle dipindahkan ke config & disinkronkan + Menu BG Transparency di Setting")
createInfoRow("Info", "• Rejoin Game & Server Hop di Misc menggunakan Action Button + filter server")
createSectionHeader("Info", "RINGKASAN SUITE & STATUS")
createInfoRow("Info", "Versi: Wolf-Menu Ultimate Master Suite V50")
createInfoRow("Info", "Default State: Semua fitur berbahaya/aktif default OFF & aman saat pertama load")
createInfoRow("Info", "Navigasi: Gunakan sidebar kiri/kanan untuk pindah ke Combat, Player, Visual, Tools, Config, dll.")

-- 1. TAB COMBAT
createSectionHeader("Combat", "AIMBOT & TARGETING")
createToggle("Combat", "Aimbot Master Lock", false, function(v)
	config.AimbotEnabled = v
	syncShortcutCircles()
end, "Aimbot")
createToggle("Combat", "Aimbot NPC", false, function(v)
	config.NPCAimbotEnabled = v
	syncShortcutCircles()
end, "NPCAimbot")
createToggle("Combat", "Silent Aim Assist", false, function(v) config.SilentAimAssist = v end)
createToggle("Combat", "Show FOV Circle", false, function(v) config.ShowCircle = v end)
createToggle("Combat", "Wall Check", false, function(v)
	config.WallCheck = v
	syncShortcutCircles()
end, "WallCheck")
createToggle("Combat", "FOV Filled", false, function(v) config.FOVFilled = v end)
createToggle("Combat", "Hitbox Expander", false, function(v)
	config.HitboxExpander = v
	if not v then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Size = Vector3.new(2, 2, 1)
					hrp.Transparency = 1
				end
			end
		end
	end
end)
createToggle("Combat", "Dynamic FOV", false, function(v) config.DynamicFOV = v end)
createToggle("Combat", "Prediction Mode", false, function(v) config.PredictionMode = v end)
createToggle("Combat", "Trigger Bot", false, function(v) config.TriggerBot = v end)
createToggle("Combat", "Sticky Target", false, function(v) config.StickyTarget = v end)

createSectionHeader("Combat", "ESP PLAYER VISUALS")
createSlider("Combat", "ESP Radius", 50, 3000, 1200, 0, function(v) config.ESPRadius = v end)
createToggle("Combat", "ESP Box", false, function(v) config.ESPBoxEnabled = v end)
createToggle("Combat", "ESP Box Outline", false, function(v) config.ESPBoxOutline = v end)
createToggle("Combat", "ESP Corner Box", false, function(v) config.ESPCornerBox = v end)
createToggle("Combat", "ESP Name", false, function(v) config.ESPNameEnabled = v end)
createToggle("Combat", "ESP Health", false, function(v) config.ESPHealthEnabled = v end)
createToggle("Combat", "ESP Player Health Text", false, function(v) config.ESPHealthText = v end)
createToggle("Combat", "ESP Player Highlight Fill", false, function(v) config.ESPBoxFill = v end)
createToggle("Combat", "ESP Distance", false, function(v) config.ESPDistanceEnabled = v end)
createToggle("Combat", "ESP Skeleton", false, function(v) config.ESPSkeletonEnabled = v end)
createToggle("Combat", "ESP Tracer", false, function(v) config.ESPTracerEnabled = v end)
createToggle("Combat", "ESP Look Line", false, function(v) config.ESPLookLine = v end)
createToggle("Combat", "ESP Snap Ring", false, function(v) config.ESPSnapRing = v end)
createToggle("Combat", "ESP Visibility Dot", false, function(v) config.ESPVisDot = v end)
createToggle("Combat", "ESP Chams", false, function(v) config.ESPChams = v end)
createToggle("Combat", "ESP Head Dot", false, function(v) config.ESPHeadDot = v end)
createToggle("Combat", "ESP Show Tool", false, function(v) config.ESPShowTool = v end)
createToggle("Combat", "ESP Show State", false, function(v) config.ESPShowState = v end)
createToggle("Combat", "ESP Offscreen Arrows", false, function(v) config.ESPArrows = v end)
createToggle("Combat", "ESP Team Color", false, function(v) config.ESPTeamColor = v end)
createToggle("Combat", "Team Check", false, function(v) config.TeamCheck = v end)

createSectionHeader("Combat", "ESP NPC VISUALS (FULL)")
createToggle("Combat", "ESP NPC Box", false, function(v) config.ESPNPCBox = v end)
createToggle("Combat", "ESP NPC Box Outline", false, function(v) config.ESPNPCBoxOutline = v end)
createToggle("Combat", "ESP NPC Corner Box", false, function(v) config.ESPNPCCornerBox = v end)
createToggle("Combat", "ESP NPC Name", false, function(v) config.ESPNPCName = v end)
createToggle("Combat", "ESP NPC Health", false, function(v) config.ESPNPCHealth = v end)
createToggle("Combat", "ESP NPC Health Text", false, function(v) config.ESPNPCHealthText = v end)
createToggle("Combat", "ESP NPC Highlight Fill", false, function(v) config.ESPNPCBoxFill = v end)
createToggle("Combat", "ESP NPC Distance", false, function(v) config.ESPNPCDistance = v end)
createToggle("Combat", "ESP NPC Skeleton", false, function(v) config.ESPNPCSkeleton = v end)
createToggle("Combat", "ESP NPC Tracer", false, function(v) config.ESPNPCTracer = v end)
createToggle("Combat", "ESP NPC Look Line", false, function(v) config.ESPNPCLookLine = v end)
createToggle("Combat", "ESP NPC Snap Ring", false, function(v) config.ESPNPCSnapRing = v end)
createToggle("Combat", "ESP NPC Visibility Dot", false, function(v) config.ESPNPCVisDot = v end)
createToggle("Combat", "ESP NPC Chams", false, function(v) config.ESPNPCChams = v end)
createToggle("Combat", "ESP NPC Head Dot", false, function(v) config.ESPNPCHeadDot = v end)
createToggle("Combat", "ESP NPC Show State", false, function(v) config.ESPNPCShowState = v end)
createToggle("Combat", "ESP NPC Offscreen Arrows", false, function(v) config.ESPNPCArrows = v end)

-- 2. TAB PLAYER
local playerCountLabel = createInfoRow("Player", "Jumlah Pemain di Server: " .. tostring(#Players:GetPlayers()) .. " / " .. tostring(Players.MaxPlayers))

createActionButton("Player", "Rejoin Server", "Rejoin", function(btn)
	performRejoinAction(btn)
end)

createToggle("Player", "Infinite Jump", false, function(v) config.InfiniteJump = v end)
createToggle("Player", "Fly Mode", false, function(v) config.FlyMode = v end)
createToggle("Player", "Noclip", false, function(v) config.Noclip = v end)
createToggle("Player", "God Mode", false, function(v) config.GodMode = v end)
createToggle("Player", "Auto Clicker", false, function(v) config.AutoClicker = v end)
createToggle("Player", "Spin Character", false, function(v) config.SpinCharacter = v end)
createToggle("Player", "Swim In Air", false, function(v)
	config.SwimAir = v
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum and not v and hum:GetState() == Enum.HumanoidStateType.Swimming then
		hum:ChangeState(Enum.HumanoidStateType.GettingUp)
	end
end)
createToggle("Player", "Platform Walk", false, function(v)
	config.PlatformWalk = v
	if not v then
		platformPart.Parent = nil
	end
end)

-- 3. TAB MISC (REJOIN GAME & SERVER HOP SEBAGAI ACTION BUTTON)
createToggle("Misc", "Anti AFK", false, function(v) config.AntiAFK = v end)
createToggle("Misc", "Chat Spam", false, function(v) config.ChatSpam = v end)
createToggle("Misc", "Bhop", false, function(v) config.Bhop = v end)
createActionButton("Misc", "Rejoin Game", "Rejoin", function(btn)
	performRejoinAction(btn)
end)
createActionButton("Misc", "Server Hop", "Server Hop", function(btn)
	performServerHopAction(btn)
end)
createToggle("Misc", "Invisible Tool", false, function(v) config.InvisibleTool = v end)
createToggle("Misc", "Auto Interact", false, function(v) config.AutoInteract = v end)
createToggle("Misc", "Freecam", false, function(v)
	config.Freecam = v
	local cam = getCam()
	if cam then
		cam.CameraType = v and Enum.CameraType.Scriptable or Enum.CameraType.Custom
	end
end)
createToggle("Misc", "Speed Hack Anim", false, function(v) config.SpeedHackAnim = v end)
createToggle("Misc", "Auto Respawn", false, function(v) config.AutoRespawn = v end)

-- 4. TAB VISUAL
createToggle("Visual", "Fullbright", false, function(v) config.Fullbright = v; applyVisualSettings() end)
createToggle("Visual", "No Fog", false, function(v) config.NoFog = v; applyVisualSettings() end)
createToggle("Visual", "Potato Graphics", false, function(v)
	config.PotatoGraphics = v
	if v then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.Material = Enum.Material.SmoothPlastic
				obj.CastShadow = false
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			end
		end
	end
end)
createToggle("Visual", "Night Mode", false, function(v) config.NightMode = v; applyVisualSettings() end)
createToggle("Visual", "Cinematic Blur", false, function(v) config.CinematicBlur = v; applyVisualSettings() end)
createToggle("Visual", "HDR Lighting", false, function(v) config.HDRLighting = v; applyVisualSettings() end)
createToggle("Visual", "FPS Boost", false, function(v)
	config.FPSBoost = v
	applyVisualSettings()
	if v then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
				obj.Enabled = false
			end
		end
	end
end)
createToggle("Visual", "Remove Shadows", false, function(v) config.RemoveShadows = v; applyVisualSettings() end)
createToggle("Visual", "FOV Custom", false, function(v) config.CustomFOV = v; applyVisualSettings() end)
createToggle("Visual", "Retro Filter", false, function(v) config.RetroFilter = v; applyVisualSettings() end)
createToggle("Visual", "SunRays Effect", false, function(v) config.SunRaysEffect = v; applyVisualSettings() end)
createToggle("Visual", "Color Grading Boost", false, function(v) config.ColorGradingBoost = v; applyVisualSettings() end)
createToggle("Visual", "Remove Terrain Decals", false, function(v)
	config.RemoveTerrainDecals = v
	if v then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			end
		end
	end
end)
createToggle("Visual", "Clear Sky Mode", false, function(v) config.ClearSkyMode = v; applyVisualSettings() end)

-- 5. TAB TROLL
createToggle("Troll", "1. Spinbot Fast", false, function(v) config.TrollSpinbot = v end)
createToggle("Troll", "2. Fling Aura", false, function(v) config.TrollFlingAura = v end)
createToggle("Troll", "3. Orbit Nearest Target", false, function(v) config.TrollOrbitTarget = v end)
createToggle("Troll", "4. Follow Nearest Target", false, function(v) config.TrollFollowTarget = v end)
createToggle("Troll", "5. Fake Lag Stutter", false, function(v) config.TrollFakeLag = v end)
createToggle("Troll", "6. Ragdoll Velocity Shake", false, function(v) config.TrollRagdollShake = v end)
createToggle("Troll", "7. Tiny Character", false, function(v)
	config.TrollTinyCharacter = v
	if v then
		config.TrollGiantCharacter = false
		applyCharacterScale(0.45)
	elseif not config.TrollGiantCharacter then
		applyCharacterScale(1)
	end
end)
createToggle("Troll", "8. Giant Character", false, function(v)
	config.TrollGiantCharacter = v
	if v then
		config.TrollTinyCharacter = false
		applyCharacterScale(1.85)
	elseif not config.TrollTinyCharacter then
		applyCharacterScale(1)
	end
end)
createToggle("Troll", "9. Headless Visual", false, function(v)
	config.TrollHeadlessVisual = v
	setVisualHeadState(v)
end)
createToggle("Troll", "10. Disco Time Cycle", false, function(v)
	config.TrollDiscoLight = v
	if not v then applyVisualSettings() end
end)
createToggle("Troll", "11. Camera Screen Shake", false, function(v) config.TrollScreenShake = v end)
createToggle("Troll", "12. Strobe Flash Overlay", false, function(v)
	config.TrollJumpScareFlash = v
	if not v then flashOverlay.Visible = false end
end)
createToggle("Troll", "13. Moon Gravity", false, function(v)
	config.TrollMoonGravity = v
	workspace.Gravity = v and 42 or origLighting.Gravity
end)
createToggle("Troll", "14. Reverse Walk Dir", false, function(v) config.TrollReverseWalk = v end)
createToggle("Troll", "15. Auto Sit Spam", false, function(v) config.TrollAutoSit = v end)
createToggle("Troll", "16. Spam Jump Troll", false, function(v) config.TrollSpamJump = v end)

-- 6. TAB TOOLS (GAME INFO, SPECTATE, CROSSHAIR, DIAGNOSTICS)
createSectionHeader("Tools", "GAME & SERVER INFO")
local resolvedGameName = tostring(game.Name ~= "" and game.Name or "Roblox Place")
pcall(function()
	local info = MarketplaceService:GetProductInfo(game.PlaceId)
	if info and info.Name and info.Name ~= "" then
		resolvedGameName = tostring(info.Name)
	end
end)

local toolGameNameLabel = createInfoRow("Tools", "Game: " .. resolvedGameName)
local toolGameIdLabel = createInfoRow("Tools", "ID Game: PlaceId " .. tostring(game.PlaceId) .. " | JobId: " .. tostring(game.JobId))
local toolPlayerCountLabel = createInfoRow("Tools", "Jumlah Pemain: " .. tostring(#Players:GetPlayers()) .. " / " .. tostring(Players.MaxPlayers))

createSectionHeader("Tools", "SPECTATE PEMAIN")
local function getSpectatablePlayerNames()
	local names = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			table.insert(names, p.Name)
		end
	end
	if #names == 0 then
		table.insert(names, "None")
	end
	return names
end

local function resetCameraToLocalPlayer()
	local cam = getCam()
	if not cam then return end
	cam.CameraType = config.Freecam and Enum.CameraType.Scriptable or Enum.CameraType.Custom
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		cam.CameraSubject = hum
	end
end

local spectateSelector
local function refreshSpectatePlayerList()
	local names = getSpectatablePlayerNames()
	local keepName = config.SpectateTargetName
	local stillExists = false
	for _, n in ipairs(names) do
		if n == keepName then
			stillExists = true
			break
		end
	end
	if not stillExists then
		keepName = names[1]
		config.SpectateTargetName = keepName
	end
	if spectateSelector then
		spectateSelector.SetOptions(names, keepName)
	end
	if config.SpectateEnabled and (keepName == "None" or not Players:FindFirstChild(keepName)) then
		config.SpectateEnabled = false
		resetCameraToLocalPlayer()
		if toggleVisualSync["SpectateToggle"] then
			toggleVisualSync["SpectateToggle"](false)
		end
	end
end

createToggle("Tools", "Spectate Target", false, function(v)
	if v then
		local targetPlr = Players:FindFirstChild(config.SpectateTargetName)
		local targetHum = targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChildOfClass("Humanoid")
		local cam = getCam()
		if targetPlr and targetHum and cam then
			config.SpectateEnabled = true
			cam.CameraType = Enum.CameraType.Custom
			cam.CameraSubject = targetHum
		else
			config.SpectateEnabled = false
			resetCameraToLocalPlayer()
			if toggleVisualSync["SpectateToggle"] then
				toggleVisualSync["SpectateToggle"](false)
			end
		end
	else
		config.SpectateEnabled = false
		resetCameraToLocalPlayer()
	end
end, "SpectateToggle")

createSectionHeader("Tools", "CROSSHAIR TOGGLE")
createToggle("Tools", "Crosshair Enabled", config.Crosshair, function(v)
	config.Crosshair = v
	updateCrosshairVisual()
end, "CrosshairToggle")

createSectionHeader("Tools", "LIVE DIAGNOSTICS & TELEMETRY")
local toolCoordLabel = createInfoRow("Tools", "Coordinate: X: 0.0, Y: 0.0, Z: 0.0")
local toolObjectsLabel = createInfoRow("Tools", "Jumlah Object: 0 Descendants (0 BaseParts)")
local toolNPCLabel = createInfoRow("Tools", "NPC Terdekat Di-Render: None | Total NPC: 0")
local toolFPSLabel = createInfoRow("Tools", "FPS: 60")
local toolPingLabel = createInfoRow("Tools", "Ping: 0 ms")

createActionButton("Tools", "Salin Koordinat Saat Ini", "Copy Coord", function(btn)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		local pos = hrp.Position
		local coordStr = string.format("%.1f, %.1f, %.1f", pos.X, pos.Y, pos.Z)
		if setclipboard then
			pcall(setclipboard, coordStr)
			btn.Text = "Copied!"
			task.delay(1.2, function()
				if btn and btn.Parent then
					btn.Text = "Copy Coord"
				end
			end)
		end
	end
end)

-- 7. TAB CONFIG (ESP SETTING, FOV COLOR & PENGATURAN KONFIGURASI FITUR)
createSectionHeader("Config", "FOV & AIMBOT CONFIG")
createSelector("Config", "FOV Color", {"NeonBlue", "Blue", "White", "Orange", "Red", "Cyan", "Green", "Yellow", "Magenta"}, 1, function(v)
	config.FOVColor = v
end)
createSlider("Config", "FOV Size", 50, 400, 140, 0, function(v) config.FOVSize = v end)
createSlider("Config", "Smoothness", 1, 10, 2, 0, function(v) config.Smoothness = v end)
createSelector("Config", "FOV Shape", {"Circle", "Square"}, 1, function(v) config.FOVShape = v end)
createSelector("Config", "Target Bone", {"Head", "UpperTorso", "HumanoidRootPart"}, 1, function(v) config.TargetPart = v end)
createSelector("Config", "Visibility Check Mode", {"Raycast", "PartCheck"}, 1, function(v) config.VisibilityMode = v end)
createSelector("Config", "NPC Aim Priority", {"FOV", "Distance", "LowestHP"}, 1, function(v)
	config.NPCAimPriority = v
end)
createSlider("Config", "NPC Max Distance", 25, 1500, 600, 0, function(v)
	config.NPCMaxDistance = v
end)
createSlider("Config", "Aimbot FOV Step", 1, 10, 4, 0, function(v)
	config.AimbotFOVStep = v
end)
createSlider("Config", "FOV Line Thickness", 1, 6, 2, 0, function(v)
	config.FOVThickness = v
end)
createToggle("Config", "FOV Outline", true, function(v)
	config.FOVOutline = v
end)

createSectionHeader("Config", "ESP SETTING")
createSelector("Config", "ESP Color", {"NeonBlue", "Blue", "Cyan", "Green", "Orange", "White", "Yellow", "Magenta", "Red"}, 1, function(v)
	config.ESPColor = v
end)
createToggle("Config", "ESP Box Fill", false, function(v)
	config.ESPBoxFill = v
end)
createSelector("Config", "Tracer Origin", {"Bottom", "Center", "Top"}, 1, function(v)
	config.TracerOrigin = v
end)
createSlider("Config", "Tracer Thickness", 1, 5, 2, 0, function(v)
	config.TracerThickness = v
end)
createToggle("Config", "Tracer Outline", false, function(v)
	config.TracerOutline = v
end)
createSlider("Config", "Tracer Max Distance", 50, 3000, 1200, 0, function(v)
	config.ESPTracerMaxDist = v
end)
createSlider("Config", "Look Line Length", 3, 25, 8, 0, function(v)
	config.LookLineLength = v
end)
createSlider("Config", "ESP Box Stroke", 1, 5, 1.5, 1, function(v)
	config.ESPBoxStroke = v
end)
createSlider("Config", "ESP Fill Alpha", 0.1, 0.9, 0.5, 2, function(v)
	config.ESPFillAlpha = v
end)
createSlider("Config", "ESP Text Size", 9, 16, 11, 0, function(v)
	config.ESPTextSize = v
end)
createToggle("Config", "ESP Text Outline", false, function(v)
	config.ESPTextOutline = v
end)
createToggle("Config", "ESP Target Counter", false, function(v)
	config.ShowESPCount = v
	applyAllUISettings()
end)

createSectionHeader("Config", "CROSSHAIR CONFIG")
createSelector("Config", "Bentuk Crosshair (14)", {
	"Cross", "Dot", "PlusGap", "Circle", "CircleDot",
	"Square", "Diamond", "XShape", "TShape", "Brackets",
	"TargetScope", "CrossCircle", "HexRing", "CrossDotGap"
}, 1, function(v)
	config.CrosshairShape = v
	updateCrosshairVisual()
end)
createSlider("Config", "Besar Crosshair", 10, 80, 24, 0, function(v)
	config.CrosshairSize = v
	updateCrosshairVisual()
end)
createSlider("Config", "Ketebalan Crosshair", 1, 8, 2, 0, function(v)
	config.CrosshairThickness = v
	updateCrosshairVisual()
end)
createSlider("Config", "Rotasi Crosshair (Deg)", 0, 360, 0, 0, function(v)
	config.CrosshairRotation = v
	updateCrosshairVisual()
end)
createSlider("Config", "Transparansi Crosshair", 0, 0.85, 0, 2, function(v)
	config.CrosshairTransparency = v
	updateCrosshairVisual()
end)
createToggle("Config", "Center Dot Toggle", false, function(v)
	config.CrosshairCenterDot = v
	updateCrosshairVisual()
end)

local posXSlider
local posYSlider

local posPresetSelector = createSelector("Config", "Preset Posisi", {"Center", "UpperCenter", "LowerCenter", "Custom"}, 1, function(presetName)
	config.CrosshairPreset = presetName
	if presetName == "Center" then
		config.CrosshairPosX = 50
		config.CrosshairPosY = 50
	elseif presetName == "UpperCenter" then
		config.CrosshairPosX = 50
		config.CrosshairPosY = 35
	elseif presetName == "LowerCenter" then
		config.CrosshairPosX = 50
		config.CrosshairPosY = 65
	end
	if posXSlider then posXSlider.SetValue(config.CrosshairPosX) end
	if posYSlider then posYSlider.SetValue(config.CrosshairPosY) end
	updateCrosshairVisual()
end)

posXSlider = createSlider("Config", "Posisi Crosshair X (%)", 0, 100, 50, 0, function(v)
	config.CrosshairPosX = v
	config.CrosshairPreset = "Custom"
	if posPresetSelector then posPresetSelector.SetValue("Custom") end
	updateCrosshairVisual()
end)

posYSlider = createSlider("Config", "Posisi Crosshair Y (%)", 0, 100, 50, 0, function(v)
	config.CrosshairPosY = v
	config.CrosshairPreset = "Custom"
	if posPresetSelector then posPresetSelector.SetValue("Custom") end
	updateCrosshairVisual()
end)

createSelector("Config", "Warna Crosshair", {
	"NeonBlue", "Blue", "Red", "White", "Orange", "Cyan", "Green", "Yellow", "Magenta"
}, 1, function(v)
	config.CrosshairColor = v
	updateCrosshairVisual()
end)

createSectionHeader("Config", "PLAYER, CAMERA, SHORTCUT & CREDITS CONFIG")
spectateSelector = createSelector("Config", "Pilih Pemain Spectate", getSpectatablePlayerNames(), 1, function(selectedName)
	config.SpectateTargetName = selectedName
end)
config.SpectateTargetName = spectateSelector and spectateSelector.Button.Text or "None"

createSlider("Config", "Besar/Kecil FOV", 30, 120, 70, 0, function(v)
	config.CameraFOVValue = v
	if config.CustomFOV then
		applyVisualSettings()
	end
end)
createSlider("Config", "WalkSpeed", 16, 150, 16, 0, function(v) config.WalkSpeed = v end)
createSlider("Config", "JumpPower", 50, 250, 50, 0, function(v) config.JumpPower = v end)
createSlider("Config", "Jump Multiplier", 1, 5, 1, 0, function(v) config.JumpMultiplier = v end)
createSlider("Config", "Shortcut Size", 34, 90, 52, 0, function(v)
	config.ShortcutCircleSize = v
	syncShortcutCircles()
end)
createToggle("Config", "Auto Close On Execute", false, function(v)
	config.AutoCloseOnExecute = v
end)

-- 8. TAB SETTING UI (KHUSUS PENGATURAN TAMPILAN UI / MENU)
createSelector("Setting", "Theme", {"NeonBlue", "Dark", "White", "Purple", "Gold", "Crimson", "Emerald"}, 1, function(v)
	config.Theme = v
	applyAllUISettings()
end)
createSelector("Setting", "Sidebar Position", {"Left", "Right"}, 1, function(v)
	config.SidebarPosition = v
	applyAllUISettings()
end)
createSlider("Setting", "UI Width", 480, 860, 746, 0, function(v)
	config.UIWidth = v
	applyAllUISettings()
end)
createSlider("Setting", "UI Height", 320, 560, 377, 0, function(v)
	config.UIHeight = v
	applyAllUISettings()
end)
createSlider("Setting", "UI Transparency", 0, 0.7, 0, 2, function(v)
	config.UITransparency = v
	applyAllUISettings()
end)
createSlider("Setting", "Menu BG Transparency", 0, 0.85, config.MenuBgTransparency, 2, function(v)
	config.MenuBgTransparency = v
	applyAllUISettings()
end)
createSlider("Setting", "Corner Radius", 0, 20, 8, 0, function(v)
	config.CornerRadius = v
	applyAllUISettings()
end)
createSlider("Setting", "Text Size", 10, 16, 12, 0, function(v)
	config.TextScale = v
	applyAllUISettings()
end)
createSlider("Setting", "Float Button Size", 38, 76, 52, 0, function(v)
	config.FloatButtonSize = v
	applyAllUISettings()
end)
createToggle("Setting", "Crosshair", config.Crosshair, function(v)
	config.Crosshair = v
	if toggleVisualSync["CrosshairToggle"] then
		toggleVisualSync["CrosshairToggle"](v)
	end
	updateCrosshairVisual()
end, "CrosshairToggle")
createToggle("Setting", "FPS Counter", false, function(v)
	config.FPSCounter = v
	applyAllUISettings()
end)
createToggle("Setting", "Watermark", false, function(v)
	config.Watermark = v
	applyAllUISettings()
end)
createToggle("Setting", "Rainbow Mode", false, function(v)
	config.RainbowMode = v
end)
createToggle("Setting", "Lock Menu Drag", false, function(v)
	config.LockMenuDrag = v
	applyAllUISettings()
end)
createToggle("Setting", "Lock Float Button", false, function(v)
	config.LockFloatButton = v
	applyAllUISettings()
end)
createToggle("Setting", "Menu Snap Center", false, function(v)
	config.MenuSnapCenter = v
	if v then
		mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	end
	applyAllUISettings()
end)
createToggle("Setting", "Show Float Button", true, function(v)
	config.ShowFloatButton = v
	applyAllUISettings()
end)
createSlider("Setting", "Header Height", 34, 64, 42, 0, function(v)
	config.HeaderHeight = v
	applyAllUISettings()
end)
createSlider("Setting", "Sidebar Width", 105, 175, 126, 0, function(v)
	leftSidebarWidth = v
	applyAllUISettings()
end)
createSlider("Setting", "Row Padding", 4, 16, 8, 0, function(v)
	config.RowPadding = v
	applyAllUISettings()
end)
createSlider("Setting", "Border Width", 1, 5, 2, 0, function(v)
	config.BorderWidth = v
	applyAllUISettings()
end)
createToggle("Setting", "Compact Mode", false, function(v)
	config.CompactMode = v
	applyAllUISettings()
end)
createToggle("Setting", "Show Tab Icons", true, function(v)
	config.ShowTabIcons = v
	applyAllUISettings()
end)
createToggle("Setting", "Auto Focus Search", false, function(v)
	config.AutoFocusSearch = v
end)
createToggle("Setting", "Ping Counter", false, function(v)
	config.PingCounter = v
	applyAllUISettings()
end)

createActionButton("Setting", "Reset UI Layout", "Reset", function()
	config.Theme = "NeonBlue"
	config.SidebarPosition = "Left"
	config.ShowESPCount = false
	config.ESPColor = "NeonBlue"
	config.FOVColor = "NeonBlue"
	config.ESPBoxStroke = 1.5
	config.ESPFillAlpha = 0.5
	config.TracerOrigin = "Bottom"
	config.TracerThickness = 2
	config.TracerOutline = false
	config.ESPTracerMaxDist = 1200
	config.LookLineLength = 8
	config.ESPTextSize = 11
	config.ESPTextOutline = false
	config.CustomFOV = false
	config.CameraFOVValue = 70
	config.AimbotFOVStep = 4
	config.AutoCloseOnExecute = false
	config.UIWidth = defaultMainSize.W
	config.UIHeight = defaultMainSize.H
	config.HeaderHeight = 42
	leftSidebarWidth = 126
	config.RowPadding = 8
	config.BorderWidth = 2
	config.CompactMode = false
	config.ShowTabIcons = true
	config.AutoFocusSearch = false
	config.PingCounter = false
	config.UITransparency = 0
	config.MenuBgTransparency = 0
	config.CornerRadius = 8
	config.TextScale = 12
	config.FloatButtonSize = 52
	config.ShowFloatButton = true
	config.LockMenuDrag = false
	config.LockFloatButton = false
	config.MenuSnapCenter = false
	config.FOVOutline = true
	config.FOVThickness = 2
	mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	openButton.Position = UDim2.new(0, defaultOpenPos.X, 0, defaultOpenPos.Y)
	applyAllUISettings()
	applyVisualSettings()
end)

-- 9. TAB SCRIPTS
local scriptsContainer = tabContainers["Scripts"]
local sampleLua = "-- Masukkan kode Lua kamu di sini\nprint('Wolf-Menu V50 Executor: Kode Lua berhasil dieksekusi!')"

local function executeLuaSource(srcText)
	local fn, compileErr = loadstring(srcText)
	if fn then
		local ok, runErr = pcall(fn)
		if ok then
			if config.AutoCloseOnExecute then
				mainFrame.Visible = false
			end
		else
			warn("Wolf-Menu V50 Runtime Error: " .. tostring(runErr))
		end
	else
		warn("Wolf-Menu V50 Compile Error: " .. tostring(compileErr))
	end
end

local function executeFromUrl(targetUrl)
	if not targetUrl or targetUrl == "" then
		warn("Wolf-Menu V50 URL Loader: URL masih kosong.")
		return
	end
	local okGet, rawBody = pcall(function()
		return game:HttpGet(targetUrl)
	end)
	if okGet and rawBody then
		executeLuaSource(rawBody)
	else
		warn("Wolf-Menu V50 URL Loader HttpGet Gagal: " .. tostring(rawBody))
	end
end

local urlLoaderCard = Instance.new("Frame")
urlLoaderCard.Size = UDim2.new(1, -6, 0, 74)
urlLoaderCard.BackgroundColor3 = activeTheme.Row
urlLoaderCard.BorderSizePixel = 0
urlLoaderCard.ZIndex = 23
urlLoaderCard.Parent = scriptsContainer
table.insert(rowFrames, urlLoaderCard)

local urlCardCorner = Instance.new("UICorner")
urlCardCorner.CornerRadius = UDim.new(0, 6)
urlCardCorner.Parent = urlLoaderCard
table.insert(rowCorners, urlCardCorner)

local urlLoaderLbl = Instance.new("TextLabel")
urlLoaderLbl.Size = UDim2.new(1, -16, 0, 20)
urlLoaderLbl.Position = UDim2.new(0, 8, 0, 6)
urlLoaderLbl.BackgroundTransparency = 1
urlLoaderLbl.Text = "URL LOADER (HTTPGET)"
urlLoaderLbl.TextColor3 = activeTheme.Accent
urlLoaderLbl.TextSize = 11
urlLoaderLbl.Font = Enum.Font.GothamBold
urlLoaderLbl.TextXAlignment = Enum.TextXAlignment.Left
urlLoaderLbl.ZIndex = 24
urlLoaderLbl.Parent = urlLoaderCard

local directUrlBox = Instance.new("TextBox")
directUrlBox.Size = UDim2.new(1, -118, 0, 30)
directUrlBox.Position = UDim2.new(0, 8, 0, 32)
directUrlBox.BackgroundColor3 = activeTheme.Control
directUrlBox.BorderSizePixel = 0
directUrlBox.PlaceholderText = "Tempel URL Script (https://raw.githubusercontent.com/...)"
directUrlBox.Text = ""
directUrlBox.TextColor3 = activeTheme.Text
directUrlBox.PlaceholderColor3 = activeTheme.SubText
directUrlBox.TextSize = 11
directUrlBox.Font = Enum.Font.Code
directUrlBox.ClearTextOnFocus = false
directUrlBox.ZIndex = 24
directUrlBox.Parent = urlLoaderCard
table.insert(rowLabels, directUrlBox)
directUrlBoxRef = directUrlBox

local directUrlCorner = Instance.new("UICorner")
directUrlCorner.CornerRadius = UDim.new(0, 4)
directUrlCorner.Parent = directUrlBox

local loadUrlBtn = Instance.new("TextButton")
loadUrlBtn.Size = UDim2.new(0, 96, 0, 30)
loadUrlBtn.Position = UDim2.new(1, -104, 0, 32)
loadUrlBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
loadUrlBtn.Text = "Load URL"
loadUrlBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loadUrlBtn.TextSize = 11
loadUrlBtn.Font = Enum.Font.GothamBold
loadUrlBtn.ZIndex = 24
loadUrlBtn.Parent = urlLoaderCard

local loadUrlCorner = Instance.new("UICorner")
loadUrlCorner.CornerRadius = UDim.new(0, 4)
loadUrlCorner.Parent = loadUrlBtn

loadUrlBtn.MouseButton1Click:Connect(function()
	executeFromUrl(directUrlBox.Text)
end)

local execCard = Instance.new("Frame")
execCard.Size = UDim2.new(1, -6, 0, 174)
execCard.BackgroundColor3 = activeTheme.Row
execCard.BorderSizePixel = 0
execCard.ZIndex = 23
execCard.Parent = scriptsContainer
table.insert(rowFrames, execCard)

local execCardCorner = Instance.new("UICorner")
execCardCorner.CornerRadius = UDim.new(0, 6)
execCardCorner.Parent = execCard
table.insert(rowCorners, execCardCorner)

local scriptInput = Instance.new("TextBox")
scriptInput.Size = UDim2.new(1, -16, 0, 122)
scriptInput.Position = UDim2.new(0, 8, 0, 8)
scriptInput.BackgroundColor3 = activeTheme.Control
scriptInput.BorderSizePixel = 0
scriptInput.Text = sampleLua
scriptInput.TextColor3 = activeTheme.Text
scriptInput.TextSize = 11
scriptInput.Font = Enum.Font.Code
scriptInput.TextXAlignment = Enum.TextXAlignment.Left
scriptInput.TextYAlignment = Enum.TextYAlignment.Top
scriptInput.ClearTextOnFocus = false
scriptInput.MultiLine = true
scriptInput.ZIndex = 24
scriptInput.Parent = execCard
table.insert(rowLabels, scriptInput)

local execInputCorner = Instance.new("UICorner")
execInputCorner.CornerRadius = UDim.new(0, 4)
execInputCorner.Parent = scriptInput

local runExecBtn = Instance.new("TextButton")
runExecBtn.Size = UDim2.new(0.32, -4, 0, 28)
runExecBtn.Position = UDim2.new(0, 8, 0, 138)
runExecBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
runExecBtn.Text = "Execute"
runExecBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
runExecBtn.TextSize = 11
runExecBtn.Font = Enum.Font.GothamBold
runExecBtn.ZIndex = 24
runExecBtn.Parent = execCard

local runExecCorner = Instance.new("UICorner")
runExecCorner.CornerRadius = UDim.new(0, 4)
runExecCorner.Parent = runExecBtn

local clearExecBtn = Instance.new("TextButton")
clearExecBtn.Size = UDim2.new(0.32, -4, 0, 28)
clearExecBtn.Position = UDim2.new(0.34, 2, 0, 138)
clearExecBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
clearExecBtn.Text = "Clear"
clearExecBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
clearExecBtn.TextSize = 11
clearExecBtn.Font = Enum.Font.GothamBold
clearExecBtn.ZIndex = 24
clearExecBtn.Parent = execCard

local clearExecCorner = Instance.new("UICorner")
clearExecCorner.CornerRadius = UDim.new(0, 4)
clearExecCorner.Parent = clearExecBtn

local sampleExecBtn = Instance.new("TextButton")
sampleExecBtn.Size = UDim2.new(0.32, -4, 0, 28)
sampleExecBtn.Position = UDim2.new(0.68, -4, 0, 138)
sampleExecBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
sampleExecBtn.Text = "Sample"
sampleExecBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
sampleExecBtn.TextSize = 11
sampleExecBtn.Font = Enum.Font.GothamBold
sampleExecBtn.ZIndex = 24
sampleExecBtn.Parent = execCard

local sampleExecCorner = Instance.new("UICorner")
sampleExecCorner.CornerRadius = UDim.new(0, 4)
sampleExecCorner.Parent = sampleExecBtn

runExecBtn.MouseButton1Click:Connect(function()
	executeLuaSource(scriptInput.Text)
end)

clearExecBtn.MouseButton1Click:Connect(function()
	scriptInput.Text = ""
end)

sampleExecBtn.MouseButton1Click:Connect(function()
	scriptInput.Text = sampleLua
end)

local addScriptCard = Instance.new("Frame")
addScriptCard.Size = UDim2.new(1, -6, 0, 134)
addScriptCard.BackgroundColor3 = activeTheme.Row
addScriptCard.BorderSizePixel = 0
addScriptCard.ZIndex = 23
addScriptCard.Parent = scriptsContainer
table.insert(rowFrames, addScriptCard)

local addCardCorner = Instance.new("UICorner")
addCardCorner.CornerRadius = UDim.new(0, 6)
addCardCorner.Parent = addScriptCard
table.insert(rowCorners, addCardCorner)

local newScriptNameBox = Instance.new("TextBox")
newScriptNameBox.Size = UDim2.new(1, -16, 0, 26)
newScriptNameBox.Position = UDim2.new(0, 8, 0, 8)
newScriptNameBox.BackgroundColor3 = activeTheme.Control
newScriptNameBox.BorderSizePixel = 0
newScriptNameBox.PlaceholderText = "Nama Script (contoh: Auto Farm / Fly)"
newScriptNameBox.Text = ""
newScriptNameBox.TextColor3 = activeTheme.Text
newScriptNameBox.PlaceholderColor3 = activeTheme.SubText
newScriptNameBox.TextSize = 11
newScriptNameBox.Font = Enum.Font.GothamMedium
newScriptNameBox.ClearTextOnFocus = false
newScriptNameBox.ZIndex = 24
newScriptNameBox.Parent = addScriptCard
table.insert(rowLabels, newScriptNameBox)

local nameBoxCorner = Instance.new("UICorner")
nameBoxCorner.CornerRadius = UDim.new(0, 4)
nameBoxCorner.Parent = newScriptNameBox

local newScriptSrcBox = Instance.new("TextBox")
newScriptSrcBox.Size = UDim2.new(1, -16, 0, 54)
newScriptSrcBox.Position = UDim2.new(0, 8, 0, 40)
newScriptSrcBox.BackgroundColor3 = activeTheme.Control
newScriptSrcBox.BorderSizePixel = 0
newScriptSrcBox.PlaceholderText = "Tempel Link URL Loader (https://...) atau Kode Lua di sini..."
newScriptSrcBox.Text = ""
newScriptSrcBox.TextColor3 = activeTheme.Text
newScriptSrcBox.PlaceholderColor3 = activeTheme.SubText
newScriptSrcBox.TextSize = 11
newScriptSrcBox.Font = Enum.Font.Code
newScriptSrcBox.TextXAlignment = Enum.TextXAlignment.Left
newScriptSrcBox.TextYAlignment = Enum.TextYAlignment.Top
newScriptSrcBox.ClearTextOnFocus = false
newScriptSrcBox.MultiLine = true
newScriptSrcBox.ZIndex = 24
newScriptSrcBox.Parent = addScriptCard
table.insert(rowLabels, newScriptSrcBox)

local srcBoxCorner = Instance.new("UICorner")
srcBoxCorner.CornerRadius = UDim.new(0, 4)
srcBoxCorner.Parent = newScriptSrcBox

local addScriptBtn = Instance.new("TextButton")
addScriptBtn.Size = UDim2.new(0.56, -4, 0, 26)
addScriptBtn.Position = UDim2.new(0, 8, 0, 100)
addScriptBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
addScriptBtn.Text = "+ Tambah Ke URL Loader"
addScriptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
addScriptBtn.TextSize = 11
addScriptBtn.Font = Enum.Font.GothamBold
addScriptBtn.ZIndex = 24
addScriptBtn.Parent = addScriptCard

local addBtnCorner = Instance.new("UICorner")
addBtnCorner.CornerRadius = UDim.new(0, 4)
addBtnCorner.Parent = addScriptBtn

local copyFromExecBtn = Instance.new("TextButton")
copyFromExecBtn.Size = UDim2.new(0.44, -8, 0, 26)
copyFromExecBtn.Position = UDim2.new(0.56, 4, 0, 100)
copyFromExecBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
copyFromExecBtn.Text = "Ambil Dari Box"
copyFromExecBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyFromExecBtn.TextSize = 11
copyFromExecBtn.Font = Enum.Font.GothamBold
copyFromExecBtn.ZIndex = 24
copyFromExecBtn.Parent = addScriptCard

local copyExecCorner = Instance.new("UICorner")
copyExecCorner.CornerRadius = UDim.new(0, 4)
copyExecCorner.Parent = copyFromExecBtn
refreshTabCanvasSize("Scripts")

local function runLoaderEntry(entry)
	if entry.Url and entry.Url ~= "" then
		executeFromUrl(entry.Url)
	elseif entry.Code and entry.Code ~= "" then
		executeLuaSource(entry.Code)
	else
		warn("Wolf-Menu V50 URL Loader: Belum ada URL atau Code pada '" .. tostring(entry.Name) .. "'")
	end
end

local function createScriptLoaderRow(entry)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 54)
	card.BackgroundColor3 = activeTheme.Row
	card.BorderSizePixel = 0
	card.ZIndex = 23
	card.Parent = scriptsContainer
	table.insert(rowFrames, card)

	local cCorner = Instance.new("UICorner")
	cCorner.CornerRadius = UDim.new(0, 6)
	cCorner.Parent = card
	table.insert(rowCorners, cCorner)

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(0.68, -12, 0, 22)
	nameLbl.Position = UDim2.new(0, 12, 0, 5)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = tostring(entry.Name or "Untitled Script")
	nameLbl.TextColor3 = activeTheme.Text
	nameLbl.TextSize = config.TextScale
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.ZIndex = 24
	nameLbl.Parent = card
	table.insert(rowLabels, nameLbl)

	local descLbl = Instance.new("TextLabel")
	descLbl.Size = UDim2.new(0.68, -12, 0, 18)
	descLbl.Position = UDim2.new(0, 12, 0, 28)
	descLbl.BackgroundTransparency = 1
	descLbl.Text = tostring(entry.Desc or "Siap dijalankan")
	descLbl.TextColor3 = activeTheme.SubText
	descLbl.TextSize = math.max(10, config.TextScale - 1)
	descLbl.Font = Enum.Font.Gotham
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.ZIndex = 24
	descLbl.Parent = card

	local loadBtn = Instance.new("TextButton")
	loadBtn.Size = UDim2.new(0, 96, 0, 28)
	loadBtn.Position = UDim2.new(1, -108, 0.5, -14)
	loadBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
	loadBtn.Text = "Load & Run"
	loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	loadBtn.TextSize = 11
	loadBtn.Font = Enum.Font.GothamBold
	loadBtn.ZIndex = 24
	loadBtn.Parent = card

	local lCorner = Instance.new("UICorner")
	lCorner.CornerRadius = UDim.new(0, 5)
	lCorner.Parent = loadBtn

	loadBtn.MouseButton1Click:Connect(function()
		runLoaderEntry(entry)
	end)
	refreshTabCanvasSize("Scripts")
end

local function registerDynamicScript(name, sourceOrUrl, customDesc)
	if type(sourceOrUrl) ~= "string" or sourceOrUrl == "" then
		warn("Wolf-Menu V50 registerDynamicScript: sourceOrUrl kosong.")
		return nil
	end
	local titleText = (type(name) == "string" and name ~= "") and name or ("Custom Script #" .. tostring(#scriptLoaderItems + 1))
	local isUrl = (string.sub(sourceOrUrl, 1, 7) == "http://") or (string.sub(sourceOrUrl, 1, 8) == "https://")
	local newItem = {
		Name = titleText,
		Desc = customDesc or (isUrl and ("URL Loader: " .. sourceOrUrl) or "Custom Lua Code (Siap dijalankan)"),
		Url = isUrl and sourceOrUrl or "",
		Code = (not isUrl) and sourceOrUrl or ""
	}
	table.insert(scriptLoaderItems, newItem)
	createScriptLoaderRow(newItem)
	applyAllUISettings()
	return newItem
end

_G.WolfAddScript = registerDynamicScript
_G.WolfMenu = _G.WolfMenu or {}
_G.WolfMenu.AddScript = registerDynamicScript

copyFromExecBtn.MouseButton1Click:Connect(function()
	if scriptInput.Text ~= "" then
		newScriptSrcBox.Text = scriptInput.Text
		if newScriptNameBox.Text == "" then
			newScriptNameBox.Text = "Custom Script #" .. tostring(#scriptLoaderItems + 1)
		end
	end
end)

addScriptBtn.MouseButton1Click:Connect(function()
	local rawSrc = newScriptSrcBox.Text
	if rawSrc == "" then return end
	registerDynamicScript(newScriptNameBox.Text, rawSrc, nil)
	newScriptNameBox.Text = ""
	newScriptSrcBox.Text = ""
end)

for _, item in ipairs(scriptLoaderItems) do
	createScriptLoaderRow(item)
end

-- 10. TAB SHORTCUT BUTTON
createSectionHeader("Shortcut", "SHORTCUT BUTTON BULAT")
createToggle("Shortcut", "Shortcut Aimbot + Wall Check", false, function(v)
	config.ShortcutAimbot = v
	syncShortcutCircles()
end)
createToggle("Shortcut", "Shortcut Aimbot NPC + Wall Check", false, function(v)
	config.ShortcutNPCAimbot = v
	syncShortcutCircles()
end)
createToggle("Shortcut", "Lock Shortcut Bulat", false, function(v)
	config.LockShortcutCircle = v
	syncShortcutCircles()
end)

-- 11. TAB CREDITS
local creditsContainer = tabContainers["Credits"]

local function createCreditEditor(fieldTitle, defaultValue, multiline)
	local boxWrap = Instance.new("Frame")
	boxWrap.Size = UDim2.new(1, -6, 0, multiline and 92 or 54)
	boxWrap.BackgroundColor3 = activeTheme.Row
	boxWrap.BorderSizePixel = 0
	boxWrap.ZIndex = 23
	boxWrap.Parent = creditsContainer
	table.insert(rowFrames, boxWrap)

	local wrapCorner = Instance.new("UICorner")
	wrapCorner.CornerRadius = UDim.new(0, 6)
	wrapCorner.Parent = boxWrap
	table.insert(rowCorners, wrapCorner)

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, -20, 0, 18)
	titleLbl.Position = UDim2.new(0, 10, 0, 4)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = fieldTitle
	titleLbl.TextColor3 = activeTheme.Accent
	titleLbl.TextSize = 11
	titleLbl.Font = Enum.Font.GothamBold
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.ZIndex = 24
	titleLbl.Parent = boxWrap

	local inputBox = Instance.new("TextBox")
	inputBox.Size = UDim2.new(1, -20, 0, multiline and 60 or 24)
	inputBox.Position = UDim2.new(0, 10, 0, 24)
	inputBox.BackgroundColor3 = activeTheme.Control
	inputBox.BorderSizePixel = 0
	inputBox.Text = defaultValue
	inputBox.TextColor3 = activeTheme.Text
	inputBox.TextSize = 11
	inputBox.Font = Enum.Font.Code
	inputBox.TextXAlignment = Enum.TextXAlignment.Left
	inputBox.TextYAlignment = multiline and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
	inputBox.ClearTextOnFocus = false
	inputBox.MultiLine = multiline
	inputBox.ZIndex = 24
	inputBox.Parent = boxWrap

	local inputCorner = Instance.new("UICorner")
	inputCorner.CornerRadius = UDim.new(0, 4)
	inputCorner.Parent = inputBox

	refreshTabCanvasSize("Credits")
	return inputBox
end

createCreditEditor("Nama Pembuat", "Isi Nama Pembuat Kamu Di Sini", false)
createCreditEditor("Link Discord", "https://discord.gg/isi-link-discord-kamu", false)
createCreditEditor("Link Website", "https://isi-link-website-kamu.com", false)
createCreditEditor("Catatan / Info Tambahan", "Wolf-Menu V50 - Edit info tambahan di sini sesuai kebutuhan.", true)

refreshAllTabCanvasSizes()

-- ================= BUKA / TUTUP UI =================
local function setMenuVisible(nextVis)
	mainFrame.Visible = nextVis
	if nextVis then
		updateResponsiveScale()
		refreshAllTabCanvasSizes()
	end
end

openButton.MouseButton1Click:Connect(function()
	setMenuVisible(not mainFrame.Visible)
end)

openButton.Activated:Connect(function()
	setMenuVisible(not mainFrame.Visible)
end)

closeButton.MouseButton1Click:Connect(function()
	setMenuVisible(false)
end)

closeButton.Activated:Connect(function()
	setMenuVisible(false)
end)

updateResponsiveScale()

-- ================= SISTEM ESP PLAYER & ESP NPC LENGKAP =================
local fovFrame = Instance.new("Frame")
fovFrame.Name = "FOVArea"
fovFrame.AnchorPoint = Vector2.new(0.5, 0.5)
fovFrame.BackgroundTransparency = 1
fovFrame.Visible = false
fovFrame.Parent = screenGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovFrame

local fovStroke = Instance.new("UIStroke")
fovStroke.Thickness = config.FOVThickness
fovStroke.Parent = fovFrame

local espFolder = Instance.new("Folder")
espFolder.Name = "WolfMenuESPContainer"
espFolder.Parent = screenGui

local npcEspFolder = Instance.new("Folder")
npcEspFolder.Name = "WolfMenuESPNPCContainer"
npcEspFolder.Parent = screenGui

local chamsFolder = Instance.new("Folder")
chamsFolder.Name = "WolfMenuESPChams"
chamsFolder.Parent = safeParent

local skeletonPairs = {
	{"Head", "UpperTorso"},
	{"Head", "Torso"},
	{"UpperTorso", "LowerTorso"},
	{"UpperTorso", "LeftUpperArm"},
	{"LeftUpperArm", "LeftLowerArm"},
	{"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"},
	{"RightUpperArm", "RightLowerArm"},
	{"RightLowerArm", "RightHand"},
	{"LowerTorso", "LeftUpperLeg"},
	{"LeftUpperLeg", "LeftLowerLeg"},
	{"LeftLowerLeg", "LeftFoot"},
	{"LowerTorso", "RightUpperLeg"},
	{"RightUpperLeg", "RightLowerLeg"},
	{"RightLowerLeg", "RightFoot"},
	{"Torso", "Left Arm"},
	{"Torso", "Right Arm"},
	{"Torso", "Left Leg"},
	{"Torso", "Right Leg"}
}

local espCache = {}
local npcEspCache = {}

local function createEntityESPVisuals(parentFolder, prefixName, includeChams)
	local holder = Instance.new("Folder")
	holder.Name = prefixName .. "_ESP"
	holder.Parent = parentFolder

	local boxOutline = Instance.new("Frame")
	boxOutline.Name = "BoxOutline"
	boxOutline.AnchorPoint = Vector2.new(0, 0)
	boxOutline.BackgroundTransparency = 1
	boxOutline.BorderSizePixel = 0
	boxOutline.ZIndex = 10
	boxOutline.Visible = false
	boxOutline.Parent = holder

	local boxOutlineStroke = Instance.new("UIStroke")
	boxOutlineStroke.Color = Color3.fromRGB(0, 0, 0)
	boxOutlineStroke.Thickness = config.ESPBoxStroke + 2
	boxOutlineStroke.Parent = boxOutline

	local box = Instance.new("Frame")
	box.AnchorPoint = Vector2.new(0, 0)
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.ZIndex = 11
	box.Visible = false
	box.Parent = holder

	local boxStroke = Instance.new("UIStroke")
	boxStroke.Thickness = config.ESPBoxStroke
	boxStroke.Parent = box

	local corners = {}
	for i = 1, 8 do
		local cBar = Instance.new("Frame")
		cBar.BorderSizePixel = 0
		cBar.ZIndex = 11
		cBar.Visible = false
		cBar.Parent = holder
		corners[i] = cBar
	end

	local hpBg = Instance.new("Frame")
	hpBg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	hpBg.BorderSizePixel = 0
	hpBg.ZIndex = 11
	hpBg.Visible = false
	hpBg.Parent = holder

	local hpFill = Instance.new("Frame")
	hpFill.BorderSizePixel = 0
	hpFill.ZIndex = 12
	hpFill.Parent = hpBg

	local hpText = Instance.new("TextLabel")
	hpText.Size = UDim2.new(0, 68, 0, 14)
	hpText.AnchorPoint = Vector2.new(1, 0.5)
	hpText.BackgroundTransparency = 1
	hpText.TextSize = math.max(9, config.ESPTextSize - 1)
	hpText.Font = Enum.Font.GothamBold
	hpText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	hpText.TextStrokeTransparency = 0.25
	hpText.TextXAlignment = Enum.TextXAlignment.Right
	hpText.ZIndex = 12
	hpText.Visible = false
	hpText.Parent = holder

	local nameTag = Instance.new("TextLabel")
	nameTag.Size = UDim2.new(0, 220, 0, 18)
	nameTag.AnchorPoint = Vector2.new(0.5, 1)
	nameTag.BackgroundTransparency = 1
	nameTag.TextSize = config.ESPTextSize
	nameTag.Font = Enum.Font.GothamBold
	nameTag.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	nameTag.TextStrokeTransparency = 0.25
	nameTag.ZIndex = 12
	nameTag.Visible = false
	nameTag.Parent = holder

	local metaTag = Instance.new("TextLabel")
	metaTag.Size = UDim2.new(0, 220, 0, 16)
	metaTag.AnchorPoint = Vector2.new(0.5, 0)
	metaTag.BackgroundTransparency = 1
	metaTag.TextSize = math.max(9, config.ESPTextSize - 1)
	metaTag.Font = Enum.Font.GothamMedium
	metaTag.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	metaTag.TextStrokeTransparency = 0.3
	metaTag.ZIndex = 12
	metaTag.Visible = false
	metaTag.Parent = holder

	local arrowTag = Instance.new("TextLabel")
	arrowTag.Size = UDim2.new(0, 24, 0, 24)
	arrowTag.AnchorPoint = Vector2.new(0.5, 0.5)
	arrowTag.BackgroundTransparency = 1
	arrowTag.Text = "➤"
	arrowTag.TextSize = 16
	arrowTag.Font = Enum.Font.GothamBold
	arrowTag.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	arrowTag.TextStrokeTransparency = 0.3
	arrowTag.ZIndex = 12
	arrowTag.Visible = false
	arrowTag.Parent = holder

	local headDot = Instance.new("Frame")
	headDot.Size = UDim2.new(0, 8, 0, 8)
	headDot.AnchorPoint = Vector2.new(0.5, 0.5)
	headDot.BorderSizePixel = 0
	headDot.ZIndex = 12
	headDot.Visible = false
	headDot.Parent = holder
	local hdCorner = Instance.new("UICorner")
	hdCorner.CornerRadius = UDim.new(1, 0)
	hdCorner.Parent = headDot

	local snapRing = Instance.new("Frame")
	snapRing.Name = "SnapRing"
	snapRing.Size = UDim2.new(0, 22, 0, 22)
	snapRing.AnchorPoint = Vector2.new(0.5, 0.5)
	snapRing.BackgroundTransparency = 1
	snapRing.BorderSizePixel = 0
	snapRing.ZIndex = 11
	snapRing.Visible = false
	snapRing.Parent = holder
	local snapCorner = Instance.new("UICorner")
	snapCorner.CornerRadius = UDim.new(1, 0)
	snapCorner.Parent = snapRing
	local snapStroke = Instance.new("UIStroke")
	snapStroke.Thickness = 1.5
	snapStroke.Parent = snapRing

	local visDot = Instance.new("Frame")
	visDot.Name = "VisibilityDot"
	visDot.Size = UDim2.new(0, 7, 0, 7)
	visDot.AnchorPoint = Vector2.new(0.5, 0.5)
	visDot.BorderSizePixel = 0
	visDot.ZIndex = 13
	visDot.Visible = false
	visDot.Parent = holder
	local visCorner = Instance.new("UICorner")
	visCorner.CornerRadius = UDim.new(1, 0)
	visCorner.Parent = visDot

	local tracerOutline = Instance.new("Frame")
	tracerOutline.Name = "TracerOutline"
	tracerOutline.AnchorPoint = Vector2.new(0.5, 0.5)
	tracerOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tracerOutline.BorderSizePixel = 0
	tracerOutline.ZIndex = 9
	tracerOutline.Visible = false
	tracerOutline.Parent = holder

	local tracer = Instance.new("Frame")
	tracer.Name = "TracerLine"
	tracer.AnchorPoint = Vector2.new(0.5, 0.5)
	tracer.BorderSizePixel = 0
	tracer.ZIndex = 10
	tracer.Visible = false
	tracer.Parent = holder

	local lookLine = Instance.new("Frame")
	lookLine.Name = "LookLine"
	lookLine.AnchorPoint = Vector2.new(0.5, 0.5)
	lookLine.BorderSizePixel = 0
	lookLine.ZIndex = 10
	lookLine.Visible = false
	lookLine.Parent = holder

	local boneLines = {}
	for i = 1, #skeletonPairs do
		local bLine = Instance.new("Frame")
		bLine.AnchorPoint = Vector2.new(0.5, 0.5)
		bLine.BorderSizePixel = 0
		bLine.ZIndex = 10
		bLine.Visible = false
		bLine.Parent = holder
		boneLines[i] = bLine
	end

	local highlight = nil
	if includeChams then
		highlight = Instance.new("Highlight")
		highlight.Name = prefixName .. "_Chams"
		highlight.FillTransparency = config.ESPFillAlpha
		highlight.OutlineTransparency = 0
		highlight.OutlineColor = Color3.fromRGB(0, 220, 255)
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Enabled = false
		highlight.Parent = chamsFolder
	end

	return {
		Holder = holder,
		Box = box,
		BoxOutline = boxOutline,
		BoxOutlineStroke = boxOutlineStroke,
		BoxStroke = boxStroke,
		Corners = corners,
		HpBg = hpBg,
		HpFill = hpFill,
		HpText = hpText,
		NameTag = nameTag,
		MetaTag = metaTag,
		ArrowTag = arrowTag,
		HeadDot = headDot,
		SnapRing = snapRing,
		SnapStroke = snapStroke,
		VisDot = visDot,
		Tracer = tracer,
		TracerOutline = tracerOutline,
		LookLine = lookLine,
		BoneLines = boneLines,
		Highlight = highlight
	}
end

local function hideESPObjects(entry)
	if not entry then return end
	entry.Box.Visible = false
	if entry.BoxOutline then entry.BoxOutline.Visible = false end
	for _, c in ipairs(entry.Corners) do c.Visible = false end
	entry.HpBg.Visible = false
	entry.HpText.Visible = false
	entry.NameTag.Visible = false
	entry.MetaTag.Visible = false
	entry.ArrowTag.Visible = false
	entry.HeadDot.Visible = false
	if entry.SnapRing then entry.SnapRing.Visible = false end
	if entry.VisDot then entry.VisDot.Visible = false end
	entry.Tracer.Visible = false
	if entry.TracerOutline then entry.TracerOutline.Visible = false end
	if entry.LookLine then entry.LookLine.Visible = false end
	for _, l in ipairs(entry.BoneLines) do l.Visible = false end
	if entry.Highlight then
		entry.Highlight.Enabled = false
		entry.Highlight.Adornee = nil
	end
end

local function getOrCreateESP(targetPlayer)
	if espCache[targetPlayer] then
		return espCache[targetPlayer]
	end
	local entry = createEntityESPVisuals(espFolder, targetPlayer.Name, true)
	espCache[targetPlayer] = entry
	return entry
end

local function getOrCreateNPCESP(npcModel)
	if npcEspCache[npcModel] then
		return npcEspCache[npcModel]
	end
	local entry = createEntityESPVisuals(npcEspFolder, npcModel.Name, true)
	npcEspCache[npcModel] = entry
	return entry
end

local function removeESPPlayer(targetPlayer)
	local entry = espCache[targetPlayer]
	if entry then
		entry.Holder:Destroy()
		if entry.Highlight then entry.Highlight:Destroy() end
		espCache[targetPlayer] = nil
	end
end

local function updateServerPlayerCountUI()
	local total = #Players:GetPlayers()
	local maxP = Players.MaxPlayers
	playerCountLabel.Text = "Jumlah Pemain di Server: " .. tostring(total) .. " / " .. tostring(maxP)
	toolPlayerCountLabel.Text = "Jumlah Pemain: " .. tostring(total) .. " / " .. tostring(maxP)
	refreshSpectatePlayerList()
end

Players.PlayerRemoving:Connect(function(p)
	removeESPPlayer(p)
	updateServerPlayerCountUI()
end)

Players.PlayerAdded:Connect(function()
	updateServerPlayerCountUI()
end)

local function getCharacterAnchorPart(char)
	if not char then return nil end
	return char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("UpperTorso")
		or char:FindFirstChild("Torso")
		or char:FindFirstChild("Head")
		or char:FindFirstChildWhichIsA("BasePart")
end

local function projectWorldToScreen(cam, worldPos)
	local rel = cam.CFrame:PointToObjectSpace(worldPos)
	local inFront = (rel.Z < -0.05)
	local screenPos, onScreen = cam:WorldToViewportPoint(worldPos)
	local vp = cam.ViewportSize
	local withinMargin = screenPos.X >= -120 and screenPos.X <= (vp.X + 120)
		and screenPos.Y >= -120 and screenPos.Y <= (vp.Y + 120)
	return screenPos, inFront and (onScreen or withinMargin)
end

local function updateLineFrame(frameObj, p1, p2, color, thickness)
	local dx = p2.X - p1.X
	local dy = p2.Y - p1.Y
	local dist = math.sqrt(dx * dx + dy * dy)
	if dist < 2 then
		frameObj.Visible = false
		return false
	end
	local midX = (p1.X + p2.X) * 0.5
	local midY = (p1.Y + p2.Y) * 0.5
	local thick = math.max(1, thickness or 1.5)
	frameObj.AnchorPoint = Vector2.new(0.5, 0.5)
	frameObj.Size = UDim2.new(0, dist, 0, thick)
	frameObj.Position = UDim2.new(0, midX, 0, midY)
	frameObj.Rotation = math.deg(math.atan2(dy, dx))
	frameObj.BackgroundColor3 = color
	frameObj.Visible = true
	return true
end

local function updateTracerVisual(cam, entry, targetScreenPt, isTargetOnScreen, espColor, dist)
	if not entry or not entry.Tracer then return end
	local maxTracerDist = config.ESPTracerMaxDist or 1200
	local vpW, vpH = cam.ViewportSize.X, cam.ViewportSize.Y

	if not isTargetOnScreen or (dist ~= nil and dist > maxTracerDist) then
		entry.Tracer.Visible = false
		if entry.TracerOutline then entry.TracerOutline.Visible = false end
		return
	end

	local clampedX = math.clamp(targetScreenPt.X, 0, vpW)
	local clampedY = math.clamp(targetScreenPt.Y, 0, vpH)
	local targetPt = Vector2.new(clampedX, clampedY)

	local originPt
	if config.TracerOrigin == "Center" then
		originPt = Vector2.new(vpW * 0.5, vpH * 0.5)
	elseif config.TracerOrigin == "Top" then
		originPt = Vector2.new(vpW * 0.5, 0)
	else
		originPt = Vector2.new(vpW * 0.5, vpH)
	end

	local thick = math.clamp(config.TracerThickness or 2, 1, 5)
	local drawn = updateLineFrame(entry.Tracer, originPt, targetPt, espColor, thick)

	if entry.TracerOutline then
		if drawn and config.TracerOutline then
			updateLineFrame(entry.TracerOutline, originPt, targetPt, Color3.fromRGB(0, 0, 0), thick + 2)
		else
			entry.TracerOutline.Visible = false
		end
	end
end

local function isTeammate(targetPlayer)
	if not config.TeamCheck or not targetPlayer or targetPlayer == player then
		return false
	end
	if player.Team and targetPlayer.Team then
		if player.Team == targetPlayer.Team then
			return true
		end
	end
	if player.TeamColor and targetPlayer.TeamColor then
		if player.TeamColor == targetPlayer.TeamColor then
			return true
		end
	end
	local myChar = player.Character
	local theirChar = targetPlayer.Character
	if myChar and theirChar then
		local myTeamAttr = myChar:GetAttribute("Team")
		local theirTeamAttr = theirChar:GetAttribute("Team")
		if myTeamAttr ~= nil and theirTeamAttr ~= nil and myTeamAttr == theirTeamAttr then
			return true
		end
	end
	return false
end

local function getActiveESPColor(targetPlayer)
	if config.RainbowMode then
		return Color3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1)
	end
	if targetPlayer and config.ESPTeamColor and targetPlayer.TeamColor then
		return targetPlayer.TeamColor.Color
	end
	return paletteColors[config.ESPColor] or paletteColors.NeonBlue
end

local function getEquippedToolName(char)
	if not char then return nil end
	local tool = char:FindFirstChildWhichIsA("Tool")
	return tool and tool.Name or nil
end

local function getHumanoidStateLabel(hum)
	if not hum then return nil end
	local st = hum:GetState()
	if st == Enum.HumanoidStateType.Jumping or st == Enum.HumanoidStateType.Freefall then
		return "Air"
	elseif st == Enum.HumanoidStateType.Swimming then
		return "Swim"
	elseif st == Enum.HumanoidStateType.Seated then
		return "Sit"
	elseif hum.MoveDirection.Magnitude > 0.05 then
		return "Walk"
	end
	return "Idle"
end

local function getNPCRootPart(model)
	if not model or not model:IsA("Model") then return nil end
	return model:FindFirstChild("HumanoidRootPart")
		or model:FindFirstChild("UpperTorso")
		or model:FindFirstChild("Torso")
		or model:FindFirstChild("Head")
		or model.PrimaryPart
		or model:FindFirstChildWhichIsA("BasePart")
end

local function isValidNPCModel(model)
	if not model or not model:IsA("Model") or model == player.Character then
		return false
	end
	if model:IsDescendantOf(espFolder) or model:IsDescendantOf(npcEspFolder) or model:IsDescendantOf(chamsFolder) then
		return false
	end
	if Players:GetPlayerFromCharacter(model) then
		return false
	end
	local hum = model:FindFirstChildOfClass("Humanoid")
	local root = getNPCRootPart(model)
	if hum and hum.Health > 0 and root then
		return true
	end
	return false
end

local function getAllNPCModels()
	local list = {}
	local seen = {}
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("Humanoid") and desc.Parent and desc.Parent:IsA("Model") then
			local m = desc.Parent
			if not seen[m] and isValidNPCModel(m) then
				seen[m] = true
				table.insert(list, m)
			end
		end
	end
	return list
end

local function getNearestRenderedNPCSummary(cam, npcList)
	local totalNPC = #npcList
	if totalNPC == 0 then
		return "None", 0
	end
	local refPos = cam.CFrame.Position
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		refPos = hrp.Position
	end
	local nearestName = nil
	local nearestDist = math.huge
	for _, npcModel in ipairs(npcList) do
		local rootPart = getNPCRootPart(npcModel)
		if rootPart then
			local _, isRendered = projectWorldToScreen(cam, rootPart.Position)
			if isRendered then
				local d = (rootPart.Position - refPos).Magnitude
				if d < nearestDist then
					nearestDist = d
					nearestName = npcModel.Name
				end
			end
		end
	end
	if nearestName then
		return string.format("%s (%.1f)", nearestName, nearestDist), totalNPC
	end
	return "None", totalNPC
end

local function isPartClearLineOfSight(cam, part)
	if not cam or not part then return false end
	local origin = cam.CFrame.Position
	local direction = part.Position - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignoreList = {}
	if player.Character then table.insert(ignoreList, player.Character) end
	params.FilterDescendantsInstances = ignoreList
	local result = workspace:Raycast(origin, direction, params)
	if not result then return true end
	return result.Instance:IsDescendantOf(part.Parent)
end

local function renderEntityESP(cam, entry, char, anchorPart, hum, displayName, dist, opts)
	local espColor = getActiveESPColor(opts.PlayerObj)
	local textStrokeAlpha = config.ESPTextOutline and 0 or 0.25
	entry.NameTag.TextSize = config.ESPTextSize
	entry.NameTag.TextStrokeTransparency = textStrokeAlpha
	entry.MetaTag.TextSize = math.max(9, config.ESPTextSize - 1)
	entry.MetaTag.TextStrokeTransparency = config.ESPTextOutline and 0 or 0.3
	entry.HpText.TextSize = math.max(9, config.ESPTextSize - 1)
	entry.HpText.TextStrokeTransparency = textStrokeAlpha
	entry.ArrowTag.TextStrokeTransparency = config.ESPTextOutline and 0 or 0.3
	entry.BoxStroke.Thickness = config.ESPBoxStroke
	if entry.BoxOutlineStroke then
		entry.BoxOutlineStroke.Thickness = config.ESPBoxStroke + 2
	end

	if entry.Highlight then
		if opts.Chams then
			entry.Highlight.Adornee = char
			entry.Highlight.FillColor = espColor
			entry.Highlight.FillTransparency = config.ESPFillAlpha
			entry.Highlight.OutlineColor = espColor
			entry.Highlight.Enabled = true
		else
			entry.Highlight.Enabled = false
			entry.Highlight.Adornee = nil
		end
	end

	local headPart = char:FindFirstChild("Head")
	local focusWorldPos = anchorPart.Position
	local rootPos, isInView = projectWorldToScreen(cam, focusWorldPos)
	local relVec = cam.CFrame:PointToObjectSpace(focusWorldPos)

	if not isInView then
		entry.Box.Visible = false
		if entry.BoxOutline then entry.BoxOutline.Visible = false end
		for _, c in ipairs(entry.Corners) do c.Visible = false end
		entry.HpBg.Visible = false
		entry.HpText.Visible = false
		entry.NameTag.Visible = false
		entry.MetaTag.Visible = false
		entry.HeadDot.Visible = false
		if entry.SnapRing then entry.SnapRing.Visible = false end
		if entry.VisDot then entry.VisDot.Visible = false end
		entry.Tracer.Visible = false
		if entry.TracerOutline then entry.TracerOutline.Visible = false end
		if entry.LookLine then entry.LookLine.Visible = false end
		for _, l in ipairs(entry.BoneLines) do l.Visible = false end

		if opts.Arrows then
			local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
			local angleRad = math.atan2(relVec.Y, relVec.X)
			if relVec.Z > 0 then
				angleRad = angleRad + math.pi
			end
			local radius = math.min(cam.ViewportSize.X, cam.ViewportSize.Y) * 0.36
			local arrowPos = center + Vector2.new(math.cos(angleRad), math.sin(angleRad)) * radius
			entry.ArrowTag.Position = UDim2.new(0, arrowPos.X, 0, arrowPos.Y)
			entry.ArrowTag.Rotation = math.deg(angleRad)
			entry.ArrowTag.TextColor3 = espColor
			entry.ArrowTag.Visible = true
		else
			entry.ArrowTag.Visible = false
		end
		return
	end

	entry.ArrowTag.Visible = false
	local topWorld = (headPart and (headPart.Position + Vector3.new(0, 1.1, 0))) or (anchorPart.Position + Vector3.new(0, 2.8, 0))
	local bottomWorld = anchorPart.Position - Vector3.new(0, 3.2, 0)
	local topScreen = cam:WorldToViewportPoint(topWorld)
	local bottomScreen = cam:WorldToViewportPoint(bottomWorld)

	local rawH = math.abs(bottomScreen.Y - topScreen.Y)
	local boxH = math.clamp(rawH, 24, 360)
	local boxW = math.clamp(boxH * 0.58, 16, 240)
	local centerX = rootPos.X
	local centerY = rootPos.Y
	local boxX = centerX - (boxW * 0.5)
	local boxY = math.min(topScreen.Y, bottomScreen.Y)
	if rawH < 24 then
		boxY = centerY - (boxH * 0.5)
	end

	local fillActive = opts.BoxFill or config.ESPBoxFill
	if opts.Box then
		entry.Box.Position = UDim2.new(0, boxX, 0, boxY)
		entry.Box.Size = UDim2.new(0, boxW, 0, boxH)
		entry.Box.BackgroundColor3 = espColor
		entry.Box.BackgroundTransparency = fillActive and math.clamp(config.ESPFillAlpha, 0.15, 0.9) or 1
		entry.BoxStroke.Color = espColor
		entry.Box.Visible = true

		if entry.BoxOutline then
			if opts.BoxOutline then
				entry.BoxOutline.Position = UDim2.new(0, boxX, 0, boxY)
				entry.BoxOutline.Size = UDim2.new(0, boxW, 0, boxH)
				entry.BoxOutline.Visible = true
			else
				entry.BoxOutline.Visible = false
			end
		end
	else
		entry.Box.Visible = false
		if entry.BoxOutline then entry.BoxOutline.Visible = false end
	end

	if opts.CornerBox then
		local lenW = math.max(4, boxW * 0.25)
		local lenH = math.max(4, boxH * 0.25)
		local t = 2
		local segs = {
			{boxX, boxY, lenW, t}, {boxX, boxY, t, lenH},
			{boxX + boxW - lenW, boxY, lenW, t}, {boxX + boxW - t, boxY, t, lenH},
			{boxX, boxY + boxH - t, lenW, t}, {boxX, boxY + boxH - lenH, t, lenH},
			{boxX + boxW - lenW, boxY + boxH - t, lenW, t}, {boxX + boxW - t, boxY + boxH - lenH, t, lenH}
		}
		for i = 1, 8 do
			local cBar = entry.Corners[i]
			local s = segs[i]
			cBar.Position = UDim2.new(0, s[1], 0, s[2])
			cBar.Size = UDim2.new(0, s[3], 0, s[4])
			cBar.BackgroundColor3 = espColor
			cBar.Visible = true
		end
	else
		for _, c in ipairs(entry.Corners) do c.Visible = false end
	end

	if opts.Health and hum then
		local hpRatio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
		entry.HpBg.Position = UDim2.new(0, boxX - 7, 0, boxY)
		entry.HpBg.Size = UDim2.new(0, 4, 0, boxH)
		entry.HpFill.Position = UDim2.new(0, 0, 1 - hpRatio, 0)
		entry.HpFill.Size = UDim2.new(1, 0, hpRatio, 0)
		entry.HpFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpRatio), 220 * hpRatio, 50)
		entry.HpBg.Visible = true
	else
		entry.HpBg.Visible = false
	end

	if opts.HealthText and hum then
		local hpVal = math.max(0, math.floor(hum.Health + 0.5))
		entry.HpText.Text = tostring(hpVal) .. " HP"
		entry.HpText.Position = UDim2.new(0, boxX - 10, 0, boxY + (boxH * 0.5))
		entry.HpText.TextColor3 = Color3.fromRGB(160, 255, 180)
		entry.HpText.Visible = true
	else
		entry.HpText.Visible = false
	end

	local parts = {}
	if opts.Name then table.insert(parts, displayName) end
	if opts.Distance then table.insert(parts, "[" .. tostring(dist) .. "m]") end
	if #parts > 0 then
		entry.NameTag.Position = UDim2.new(0, centerX, 0, boxY - 2)
		entry.NameTag.Text = table.concat(parts, " ")
		entry.NameTag.TextColor3 = espColor
		entry.NameTag.Visible = true
	else
		entry.NameTag.Visible = false
	end

	local metaParts = {}
	if opts.ShowTool then
		local toolName = getEquippedToolName(char)
		if toolName then table.insert(metaParts, "Tool: " .. toolName) end
	end
	if opts.ShowState and hum then
		local stLabel = getHumanoidStateLabel(hum)
		if stLabel then table.insert(metaParts, stLabel) end
	end
	if #metaParts > 0 then
		entry.MetaTag.Position = UDim2.new(0, centerX, 0, boxY + boxH + 3)
		entry.MetaTag.Text = table.concat(metaParts, " | ")
		entry.MetaTag.TextColor3 = espColor
		entry.MetaTag.Visible = true
	else
		entry.MetaTag.Visible = false
	end

	if opts.HeadDot and headPart then
		local hPos, hInView = projectWorldToScreen(cam, headPart.Position)
		if hInView then
			entry.HeadDot.Position = UDim2.new(0, hPos.X, 0, hPos.Y)
			entry.HeadDot.BackgroundColor3 = espColor
			entry.HeadDot.Visible = true
		else
			entry.HeadDot.Visible = false
		end
	else
		entry.HeadDot.Visible = false
	end

	if opts.SnapRing and entry.SnapRing then
		local ringPx = math.clamp(math.floor(boxW * 0.36), 14, 34)
		entry.SnapRing.Size = UDim2.new(0, ringPx, 0, ringPx)
		entry.SnapRing.Position = UDim2.new(0, centerX, 0, boxY + (boxH * 0.5))
		if entry.SnapStroke then
			entry.SnapStroke.Color = espColor
		end
		entry.SnapRing.Visible = true
	elseif entry.SnapRing then
		entry.SnapRing.Visible = false
	end

	if opts.VisDot and entry.VisDot then
		local visTarget = headPart or anchorPart
		local clearSight = isPartClearLineOfSight(cam, visTarget)
		entry.VisDot.Position = UDim2.new(0, boxX + boxW - 4, 0, boxY + 4)
		entry.VisDot.BackgroundColor3 = clearSight and Color3.fromRGB(60, 255, 110) or Color3.fromRGB(255, 65, 65)
		entry.VisDot.Visible = true
	elseif entry.VisDot then
		entry.VisDot.Visible = false
	end

	if opts.Skeleton then
		for i, pair in ipairs(skeletonPairs) do
			local pA = char:FindFirstChild(pair[1])
			local pB = char:FindFirstChild(pair[2])
			local lineObj = entry.BoneLines[i]
			if pA and pB and pA:IsA("BasePart") and pB:IsA("BasePart") then
				local sA, vA = projectWorldToScreen(cam, pA.Position)
				local sB, vB = projectWorldToScreen(cam, pB.Position)
				if vA and vB then
					updateLineFrame(lineObj, Vector2.new(sA.X, sA.Y), Vector2.new(sB.X, sB.Y), espColor, 1.5)
				else
					lineObj.Visible = false
				end
			else
				lineObj.Visible = false
			end
		end
	else
		for _, l in ipairs(entry.BoneLines) do l.Visible = false end
	end

	if opts.LookLine and entry.LookLine then
		local lookOriginPart = headPart or anchorPart
		local lookDir = lookOriginPart.CFrame.LookVector
		local lineLen = math.clamp(config.LookLineLength or 8, 3, 25)
		local lookEndWorld = lookOriginPart.Position + (lookDir * lineLen)
		local sStart, vStart = projectWorldToScreen(cam, lookOriginPart.Position)
		local sEnd, vEnd = projectWorldToScreen(cam, lookEndWorld)
		if vStart and vEnd then
			updateLineFrame(entry.LookLine, Vector2.new(sStart.X, sStart.Y), Vector2.new(sEnd.X, sEnd.Y), Color3.fromRGB(255, 220, 60), 2)
		else
			entry.LookLine.Visible = false
		end
	elseif entry.LookLine then
		entry.LookLine.Visible = false
	end

	if opts.Tracer then
		local tracerTarget = Vector2.new(centerX, boxY + (boxH * 0.5))
		updateTracerVisual(cam, entry, tracerTarget, isInView, espColor, dist)
	else
		entry.Tracer.Visible = false
		if entry.TracerOutline then entry.TracerOutline.Visible = false end
	end
end

local function updateNPCESP(cam, npcList)
	local anyNPCESP = config.ESPNPCBox
		or config.ESPNPCBoxOutline
		or config.ESPNPCCornerBox
		or config.ESPNPCName
		or config.ESPNPCHealth
		or config.ESPNPCHealthText
		or config.ESPNPCBoxFill
		or config.ESPNPCDistance
		or config.ESPNPCSkeleton
		or config.ESPNPCTracer
		or config.ESPNPCLookLine
		or config.ESPNPCSnapRing
		or config.ESPNPCVisDot
		or config.ESPNPCChams
		or config.ESPNPCHeadDot
		or config.ESPNPCShowState
		or config.ESPNPCArrows

	local activeModels = {}
	local targets = anyNPCESP and (npcList or getAllNPCModels()) or {}
	local activeNPCCount = 0

	for _, npcModel in ipairs(targets) do
		activeModels[npcModel] = true
		local entry = getOrCreateNPCESP(npcModel)
		local rootPart = getNPCRootPart(npcModel)
		local hum = npcModel:FindFirstChildOfClass("Humanoid")
		local dist = rootPart and math.floor((cam.CFrame.Position - rootPart.Position).Magnitude) or math.huge

		if not anyNPCESP or not rootPart or not hum or hum.Health <= 0 or dist > config.ESPRadius then
			hideESPObjects(entry)
		else
			activeNPCCount += 1
			renderEntityESP(cam, entry, npcModel, rootPart, hum, npcModel.Name, dist, {
				PlayerObj = nil,
				Box = config.ESPNPCBox,
				BoxOutline = config.ESPNPCBoxOutline,
				CornerBox = config.ESPNPCCornerBox,
				Name = config.ESPNPCName,
				Health = config.ESPNPCHealth,
				HealthText = config.ESPNPCHealthText,
				BoxFill = config.ESPNPCBoxFill,
				Distance = config.ESPNPCDistance,
				Skeleton = config.ESPNPCSkeleton,
				Tracer = config.ESPNPCTracer,
				LookLine = config.ESPNPCLookLine,
				SnapRing = config.ESPNPCSnapRing,
				VisDot = config.ESPNPCVisDot,
				Chams = config.ESPNPCChams,
				HeadDot = config.ESPNPCHeadDot,
				ShowTool = false,
				ShowState = config.ESPNPCShowState,
				Arrows = config.ESPNPCArrows
			})
		end
	end

	for cachedModel, entry in pairs(npcEspCache) do
		if not activeModels[cachedModel] or not cachedModel.Parent then
			entry.Holder:Destroy()
			if entry.Highlight then entry.Highlight:Destroy() end
			npcEspCache[cachedModel] = nil
		end
	end

	return activeNPCCount
end

local function updateAllESP(npcList)
	local cam = getCam()
	if not cam then return end

	local activeNPCCount = updateNPCESP(cam, npcList)
	local activePlayerCount = 0

	local anyESP = config.ESPBoxEnabled
		or config.ESPBoxOutline
		or config.ESPCornerBox
		or config.ESPNameEnabled
		or config.ESPHealthEnabled
		or config.ESPHealthText
		or config.ESPBoxFill
		or config.ESPDistanceEnabled
		or config.ESPSkeletonEnabled
		or config.ESPTracerEnabled
		or config.ESPLookLine
		or config.ESPSnapRing
		or config.ESPVisDot
		or config.ESPChams
		or config.ESPHeadDot
		or config.ESPShowTool
		or config.ESPShowState
		or config.ESPArrows

	for _, targetPlayer in ipairs(Players:GetPlayers()) do
		if targetPlayer ~= player then
			local entry = getOrCreateESP(targetPlayer)
			local char = targetPlayer.Character
			local anchorPart = getCharacterAnchorPart(char)
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local dist = anchorPart and math.floor((cam.CFrame.Position - anchorPart.Position).Magnitude) or math.huge

			if not anyESP or not char or not anchorPart or isTeammate(targetPlayer) or dist > config.ESPRadius then
				hideESPObjects(entry)
			else
				activePlayerCount += 1
				renderEntityESP(cam, entry, char, anchorPart, hum, targetPlayer.Name, dist, {
					PlayerObj = targetPlayer,
					Box = config.ESPBoxEnabled,
					BoxOutline = config.ESPBoxOutline,
					CornerBox = config.ESPCornerBox,
					Name = config.ESPNameEnabled,
					Health = config.ESPHealthEnabled,
					HealthText = config.ESPHealthText,
					BoxFill = config.ESPBoxFill,
					Distance = config.ESPDistanceEnabled,
					Skeleton = config.ESPSkeletonEnabled,
					Tracer = config.ESPTracerEnabled,
					LookLine = config.ESPLookLine,
					SnapRing = config.ESPSnapRing,
					VisDot = config.ESPVisDot,
					Chams = config.ESPChams,
					HeadDot = config.ESPHeadDot,
					ShowTool = config.ESPShowTool,
					ShowState = config.ESPShowState,
					Arrows = config.ESPArrows
				})
			end
		end
	end

	if config.ShowESPCount then
		espCountLabel.Visible = true
		espCountLabel.Text = string.format("ESP: %d Plr | %d NPC", activePlayerCount, activeNPCCount)
	else
		espCountLabel.Visible = false
	end
end

-- ================= AIMBOT PLAYER, AIMBOT NPC, TROLL & PLAYER RUNTIME LOGIC =================
local lockedPlayer = nil

local function getNearestOtherHRP()
	local myChar = player.Character
	local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myHRP then return nil end

	local nearestHRP = nil
	local shortest = math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character and not isTeammate(p) then
			local hrp = p.Character:FindFirstChild("HumanoidRootPart")
			local hum = p.Character:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				local d = (hrp.Position - myHRP.Position).Magnitude
				if d < shortest then
					shortest = d
					nearestHRP = hrp
				end
			end
		end
	end
	return nearestHRP
end

local function isVisible(part)
	if not config.WallCheck then return true end
	local cam = getCam()
	local origin = cam.CFrame.Position
	local direction = part.Position - origin

	if config.VisibilityMode == "PartCheck" then
		local hitPart, hitPos = workspace:FindPartOnRayWithIgnoreList(
			Ray.new(origin, direction),
			{player.Character}
		)
		return (not hitPart) or hitPart:IsDescendantOf(part.Parent) or ((hitPos - part.Position).Magnitude < 3)
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignoreList = {}
	if player.Character then table.insert(ignoreList, player.Character) end
	params.FilterDescendantsInstances = ignoreList
	local result = workspace:Raycast(origin, direction, params)
	if not result then return true end
	return result.Instance:IsDescendantOf(part.Parent)
end

local function getBoneFromPlayer(targetPlayer)
	if not targetPlayer or targetPlayer == player or not targetPlayer.Character then
		return nil
	end
	if isTeammate(targetPlayer) then
		return nil
	end
	local hum = targetPlayer.Character:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then
		return nil
	end
	return targetPlayer.Character:FindFirstChild(config.TargetPart)
		or targetPlayer.Character:FindFirstChild("Head")
		or targetPlayer.Character:FindFirstChild("UpperTorso")
		or targetPlayer.Character:FindFirstChild("HumanoidRootPart")
end

local function getBoneFromNPCModel(npcModel)
	if not isValidNPCModel(npcModel) then return nil end
	return npcModel:FindFirstChild(config.TargetPart)
		or npcModel:FindFirstChild("Head")
		or npcModel:FindFirstChild("UpperTorso")
		or npcModel:FindFirstChild("Torso")
		or npcModel:FindFirstChild("HumanoidRootPart")
		or getNPCRootPart(npcModel)
end

local function isWithinFOV(screenPos, screenCenter, radius)
	local dx = math.abs(screenPos.X - screenCenter.X)
	local dy = math.abs(screenPos.Y - screenCenter.Y)
	if config.FOVShape == "Square" then
		return dx <= radius and dy <= radius
	end
	return (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude < radius
end

local function getClosestPlayer(activeRadius)
	local cam = getCam()
	local screenCenter = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)

	if config.StickyTarget and lockedPlayer then
		if not isTeammate(lockedPlayer) then
			local stickyBone = getBoneFromPlayer(lockedPlayer)
			if stickyBone then
				local pos, visibleOnScreen = cam:WorldToViewportPoint(stickyBone.Position)
				if visibleOnScreen and isWithinFOV(pos, screenCenter, activeRadius) and isVisible(stickyBone) then
					return stickyBone
				end
			end
		end
		lockedPlayer = nil
	end

	local bestTarget = nil
	local shortestDist = activeRadius
	local bestPlayer = nil

	for _, targetPlayer in ipairs(Players:GetPlayers()) do
		if targetPlayer ~= player and not isTeammate(targetPlayer) then
			local bone = getBoneFromPlayer(targetPlayer)
			if bone then
				local screenPos, onScreen = cam:WorldToViewportPoint(bone.Position)
				if onScreen and isWithinFOV(screenPos, screenCenter, activeRadius) and isVisible(bone) then
					local magnitude = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
					if magnitude < shortestDist then
						shortestDist = magnitude
						bestTarget = bone
						bestPlayer = targetPlayer
					end
				end
			end
		end
	end

	lockedPlayer = bestPlayer
	return bestTarget
end

local function getClosestNPC(activeRadius)
	local cam = getCam()
	local screenCenter = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local refPos = hrp and hrp.Position or cam.CFrame.Position
	local maxDist = config.NPCMaxDistance or 600
	local priorityMode = config.NPCAimPriority or "FOV"

	local bestTarget = nil
	local bestScore = math.huge

	for _, npcModel in ipairs(getAllNPCModels()) do
		local hum = npcModel:FindFirstChildOfClass("Humanoid")
		local bone = getBoneFromNPCModel(npcModel)
		if hum and hum.Health > 0 and bone then
			local worldDist = (bone.Position - refPos).Magnitude
			if worldDist <= maxDist then
				local screenPos, onScreen = cam:WorldToViewportPoint(bone.Position)
				if onScreen and isWithinFOV(screenPos, screenCenter, activeRadius) and isVisible(bone) then
					local fovDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
					local score = fovDist
					if priorityMode == "Distance" then
						score = worldDist
					elseif priorityMode == "LowestHP" then
						score = hum.Health
					end

					if score < bestScore then
						bestScore = score
						bestTarget = bone
					end
				end
			end
		end
	end

	return bestTarget
end

local function getCurrentPingMs()
	local pingVal = 0
	pcall(function()
		local perf = Stats:FindFirstChild("PerformanceStats")
		local pingItem = perf and perf:FindFirstChild("Ping")
		if pingItem and pingItem:IsA("StatsItem") then
			pingVal = tonumber(pingItem:GetValue()) or 0
		end
	end)
	if pingVal <= 0 then
		pcall(function()
			local net = Stats:FindFirstChild("Network")
			local srv = net and net:FindFirstChild("ServerStatsItem")
			local dataPing = srv and srv:FindFirstChild("Data Ping")
			if dataPing and dataPing:IsA("StatsItem") then
				pingVal = tonumber(dataPing:GetValue()) or 0
			end
		end)
	end
	if pingVal <= 0 then
		pingVal = math.floor((player:GetNetworkPing() or 0) * 1000 + 0.5)
	end
	return math.max(0, math.floor(pingVal + 0.5))
end

RunService.Stepped:Connect(function()
	if config.Noclip and player.Character then
		for _, part in ipairs(player.Character:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				part.CanCollide = false
			end
		end
	end
end)

UserInputService.JumpRequest:Connect(function()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum and (config.InfiniteJump or config.Bhop) then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

player.Idled:Connect(function()
	if config.AntiAFK then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid", 5)
	if hum then
		hum.Died:Connect(function()
			if config.AutoRespawn then
				task.wait(0.2)
				pcall(function() player:LoadCharacter() end)
			end
		end)
	end
	task.wait(0.25)
	if not config.SpectateEnabled then
		resetCameraToLocalPlayer()
	end
	if config.CustomFOV then
		applyVisualSettings()
	end
	if config.TrollTinyCharacter then
		applyCharacterScale(0.45)
	elseif config.TrollGiantCharacter then
		applyCharacterScale(1.85)
	end
	if config.TrollHeadlessVisual then
		setVisualHeadState(true)
	end
end)

task.spawn(function()
	while task.wait(0.15) do
		if config.AutoClicker then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton1(Vector2.new())
			end)
		end
		if config.AutoInteract and fireproximityprompt then
			local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				for _, prompt in ipairs(workspace:GetDescendants()) do
					if prompt:IsA("ProximityPrompt") and prompt.Enabled then
						local parentPart = prompt.Parent
						if parentPart and parentPart:IsA("BasePart") and (parentPart.Position - hrp.Position).Magnitude <= prompt.MaxActivationDistance then
							pcall(function() fireproximityprompt(prompt) end)
						end
					end
				end
			end
		end
		if config.TrollJumpScareFlash then
			flashOverlay.Visible = not flashOverlay.Visible
			flashOverlay.BackgroundColor3 = Color3.fromHSV(math.random(), 0.9, 1)
		end
		if config.TrollAutoSit then
			local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum.Sit = true end
		end
		if config.TrollSpamJump then
			local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum.Jump = true end
		end
	end
end)

task.spawn(function()
	while task.wait(2.5) do
		if config.ChatSpam then
			pcall(function()
				local sayEvent = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
				if sayEvent and sayEvent:FindFirstChild("SayMessageRequest") then
					sayEvent.SayMessageRequest:FireServer("WOLF-MENU V50", "All")
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.4) do
		updateServerPlayerCountUI()
		local currentPing = getCurrentPingMs()
		if config.PingCounter then
			pingLabel.Text = "Ping: " .. tostring(currentPing) .. " ms"
		end

		if activeTabName == "Tools" and mainFrame.Visible then
			toolGameNameLabel.Text = "Game: " .. resolvedGameName
			toolGameIdLabel.Text = "ID Game: PlaceId " .. tostring(game.PlaceId) .. " | JobId: " .. tostring(game.JobId)

			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local p = hrp.Position
				toolCoordLabel.Text = string.format("Coordinate: X: %.1f, Y: %.1f, Z: %.1f", p.X, p.Y, p.Z)
			else
				toolCoordLabel.Text = "Coordinate: Tidak ada karakter"
			end

			local totalDesc = 0
			local totalParts = 0
			for _, desc in ipairs(workspace:GetDescendants()) do
				totalDesc += 1
				if desc:IsA("BasePart") then
					totalParts += 1
				end
			end
			toolObjectsLabel.Text = string.format("Jumlah Object: %d (%d BaseParts)", totalDesc, totalParts)

			local cam = getCam()
			if cam then
				local npcList = getAllNPCModels()
				local nearestInfo, totalNPC = getNearestRenderedNPCSummary(cam, npcList)
				toolNPCLabel.Text = string.format("NPC Terdekat Di-Render: %s | Total NPC: %d", nearestInfo, totalNPC)
			end

			toolPingLabel.Text = "Ping: " .. tostring(currentPing) .. " ms"
		end
	end
end)

local fpsAccum = 0
local fpsFrames = 0
local fakeLagTimer = 0

RunService.RenderStepped:Connect(function(dt)
	local cam = getCam()
	if not cam then return end

	updateResponsiveScale()

	if config.CustomFOV then
		local desiredFOV = math.clamp(config.CameraFOVValue or 70, 30, 120)
		if math.abs(cam.FieldOfView - desiredFOV) > 0.05 then
			cam.FieldOfView = desiredFOV
		end
	end

	if config.Crosshair and config.RainbowMode then
		updateCrosshairVisual()
	end

	if config.SpectateEnabled then
		local targetPlr = Players:FindFirstChild(config.SpectateTargetName)
		local targetHum = targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChildOfClass("Humanoid")
		if targetPlr and targetHum and targetHum.Health > 0 then
			cam.CameraType = Enum.CameraType.Custom
			cam.CameraSubject = targetHum
		else
			config.SpectateEnabled = false
			resetCameraToLocalPlayer()
			if toggleVisualSync["SpectateToggle"] then
				toggleVisualSync["SpectateToggle"](false)
			end
		end
	end

	if config.TrollDiscoLight then
		applyVisualSettings()
	end

	fpsAccum += dt
	fpsFrames += 1
	if fpsAccum >= 0.5 then
		local currentFPS = math.floor(fpsFrames / fpsAccum + 0.5)
		if config.FPSCounter then
			fpsLabel.Text = "FPS: " .. tostring(currentFPS)
		end
		if activeTabName == "Tools" and mainFrame.Visible then
			toolFPSLabel.Text = "FPS: " .. tostring(currentFPS)
		end
		fpsAccum = 0
		fpsFrames = 0
	end

	local activeColor = paletteColors[config.FOVColor] or paletteColors.NeonBlue
	if config.RainbowMode then
		activeColor = Color3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1)
	end

	local effectiveFOV = config.FOVSize
	if config.DynamicFOV then
		effectiveFOV = config.FOVSize + math.sin(os.clock() * config.AimbotFOVStep) * 20
	end

	fovFrame.Visible = config.ShowCircle
	if config.ShowCircle then
		fovFrame.Size = UDim2.new(0, effectiveFOV * 2, 0, effectiveFOV * 2)
		fovFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		fovFrame.BackgroundColor3 = activeColor
		fovFrame.BackgroundTransparency = config.FOVFilled and 0.85 or 1
		fovCorner.CornerRadius = (config.FOVShape == "Square") and UDim.new(0, 0) or UDim.new(1, 0)
		fovStroke.Enabled = config.FOVOutline
		fovStroke.Thickness = config.FOVThickness
		fovStroke.Color = activeColor
	end

	updateAllESP(nil)

	if config.HitboxExpander then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character and not isTeammate(p) then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Size = Vector3.new(10, 10, 10)
					hrp.Transparency = 0.7
					hrp.CanCollide = false
				end
			end
		end
	end

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")

	if hum then
		if config.WalkSpeed ~= 16 then
			hum.WalkSpeed = config.WalkSpeed
		end
		if config.JumpPower ~= 50 or config.JumpMultiplier > 1 then
			hum.JumpPower = config.JumpPower * config.JumpMultiplier
		end
		if config.GodMode then
			hum.Health = hum.MaxHealth
		end
		if config.Bhop and hum.FloorMaterial ~= Enum.Material.Air then
			hum.Jump = true
		end
		if config.SwimAir and hum:GetState() ~= Enum.HumanoidStateType.Swimming then
			hum:ChangeState(Enum.HumanoidStateType.Swimming)
		end
		if config.TrollReverseWalk and hum.MoveDirection.Magnitude > 0 and hrp then
			hrp.CFrame = hrp.CFrame - (hum.MoveDirection * (config.WalkSpeed * dt * 0.75))
		end
	end

	if config.FlyMode and hrp and hum then
		local moveDir = hum.MoveDirection
		local vertical = 0
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) or hum.Jump then
			vertical = 1
		elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			vertical = -1
		end
		hrp.Velocity = (moveDir * math.max(config.WalkSpeed, 45)) + Vector3.new(0, vertical * 45 + 2, 0)
	end

	if hrp then
		if config.PlatformWalk then
			if platformPart.Parent ~= workspace then
				platformPart.Parent = workspace
			end
			platformPart.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 3.6, hrp.Position.Z)
		elseif platformPart.Parent == workspace then
			platformPart.Parent = nil
		end

		if config.SpinCharacter then
			hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(14), 0)
		end

		if config.TrollSpinbot then
			hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(36), 0)
		end

		if config.TrollFlingAura then
			local nearHRP = getNearestOtherHRP()
			if nearHRP and (nearHRP.Position - hrp.Position).Magnitude < 18 then
				hrp.CFrame = nearHRP.CFrame * CFrame.Angles(0, os.clock() * 25, 0)
				hrp.Velocity = Vector3.new(math.random(-140, 140), 160, math.random(-140, 140))
			end
		end

		if config.TrollOrbitTarget then
			local nearHRP = getNearestOtherHRP()
			if nearHRP then
				local angle = os.clock() * 5
				local offset = Vector3.new(math.cos(angle) * 6, 1.5, math.sin(angle) * 6)
				hrp.CFrame = CFrame.new(nearHRP.Position + offset, nearHRP.Position)
			end
		end

		if config.TrollFollowTarget then
			local nearHRP = getNearestOtherHRP()
			if nearHRP then
				hrp.CFrame = nearHRP.CFrame * CFrame.new(0, 0, 4)
			end
		end

		if config.TrollRagdollShake then
			hrp.Velocity = Vector3.new(math.random(-35, 35), math.random(15, 45), math.random(-35, 35))
		end

		if config.TrollFakeLag then
			fakeLagTimer += dt
			if fakeLagTimer >= 0.25 then
				fakeLagTimer = 0
				hrp.Anchored = true
				task.delay(0.12, function()
					if hrp and hrp.Parent then
						hrp.Anchored = false
					end
				end)
			end
		end
	end

	if config.TrollScreenShake then
		cam.CFrame = cam.CFrame * CFrame.new(
			math.random(-15, 15) * 0.02,
			math.random(-15, 15) * 0.02,
			0
		)
	end

	if config.SpeedHackAnim and char and hum then
		for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
			track:AdjustSpeed(2.5)
		end
	end

	if config.InvisibleTool and char then
		for _, tool in ipairs(char:GetChildren()) do
			if tool:IsA("Tool") then
				for _, part in ipairs(tool:GetDescendants()) do
					if part:IsA("BasePart") then
						part.Transparency = 1
					end
				end
			end
		end
	end

	local aimTarget = nil
	if config.AimbotEnabled then
		local candidate = getClosestPlayer(effectiveFOV)
		if candidate and candidate.Parent then
			local candidatePlayer = Players:GetPlayerFromCharacter(candidate.Parent)
			if not isTeammate(candidatePlayer) then
				aimTarget = candidate
			end
		end
	end
	if (not aimTarget) and config.NPCAimbotEnabled then
		aimTarget = getClosestNPC(effectiveFOV)
	end

	if aimTarget then
		local aimPos = aimTarget.Position
		if config.PredictionMode and aimTarget:IsA("BasePart") then
			aimPos = aimPos + (aimTarget.AssemblyLinearVelocity * 0.12)
		end
		local targetCF = CFrame.new(cam.CFrame.Position, aimPos)
		local smooth = math.clamp(config.Smoothness, 1, 10)
		if smooth <= 1 then
			cam.CFrame = targetCF
		else
			cam.CFrame = cam.CFrame:Lerp(targetCF, 1 / smooth)
		end

		if config.TriggerBot then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton1(Vector2.new())
			end)
		end
	elseif config.SilentAimAssist and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
		local target = getClosestPlayer(effectiveFOV) or (config.NPCAimbotEnabled and getClosestNPC(effectiveFOV) or nil)
		if target then
			local aimPos = target.Position
			if config.PredictionMode and target:IsA("BasePart") then
				aimPos = aimPos + (target.AssemblyLinearVelocity * 0.12)
			end
			local snapCF = CFrame.new(cam.CFrame.Position, aimPos)
			cam.CFrame = cam.CFrame:Lerp(snapCF, 0.55)
		end
	else
		lockedPlayer = nil
	end
end)

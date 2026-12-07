-- =====================================================================
-- WOLF SCRIPT HUB - LITE VERSION (AIMBOT & ESP ONLY)
-- =====================================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local safeParent = playerGui
pcall(function()
    if gethui then safeParent = gethui()
    elseif CoreGui then safeParent = CoreGui end
end)

for _, gui in ipairs({playerGui, safeParent}) do
    local old = gui:FindFirstChild("WolfScriptHubLite")
    if old then old:Destroy() end
end

-- CONFIGURASI STATE LITE
local config = {
    AimbotEnabled = false,
    ShowCircle = true,      
    FOVSize = 140,          
    Smoothness = 1,         
    TargetPart = "Head",    
    WallCheck = true,       
    ESPEnabled = false
}

-- 1. Main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "WolfScriptHubLite"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 99999
screenGui.Parent = safeParent

-- 2. Floating Toggle Button (🐺)
local openButton = Instance.new("TextButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 50, 0, 50)
openButton.Position = UDim2.new(0, 30, 0, 200)
openButton.BackgroundColor3 = Color3.fromRGB(15, 17, 26)
openButton.BorderColor3 = Color3.fromRGB(255, 170, 0)
openButton.BorderSizePixel = 2
openButton.Text = "🐺"
openButton.TextColor3 = Color3.fromRGB(255, 255, 255)
openButton.TextSize = 22
openButton.Font = Enum.Font.GothamBold
openButton.Active = true
openButton.Draggable = true
openButton.Parent = screenGui

local cornerBtn = Instance.new("UICorner")
cornerBtn.CornerRadius = UDim.new(1, 0)
cornerBtn.Parent = openButton

-- 3. Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 420, 0, 360)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -180)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 17, 26)
mainFrame.BorderColor3 = Color3.fromRGB(255, 170, 0)
mainFrame.BorderSizePixel = 2
mainFrame.Visible = false 
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local cornerMain = Instance.new("UICorner")
cornerMain.CornerRadius = UDim.new(0, 8)
cornerMain.Parent = mainFrame

-- 4. Header Panel
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(22, 25, 37)
header.BorderSizePixel = 0
header.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -50, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "WOLF SCRIPT HUB - LITE (AIMBOT & ESP)"
titleLabel.TextColor3 = Color3.fromRGB(255, 170, 0)
titleLabel.TextSize = 12
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 28, 0, 28)
closeButton.Position = UDim2.new(1, -34, 0, 6)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 12
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = header

local cornerClose = Instance.new("UICorner")
cornerClose.CornerRadius = UDim.new(0, 4)
cornerClose.Parent = closeButton

-- 5. Tab Selection Bar (Hanya Aimbot & ESP)
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -20, 0, 35)
tabBar.Position = UDim2.new(0, 10, 0, 48)
tabBar.BackgroundColor3 = Color3.fromRGB(22, 25, 37)
tabBar.BorderSizePixel = 0
tabBar.Parent = mainFrame

local cornerTab = Instance.new("UICorner")
cornerTab.CornerRadius = UDim.new(0, 6)
cornerTab.Parent = tabBar

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabBar

-- Containers Tab
local tabContainers = {}
local tabNames = {"Aimbot", "ESP"}

for i, name in ipairs(tabNames) do
    local tabBtn = Instance.new("TextButton")
    tabBtn.Name = name .. "TabBtn"
    tabBtn.Size = UDim2.new(1 / #tabNames, 0, 1, 0)
    tabBtn.BackgroundTransparency = 1
    tabBtn.Text = name
    tabBtn.TextColor3 = (i == 1) and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(150, 155, 170)
    tabBtn.TextSize = 12
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.Parent = tabBar

    local scroller = Instance.new("ScrollingFrame")
    scroller.Name = name .. "Container"
    scroller.Size = UDim2.new(1, -20, 1, -98)
    scroller.Position = UDim2.new(0, 10, 0, 90)
    scroller.BackgroundTransparency = 1
    scroller.BorderSizePixel = 0
    scroller.CanvasSize = UDim2.new(0, 0, 0, 260)
    scroller.ScrollBarThickness = 4
    scroller.Visible = (i == 1)
    scroller.Parent = mainFrame

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 8)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = scroller

    tabContainers[name] = scroller

    tabBtn.MouseButton1Click:Connect(function()
        for _, c in pairs(tabContainers) do c.Visible = false end
        for _, b in pairs(tabBar:GetChildren()) do
            if b:IsA("TextButton") then b.TextColor3 = Color3.fromRGB(150, 155, 170) end
        end
        scroller.Visible = true
        tabBtn.TextColor3 = Color3.fromRGB(255, 170, 0)
    end)
end

-- ================= HELPER UI BUILDER =================

local function createToggle(tabName, name, defaultState, callback)
    local targetContainer = tabContainers[tabName]
    if not targetContainer then return end

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(22, 25, 37)
    frame.BorderSizePixel = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 70, 0, 24)
    btn.Position = UDim2.new(1, -82, 0.5, -12)
    btn.BackgroundColor3 = defaultState and Color3.fromRGB(0, 170, 85) or Color3.fromRGB(50, 55, 70)
    btn.Text = defaultState and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    
    local cornerBtn = Instance.new("UICorner")
    cornerBtn.CornerRadius = UDim.new(0, 4)
    cornerBtn.Parent = btn
    
    local state = defaultState
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 170, 85) or Color3.fromRGB(50, 55, 70)
        btn.Text = state and "ON" or "OFF"
        if callback then callback(state) end
    end)
    
    frame.Parent = targetContainer
end

local function createSelector(tabName, name, options, defaultIndex, callback)
    local targetContainer = tabContainers[tabName]
    if not targetContainer then return end

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(22, 25, 37)
    frame.BorderSizePixel = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local currentIndex = defaultIndex
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 120, 0, 24)
    btn.Position = UDim2.new(1, -132, 0.5, -12)
    btn.BackgroundColor3 = Color3.fromRGB(40, 45, 60)
    btn.Text = options[currentIndex]
    btn.TextColor3 = Color3.fromRGB(255, 170, 0)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    
    local cornerBtn = Instance.new("UICorner")
    cornerBtn.CornerRadius = UDim.new(0, 4)
    cornerBtn.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        currentIndex = currentIndex + 1
        if currentIndex > #options then currentIndex = 1 end
        btn.Text = options[currentIndex]
        if callback then callback(options[currentIndex]) end
    end)
    
    frame.Parent = targetContainer
end

local function createSlider(tabName, name, min, max, defaultVal, callback)
    local targetContainer = tabContainers[tabName]
    if not targetContainer then return end

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 55)
    frame.BackgroundColor3 = Color3.fromRGB(22, 25, 37)
    frame.BorderSizePixel = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -24, 0, 20)
    label.Position = UDim2.new(0, 12, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. tostring(defaultVal)
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, -24, 0, 8)
    sliderBg.Position = UDim2.new(0, 12, 0, 32)
    sliderBg.BackgroundColor3 = Color3.fromRGB(40, 45, 60)
    sliderBg.BorderSizePixel = 0
    sliderBg.Parent = frame
    
    local cornerBg = Instance.new("UICorner")
    cornerBg.CornerRadius = UDim.new(1, 0)
    cornerBg.Parent = sliderBg
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((defaultVal - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
    fill.BorderSizePixel = 0
    fill.Parent = sliderBg
    
    local cornerFill = Instance.new("UICorner")
    cornerFill.CornerRadius = UDim.new(1, 0)
    cornerFill.Parent = fill
    
    local draggingSlider = false
    sliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local pos = math.clamp(input.Position.X, sliderBg.AbsolutePosition.X, sliderBg.AbsolutePosition.X + sliderBg.AbsoluteSize.X)
            local percent = (pos - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X
            local val = math.floor(min + (max - min) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            label.Text = name .. ": " .. tostring(val)
            if callback then callback(val) end
        end
    end)
    
    frame.Parent = targetContainer
end

-- ================= PEMASANGAN FITUR UI (AIMBOT & ESP) =================

-- TAB AIMBOT
createToggle("Aimbot", "Aimbot Master Lock", false, function(state) config.AimbotEnabled = state end)
createToggle("Aimbot", "Show POV Circle", true, function(state) config.ShowCircle = state end)
createToggle("Aimbot", "Wall Check (Deteksi Tembok)", true, function(state) config.WallCheck = state end)
createSelector("Aimbot", "Target Bone", {"Head", "UpperTorso", "HumanoidRootPart"}, 1, function(val) config.TargetPart = val end)
createSlider("Aimbot", "FOV Circle Size", 50, 400, 140, function(val) config.FOVSize = val end)
createSlider("Aimbot", "Ketajaman Lock (Smoothness)", 1, 10, 1, function(val) config.Smoothness = val end)

-- TAB ESP
createToggle("ESP", "Player Name & Distance ESP", false, function(state) config.ESPEnabled = state end)

-- ================= INTERAKSI BUKA / TUTUP MENU =================
openButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

closeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

-- ================= LOGIKA UTAMA (AIMBOT & ESP) =================

local fovGui = Instance.new("Frame")
fovGui.Name = "FOVCircleUI"
fovGui.BackgroundTransparency = 1
fovGui.AnchorPoint = Vector2.new(0.5, 0.5)
fovGui.Visible = false
fovGui.Parent = screenGui

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 170, 0)
fovStroke.Thickness = 1.5
fovStroke.Parent = fovGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovGui

local espFolder = Instance.new("Folder")
espFolder.Name = "WolfESPFolder"
espFolder.Parent = screenGui

local function updateESP()
    espFolder:ClearAllChildren()
    if not config.ESPEnabled then return end
    
    for _, v in ipairs(Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = v.Character.HumanoidRootPart
            local hum = v.Character:FindFirstChildOfClass("Humanoid")
            
            if hum and hum.Health > 0 then
                local head = v.Character:FindFirstChild("Head") or hrp
                local pos, onScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1.2, 0))
                
                if onScreen then
                    local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
                    local textLbl = Instance.new("TextLabel")
                    textLbl.Size = UDim2.new(0, 150, 0, 20)
                    textLbl.Position = UDim2.new(0, pos.X - 75, 0, pos.Y)
                    textLbl.BackgroundTransparency = 1
                    textLbl.Text = string.Format("%s [%dft]", v.Name, math.floor(dist))
                    textLbl.TextColor3 = Color3.fromRGB(255, 170, 0)
                    textLbl.TextSize = 12
                    textLbl.Font = Enum.Font.GothamBold
                    textLbl.TextStrokeTransparency = 0.5
                    textLbl.Parent = espFolder
                end
            end
        end
    end
end

local function isVisible(targetPart)
    if not config.WallCheck then return true end
    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    
    local filterList = {}
    if player.Character then table.insert(filterList, player.Character) end
    if targetPart.Parent then table.insert(filterList, targetPart.Parent) end
    raycastParams.FilterDescendantsInstances = filterList
    
    local raycastResult = workspace:Raycast(origin, direction, raycastParams)
    if raycastResult then return false end
    return true
end

local function getClosestPlayer()
    local closestTarget = nil
    local shortestDist = config.FOVSize
    local mousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, v in ipairs(Players:GetPlayers()) do
        if v ~= player and v.Character then
            local humanoid = v.Character:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                local targetPart = v.Character:FindFirstChild(config.TargetPart) 
                    or v.Character:FindFirstChild("Head") 
                    or v.Character:FindFirstChild("UpperTorso")
                    or v.Character:FindFirstChild("HumanoidRootPart")
                
                if targetPart then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                    if onScreen then
                        local magnitude = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                        if magnitude < shortestDist then
                            if isVisible(targetPart) then
                                shortestDist = magnitude
                                closestTarget = targetPart
                            end
                        end
                    end
                end
            end
        end
    end
    return closestTarget
end

RunService.RenderStepped:Connect(function()
    local centerScreen = UDim2.new(0.5, 0, 0.5, 0)
    
    if config.ShowCircle then
        fovGui.Visible = true
        fovGui.Size = UDim2.new(0, config.FOVSize * 2, 0, config.FOVSize * 2)
        fovGui.Position = centerScreen
    else
        fovGui.Visible = false
    end
    
    updateESP()
    
    if config.AimbotEnabled then
        local target = getClosestPlayer()
        if target then
            local smoothness = math.clamp(config.Smoothness, 1, 10)
            local targetCFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            if smoothness <= 1 then
                Camera.CFrame = targetCFrame
            else
                Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 1 / smoothness)
            end
        end
    end
end)

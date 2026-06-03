--[[
    🌟🌟🌟 AMBARUS DELTA PREMIUM HUB 🌟🌟🌟
    💎 KHUSUS DELTA EXECUTOR ANDROID 💎
    👑 Dipersembahkan untuk TUANKU AmbaQu 👑
    🔮 JMK48 | King dari segala King 🔮
    📱 DIJAMIN MUNCUL | LOGO ICON | 30+ FITUR 📱
]]

-- ============================================
-- ANTI CRASH & OPTIMASI ANDROID
-- ============================================
task.spawn(function()
    pcall(function()
        settings().Rendering.QualityLevel = "Level01"
        settings().Rendering.EnableFRM = true
        UserSettings():GetService("UserGameSettings").MasterVolume = 0.3
    end)
end)

collectgarbage("setstepmul", 1000)
collectgarbage("setpause", 100)

-- ============================================
-- SERVICES
-- ============================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = (gethui and gethui()) or game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Camera = Workspace.CurrentCamera

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- ============================================
-- VARIABLES
-- ============================================
local ESP_Objects = {}

local Flags = {
    Fly = false,
    FlySpeed = 50,
    Speed = 16,
    Jump = 50,
    Noclip = false,
    ESP = false,
    ESPHealth = true,
    ESPDist = true,
    God = false,
    Invis = false,
    Spinbot = false,
    InfJump = false,
    BHop = false,
    NoFall = false,
    AntiVoid = false,
    FullBright = false,
    AntiAFK = true,
    LowGrav = false,
    LoopKill = false,
    LoopBring = false,
}

-- ============================================
-- FUNGSI UTILITY
-- ============================================
local function Notify(title, text, duration)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 55)
    frame.Position = UDim2.new(0.5, -150, 0, -60)
    frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    frame.BorderSizePixel = 0
    frame.ZIndex = 200
    frame.Parent = CoreGui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame
    
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.5
    stroke.Color = Color3.fromRGB(138, 43, 226)
    stroke.Parent = frame
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -16, 0, 24)
    titleLabel.Position = UDim2.new(0, 8, 0, 4)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 13
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = frame
    
    local contentLabel = Instance.new("TextLabel")
    contentLabel.Size = UDim2.new(1, -16, 0, 20)
    contentLabel.Position = UDim2.new(0, 8, 0, 28)
    contentLabel.BackgroundTransparency = 1
    contentLabel.Text = text
    contentLabel.TextColor3 = Color3.fromRGB(180, 180, 200)
    contentLabel.TextSize = 11
    contentLabel.Font = Enum.Font.Gotham
    contentLabel.TextXAlignment = Enum.TextXAlignment.Left
    contentLabel.Parent = frame
    
    TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -150, 0, 10)
    }):Play()
    
    task.delay(duration or 3, function()
        TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, -150, 0, -60)
        }):Play()
        task.wait(0.3)
        frame:Destroy()
    end)
end

local function GetChar()
    return Player.Character
end

local function GetHum()
    local c = GetChar()
    return c and c:FindFirstChild("Humanoid")
end

local function GetRoot()
    local c = GetChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

-- ============================================
-- ESP FUNCTIONS
-- ============================================
local function AddESP(target)
    if not target.Character then return end
    local hl = Instance.new("Highlight")
    hl.Name = "ESP"
    hl.FillColor = Color3.fromRGB(255, 0, 255)
    hl.FillTransparency = 0.4
    hl.OutlineColor = Color3.fromRGB(255, 255, 0)
    hl.Parent = target.Character
    table.insert(ESP_Objects, hl)
    
    local bb = Instance.new("BillboardGui")
    bb.Name = "ESP"
    bb.Size = UDim2.new(0, 110, 0, 30)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    bb.Parent = target.Character
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 0)
    label.TextStrokeTransparency = 0
    label.Text = target.Name
    label.TextSize = 11
    label.Font = Enum.Font.GothamBold
    label.Parent = bb
    table.insert(ESP_Objects, bb)
end

local function ClearESP()
    for _, obj in ipairs(ESP_Objects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    ESP_Objects = {}
end

local function RefreshESP()
    ClearESP()
    if Flags.ESP then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then AddESP(p) end
        end
    end
end

-- ============================================
-- SCREEN GUI UTAMA
-- ============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AmbarusDeltaHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

-- ============================================
-- LOGO ICON (TOMBOl BUKA)
-- ============================================
local LogoButton = Instance.new("TextButton")
LogoButton.Name = "LogoButton"
LogoButton.Size = UDim2.new(0, 58, 0, 58)
LogoButton.Position = UDim2.new(1, -68, 0.5, -29)
LogoButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
LogoButton.Text = "🌟"
LogoButton.TextSize = 28
LogoButton.Font = Enum.Font.GothamBold
LogoButton.BorderSizePixel = 0
LogoButton.ZIndex = 50
LogoButton.Parent = ScreenGui

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(0, 29)
LogoCorner.Parent = LogoButton

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Thickness = 2.5
LogoStroke.Color = Color3.fromRGB(255, 255, 255)
LogoStroke.Transparency = 0.4
LogoStroke.Parent = LogoButton

local LogoGradient = Instance.new("UIGradient")
LogoGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 100, 255))
})
LogoGradient.Parent = LogoButton

-- ============================================
-- MAIN CONTAINER
-- ============================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 480)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 26)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ZIndex = 20
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(138, 43, 226)
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainFrame

-- ============================================
-- HEADER
-- ============================================
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(20, 20, 33)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local HeaderCover = Instance.new("Frame")
HeaderCover.Size = UDim2.new(1, 0, 0.5, 0)
HeaderCover.Position = UDim2.new(0, 0, 0.5, 0)
HeaderCover.BackgroundColor3 = Color3.fromRGB(20, 20, 33)
HeaderCover.BorderSizePixel = 0
HeaderCover.Parent = Header

-- Logo kecil di header
local HeaderLogo = Instance.new("ImageLabel")
HeaderLogo.Size = UDim2.new(0, 36, 0, 36)
HeaderLogo.Position = UDim2.new(0, 10, 0.5, -18)
HeaderLogo.BackgroundTransparency = 1
HeaderLogo.Image = "rbxassetid://4483345998"
HeaderLogo.Parent = Header

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 180, 0, 28)
Title.Position = UDim2.new(0, 52, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "AMBARUS DELTA"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 17
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(0, 180, 0, 16)
Sub.Position = UDim2.new(0, 52, 0, 33)
Sub.BackgroundTransparency = 1
Sub.Text = "👑 TUANKU AmbaQu"
Sub.TextColor3 = Color3.fromRGB(180, 150, 255)
Sub.TextSize = 10
Sub.Font = Enum.Font.Gotham
Sub.TextXAlignment = Enum.TextXAlignment.Left
Sub.Parent = Header

-- Status
local StatusBadge = Instance.new("Frame")
StatusBadge.Size = UDim2.new(0, 55, 0, 20)
StatusBadge.Position = UDim2.new(1, -100, 0, 17)
StatusBadge.BackgroundColor3 = Color3.fromRGB(0, 190, 80)
StatusBadge.BorderSizePixel = 0
StatusBadge.Parent = Header

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 10)
BadgeCorner.Parent = StatusBadge

local BadgeText = Instance.new("TextLabel")
BadgeText.Size = UDim2.new(1, 0, 1, 0)
BadgeText.BackgroundTransparency = 1
BadgeText.Text = "ON"
BadgeText.TextColor3 = Color3.fromRGB(255, 255, 255)
BadgeText.TextSize = 10
BadgeText.Font = Enum.Font.GothamBold
BadgeText.Parent = StatusBadge

-- Close button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 15)
CloseCorner.Parent = CloseBtn

-- ============================================
-- TAB BAR
-- ============================================
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -8, 0, 40)
TabBar.Position = UDim2.new(0, 4, 0, 58)
TabBar.BackgroundColor3 = Color3.fromRGB(22, 22, 35)
TabBar.BorderSizePixel = 0
TabBar.ClipsDescendants = true
TabBar.Parent = MainFrame

local TabBarCorner = Instance.new("UICorner")
TabBarCorner.CornerRadius = UDim.new(0, 8)
TabBarCorner.Parent = TabBar

local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Size = UDim2.new(1, -6, 1, 0)
TabScroll.Position = UDim2.new(0, 3, 0, 0)
TabScroll.BackgroundTransparency = 1
TabScroll.BorderSizePixel = 0
TabScroll.ScrollBarThickness = 2
TabScroll.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
TabScroll.CanvasSize = UDim2.new(2.5, 0, 0, 0)
TabScroll.ScrollingDirection = Enum.ScrollingDirection.XY
TabScroll.Parent = TabBar

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.Padding = UDim.new(0, 3)
TabList.VerticalAlignment = Enum.VerticalAlignment.Center
TabList.Parent = TabScroll

-- ============================================
-- CONTENT
-- ============================================
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -8, 1, -104)
ContentArea.Position = UDim2.new(0, 4, 0, 100)
ContentArea.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
ContentArea.BorderSizePixel = 0
ContentArea.ClipsDescendants = true
ContentArea.Parent = MainFrame

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentArea

-- ============================================
-- TAB SYSTEM
-- ============================================
local Tabs = {}
local Pages = {}

local function CreatePage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = ContentArea
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -4, 1, -4)
    scroll.Position = UDim2.new(0, 2, 0, 2)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
    scroll.CanvasSize = UDim2.new(0, 0, 3, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ScrollingDirection = Enum.ScrollingDirection.Y
    scroll.Parent = page
    
    local list = Instance.new("UIListLayout")
    list.FillDirection = Enum.FillDirection.Vertical
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding = UDim.new(0, 6)
    list.Parent = scroll
    
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 5)
    pad.PaddingBottom = UDim.new(0, 5)
    pad.PaddingLeft = UDim.new(0, 3)
    pad.PaddingRight = UDim.new(0, 3)
    pad.Parent = scroll
    
    Pages[name] = { Frame = page, Scroll = scroll }
    return page, scroll
end

local function SwitchTab(name)
    for n, p in pairs(Pages) do
        p.Frame.Visible = (n == name)
    end
    for n, t in pairs(Tabs) do
        TweenService:Create(t.Btn, TweenInfo.new(0.15), {
            BackgroundColor3 = (n == name) and Color3.fromRGB(138, 43, 226) or Color3.fromRGB(38, 38, 52)
        }):Play()
        t.Btn.TextColor3 = (n == name) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(170, 170, 190)
    end
end

local function CreateTab(name, icon, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 80, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(38, 38, 52)
    btn.Text = icon .. " " .. name
    btn.TextColor3 = Color3.fromRGB(170, 170, 190)
    btn.TextSize = 10
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.LayoutOrder = order
    btn.Parent = TabScroll
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        SwitchTab(name)
    end)
    
    Tabs[name] = { Btn = btn }
    return btn
end

-- ============================================
-- UI COMPONENTS
-- ============================================
local function CreateSection(scroll, title, emoji)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, -2, 0, 32)
    sec.BackgroundColor3 = Color3.fromRGB(26, 26, 40)
    sec.BorderSizePixel = 0
    sec.LayoutOrder = 1
    sec.Parent = scroll
    
    local sc = Instance.new("UICorner")
    sc.CornerRadius = UDim.new(0, 6)
    sc.Parent = sec
    
    local sl = Instance.new("TextLabel")
    sl.Size = UDim2.new(1, -10, 1, 0)
    sl.Position = UDim2.new(0, 8, 0, 0)
    sl.BackgroundTransparency = 1
    sl.Text = emoji .. "  " .. title
    sl.TextColor3 = Color3.fromRGB(255, 210, 80)
    sl.TextSize = 12
    sl.Font = Enum.Font.GothamBold
    sl.TextXAlignment = Enum.TextXAlignment.Left
    sl.Parent = sec
    
    return sec
end

local function CreateToggle(scroll, name, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -2, 0, 46)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 44)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 2
    frame.Parent = scroll
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 7)
    fc.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(230, 230, 240)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0, 48, 0, 26)
    bg.Position = UDim2.new(1, -60, 0.5, -13)
    bg.BackgroundColor3 = default and Color3.fromRGB(0, 190, 80) or Color3.fromRGB(180, 50, 50)
    bg.BorderSizePixel = 0
    bg.Parent = frame
    
    local bgc = Instance.new("UICorner")
    bgc.CornerRadius = UDim.new(0, 13)
    bgc.Parent = bg
    
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 20, 0, 20)
    dot.Position = default and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dot.BorderSizePixel = 0
    dot.Parent = bg
    
    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 10)
    dc.Parent = dot
    
    local toggled = default
    local click = Instance.new("TextButton")
    click.Size = UDim2.new(1, 0, 1, 0)
    click.BackgroundTransparency = 1
    click.Text = ""
    click.Parent = frame
    
    click.MouseButton1Click:Connect(function()
        toggled = not toggled
        bg.BackgroundColor3 = toggled and Color3.fromRGB(0, 190, 80) or Color3.fromRGB(180, 50, 50)
        TweenService:Create(dot, TweenInfo.new(0.2), {
            Position = toggled and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
        }):Play()
        pcall(callback, toggled)
    end)
    
    return frame
end

local function CreateSlider(scroll, name, minVal, maxVal, default, suffix, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -2, 0, 68)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 44)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 3
    frame.Parent = scroll
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 7)
    fc.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 20)
    label.Position = UDim2.new(0, 10, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default .. " " .. suffix
    label.TextColor3 = Color3.fromRGB(230, 230, 240)
    label.TextSize = 11
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local sBg = Instance.new("Frame")
    sBg.Size = UDim2.new(1, -24, 0, 10)
    sBg.Position = UDim2.new(0, 12, 0, 30)
    sBg.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    sBg.BorderSizePixel = 0
    sBg.Parent = frame
    
    local sgc = Instance.new("UICorner")
    sgc.CornerRadius = UDim.new(0, 5)
    sgc.Parent = sBg
    
    local fill = Instance.new("Frame")
    local perc = (default - minVal) / (maxVal - minVal)
    fill.Size = UDim2.new(perc, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    fill.BorderSizePixel = 0
    fill.Parent = sBg
    
    local flc = Instance.new("UICorner")
    flc.CornerRadius = UDim.new(0, 5)
    flc.Parent = fill
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.Position = UDim2.new(perc, -10, 0.5, -10)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = sBg
    
    local knc = Instance.new("UICorner")
    knc.CornerRadius = UDim.new(0, 10)
    knc.Parent = knob
    
    local dragging = false
    
    local function update(input)
        local pos = (input.Position.X - sBg.AbsolutePosition.X) / sBg.AbsoluteSize.X
        pos = math.clamp(pos, 0, 1)
        local val = math.floor(minVal + (maxVal - minVal) * pos)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        knob.Position = UDim2.new(pos, -10, 0.5, -10)
        label.Text = name .. ": " .. val .. " " .. suffix
        pcall(callback, val)
    end
    
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    sBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    return frame
end

local function CreateButton(scroll, name, color, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -2, 0, 42)
    frame.BackgroundColor3 = color or Color3.fromRGB(138, 43, 226)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 4
    frame.Parent = scroll
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 7)
    fc.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    local click = Instance.new("TextButton")
    click.Size = UDim2.new(1, 0, 1, 0)
    click.BackgroundTransparency = 1
    click.Text = ""
    click.Parent = frame
    
    click.MouseButton1Click:Connect(function()
        pcall(callback)
    end)
    
    return frame
end

local function CreateLabel(scroll, text, color)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -2, 0, 30)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 44)
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 5
    frame.Parent = scroll
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 7)
    fc.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color or Color3.fromRGB(255, 255, 255)
    label.TextSize = 11
    label.Font = Enum.Font.Gotham
    label.TextWrapped = true
    label.Parent = frame
    
    return frame
end

-- ============================================
-- CREATE PAGES & TABS
-- ============================================
local MovePage, MoveScroll = CreatePage("Movement")
local ESPPg, ESPScroll = CreatePage("ESP")
local PlayerPg, PlayerScroll = CreatePage("Player")
local TelePg, TeleScroll = CreatePage("Teleport")
local TrollPg, TrollScroll = CreatePage("Troll")
local SetPg, SetScroll = CreatePage("Settings")

MovePage.Visible = true

CreateTab("Move", "🚀", 1)
CreateTab("ESP", "👁️", 2)
CreateTab("Player", "👤", 3)
CreateTab("Tele", "📍", 4)
CreateTab("Troll", "😂", 5)
CreateTab("Set", "⚙️", 6)

SwitchTab("Move")

-- ============================================
-- MOVEMENT TAB
-- ============================================
CreateSection(MoveScroll, "FLY SYSTEM", "🕊️")
CreateToggle(MoveScroll, "Fly Hack [Tekan F]", false, function(v) Flags.Fly = v end)
CreateSlider(MoveScroll, "Fly Speed", 10, 300, 50, "spd", function(v) Flags.FlySpeed = v end)

CreateSection(MoveScroll, "SPEED", "⚡")
CreateSlider(MoveScroll, "Walk Speed", 16, 250, 16, "spd", function(v)
    Flags.Speed = v
    local h = GetHum()
    if h then h.WalkSpeed = v end
end)
CreateSlider(MoveScroll, "Jump Power", 50, 400, 50, "pwr", function(v)
    Flags.Jump = v
    local h = GetHum()
    if h then h.JumpPower = v end
end)
CreateToggle(MoveScroll, "Infinite Jump", false, function(v) Flags.InfJump = v end)
CreateToggle(MoveScroll, "Bunny Hop", false, function(v) Flags.BHop = v end)
CreateToggle(MoveScroll, "Noclip", false, function(v) Flags.Noclip = v end)
CreateToggle(MoveScroll, "No Fall Damage", false, function(v) Flags.NoFall = v end)
CreateToggle(MoveScroll, "Anti Void", false, function(v) Flags.AntiVoid = v end)
CreateToggle(MoveScroll, "Low Gravity", false, function(v)
    Flags.LowGrav = v
    Workspace.Gravity = v and 35 or 196.2
end)

-- ============================================
-- ESP TAB
-- ============================================
CreateSection(ESPScroll, "PLAYER ESP", "👁️")
CreateToggle(ESPScroll, "Player ESP", false, function(v)
    Flags.ESP = v
    if v then RefreshESP() else ClearESP() end
end)
CreateToggle(ESPScroll, "Show Health", true, function(v) Flags.ESPHealth = v end)
CreateToggle(ESPScroll, "Show Distance", true, function(v) Flags.ESPDist = v end)

-- ============================================
-- PLAYER TAB
-- ============================================
CreateSection(PlayerScroll, "PLAYER MODS", "👤")
CreateToggle(PlayerScroll, "God Mode", false, function(v)
    Flags.God = v
    local h = GetHum()
    if h then
        h.MaxHealth = v and 9e9 or 100
        h.Health = v and 9e9 or 100
    end
end)
CreateToggle(PlayerScroll, "Invisible", false, function(v)
    Flags.Invis = v
    local c = GetChar()
    if c then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") or p:IsA("Decal") then
                p.Transparency = v and 1 or 0
            end
        end
    end
end)
CreateToggle(PlayerScroll, "Spinbot", false, function(v) Flags.Spinbot = v end)
CreateButton(PlayerScroll, "🔄 Respawn", Color3.fromRGB(220, 100, 50), function()
    local c = GetChar()
    if c then c:BreakJoints() end
end)
CreateButton(PlayerScroll, "🏥 Full Health", Color3.fromRGB(50, 200, 100), function()
    local h = GetHum()
    if h then h.Health = h.MaxHealth end
end)

-- ============================================
-- TELEPORT TAB (FITUR BARU SESUAI REQUEST!)
-- ============================================
CreateSection(TeleScroll, "TELEPORT LOKASI", "📍")

local Teleports = {
    ["🏫 School"] = CFrame.new(-1311.39, 22.69, -697.44),
    ["🏪 Bank"] = CFrame.new(219.94, 78.03, -285.74),
    ["🏥 Hospital"] = CFrame.new(-576.83, 25.91, -1094.62),
    ["🏛️ Town Hall"] = CFrame.new(-1320.47, 22.67, -504.95),
    ["🛒 Supermarket"] = CFrame.new(350.77, 77.01, -211.16),
    ["⛽ Gas Station"] = CFrame.new(258.53, 78.26, -494.32),
    ["🏖️ Beach"] = CFrame.new(661.63, 20.48, -2108.81),
    ["🏔️ Mountain"] = CFrame.new(1829.49, 147.13, -1809.62),
    ["🏠 Spawn"] = CFrame.new(-850.73, 78.18, -286.08),
    ["🚓 Police"] = CFrame.new(-1086.74, 30.46, -823.82),
    ["🎡 Ferris Wheel"] = CFrame.new(568.24, 78.76, -1142.58),
    ["🏎️ Race Track"] = CFrame.new(1480.75, 42.7, -1689.92),
    ["✈️ Airport"] = CFrame.new(889.85, 46.07, -2303.75),
    ["🏟️ Stadium"] = CFrame.new(260.99, 94.47, -1631.66),
    ["🌉 Bridge"] = CFrame.new(-273.46, 28.77, -1069.92),
}

for name, cf in pairs(Teleports) do
    CreateButton(TeleScroll, name, Color3.fromRGB(80, 130, 200), function()
        local r = GetRoot()
        if r then r.CFrame = cf end
    end)
end

CreateSection(TeleScroll, "TELEPORT KE PLAYER", "🎯")

local function GetPlayerList()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player then table.insert(list, p.Name) end
    end
    return list
end

-- Tombol Teleport ke Player (cara simpel untuk Delta)
CreateButton(TeleScroll, "🔄 Refresh Player List", Color3.fromRGB(100, 200, 100), function()
    local plist = GetPlayerList()
    if #plist > 0 then
        local msg = "Player: " .. table.concat(plist, ", ")
        Notify("Player List", msg, 5)
    else
        Notify("Player List", "Tidak ada player lain", 3)
    end
end)

CreateButton(TeleScroll, "🎯 Teleport Random Player", Color3.fromRGB(255, 150, 0), function()
    local plist = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            table.insert(plist, p)
        end
    end
    if #plist > 0 then
        local target = plist[math.random(1, #plist)]
        local r = GetRoot()
        if r and target.Character:FindFirstChild("HumanoidRootPart") then
            r.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            Notify("Teleport", "Ke " .. target.Name, 2)
        end
    else
        Notify("Teleport", "Tidak ada player tersedia", 2)
    end
end)

-- ============================================
-- TROLL TAB
-- ============================================
CreateSection(TrollScroll, "KILL TROLL", "💀")
CreateButton(TrollScroll, "💀 Kill All", Color3.fromRGB(255, 40, 40), function()
    local c = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then h.Health = 0; c += 1 end
        end
    end
    Notify("Troll", "Killed " .. c .. " players!", 2)
end)
CreateToggle(TrollScroll, "Loop Kill All", false, function(v) Flags.LoopKill = v end)

CreateSection(TrollScroll, "TELEPORT TROLL", "🧲")
CreateButton(TrollScroll, "🧲 Bring All", Color3.fromRGB(255, 140, 0), function()
    local r = GetRoot()
    if r then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then hrp.CFrame = r.CFrame + Vector3.new(math.random(-4,4), 3, math.random(-4,4)) end
            end
        end
    end
end)
CreateToggle(TrollScroll, "Loop Bring All", false, function(v) Flags.LoopBring = v end)

CreateSection(TrollScroll, "MOVEMENT TROLL", "🌀")
CreateButton(TrollScroll, "❄️ Freeze All", Color3.fromRGB(100, 150, 255), function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.Anchored = true end
        end
    end
end)
CreateButton(TrollScroll, "🔥 Unfreeze All", Color3.fromRGB(255, 100, 50), function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.Anchored = false end
        end
    end
end)
CreateButton(TrollScroll, "💨 Push All", Color3.fromRGB(200, 100, 255), function()
    local r = GetRoot()
    if r then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local dir = (hrp.Position - r.Position).Unit
                    hrp.Velocity = dir * 150
                end
            end
        end
    end
end)

-- ============================================
-- SETTINGS TAB
-- ============================================
CreateSection(SetScroll, "UTILITY", "🔧")
CreateToggle(SetScroll, "Anti AFK", true, function(v) Flags.AntiAFK = v end)
CreateToggle(SetScroll, "Full Bright", false, function(v)
    Flags.FullBright = v
    Lighting.Brightness = v and 3 or 1
    Lighting.FogEnd = v and 99999 or 10000
end)
CreateButton(SetScroll, "🔄 Server Hop", Color3.fromRGB(100, 200, 100), function()
    local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100"
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if ok then
        local data = HttpService:JSONDecode(res)
        if data and data.data and #data.data > 0 then
            for _, s in ipairs(data.data) do
                if s.id ~= game.JobId then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, Player)
                    break
                end
            end
        end
    end
end)
CreateButton(SetScroll, "📉 FPS Boost", Color3.fromRGB(150, 100, 200), function()
    settings().Rendering.QualityLevel = "Level01"
    Lighting.GlobalShadows = false
end)
CreateButton(SetScroll, "🔄 Rejoin", Color3.fromRGB(50, 150, 220), function()
    TeleportService:Teleport(game.PlaceId, Player)
end)

CreateSection(SetScroll, "CREDITS", "💎")
CreateLabel(SetScroll, "🌟 Ambarus Delta Hub 🌟", Color3.fromRGB(255, 200, 50))
CreateLabel(SetScroll, "👑 TUANKU AmbaQu | JMK48 👑", Color3.fromRGB(255, 255, 255))
CreateLabel(SetScroll, "📱 Delta Android - Working! 📱", Color3.fromRGB(100, 255, 100))

-- ============================================
-- LOGO ICON CLICK
-- ============================================
LogoButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        LogoButton.Position = UDim2.new(1, -68, 0.2, 0)
    else
        LogoButton.Position = UDim2.new(1, -68, 0.5, -29)
    end
end)

-- Close button
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    LogoButton.Position = UDim2.new(1, -68, 0.5, -29)
end)

-- ============================================
-- MAIN LOOP
-- ============================================
RunService.Heartbeat:Connect(function()
    local char = GetChar()
    local hum = GetHum()
    local root = GetRoot()
    if not char or not root then return end
    
    -- Fly
    if Flags.Fly then
        local bv = root:FindFirstChild("FlyBV") or Instance.new("BodyVelocity")
        local bg = root:FindFirstChild("FlyBG") or Instance.new("BodyGyro")
        bv.Name = "FlyBV"; bv.MaxForce = Vector3.new(400000,400000,400000); bv.Parent = root
        bg.Name = "FlyBG"; bg.MaxTorque = Vector3.new(400000,400000,400000); bg.P = 30000; bg.D = 1000
        bg.CFrame = Camera.CFrame; bg.Parent = root
        
        local dir = Vector3.new(0,0,0)
        local spd = Flags.FlySpeed or 50
        local uis = UserInputService
        if uis:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
        if uis:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0,1,0) end
        if dir.Magnitude > 1 then dir = dir.Unit end
        bv.Velocity = dir * spd
    else
        local bv = root:FindFirstChild("FlyBV"); local bg = root:FindFirstChild("FlyBG")
        if bv then bv:Destroy() end; if bg then bg:Destroy() end
    end
    
    -- Noclip
    if Flags.Noclip then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end
    
    -- Spinbot
    if Flags.Spinbot then root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(12), 0) end
    
    -- Inf Jump
    if Flags.InfJump and hum then
        hum:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
        if hum.FloorMaterial ~= Enum.Material.Air then hum.Jump = true end
    end
    
    -- BHop
    if Flags.BHop and hum and UserInputService:IsKeyDown(Enum.KeyCode.W) then
        if hum.FloorMaterial ~= Enum.Material.Air and hum.MoveDirection.Magnitude > 0 then hum.Jump = true end
    end
    
    -- No Fall
    if Flags.NoFall and hum then hum.FallingDown = false end
    
    -- Anti Void
    if Flags.AntiVoid and root.Position.Y < -50 then
        root.CFrame = CFrame.new(root.Position.X, 50, root.Position.Z)
    end
    
    -- Loop Kill
    if Flags.LoopKill then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local h = p.Character:FindFirstChild("Humanoid")
                if h then h.Health = 0 end
            end
        end
    end
    
    -- Loop Bring
    if Flags.LoopBring then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then hrp.CFrame = root.CFrame + Vector3.new(math.random(-3,3), 2, math.random(-3,3)) end
            end
        end
    end
    
    -- ESP Update
    if Flags.ESP then
        for _, obj in ipairs(ESP_Objects) do
            if obj:IsA("BillboardGui") and obj.Name == "ESP" then
                local tc = obj.Parent
                local th = tc and tc:FindFirstChild("Humanoid")
                local lb = obj:FindFirstChildOfClass("TextLabel")
                if lb and th then
                    local tn = Players:GetPlayerFromCharacter(tc)
                    lb.Text = tn and tn.Name or "Player"
                    if Flags.ESPHealth then lb.Text = lb.Text .. " | " .. math.floor(th.Health) .. " HP" end
                    if Flags.ESPDist and root then
                        lb.Text = lb.Text .. " | " .. math.floor((root.Position - tc:GetPivot().Position).Magnitude) .. "m"
                    end
                end
            end
        end
    end
end)

-- Anti AFK
Players.LocalPlayer.Idled:Connect(function()
    if Flags.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0,0))
    end
end)

-- Fly Keybind
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then Flags.Fly = not Flags.Fly end
end)

-- Character Handler
Player.CharacterAdded:Connect(function(c)
    task.wait(0.5)
    Character = c
    Humanoid = c:WaitForChild("Humanoid")
    RootPart = c:WaitForChild("HumanoidRootPart")
    if Flags.God then Humanoid.MaxHealth = 9e9; Humanoid.Health = 9e9 end
    if Flags.Invis then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") or p:IsA("Decal") then p.Transparency = 1 end
        end
    end
    if Flags.ESP then task.wait(1); RefreshESP() end
end)

-- ============================================
-- ANTI DETECTION
-- ============================================
local mt = getrawmetatable(game)
if mt then
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local m = getnamecallmethod()
        if m == "Kick" or m == "Ban" then return nil end
        return old(self, ...)
    end)
    setreadonly(mt, true)
end

-- ============================================
-- SUCCESS
-- ============================================
Notify("✅ Ambarus Delta Hub", "Loaded! 30+ Fitur | Tekan 🌟 untuk buka!", 4)
print("🌟 AMBARUS DELTA HUB LOADED! 🌟")
print("👑 Untuk TUANKU AmbaQu - JMK48! 👑")

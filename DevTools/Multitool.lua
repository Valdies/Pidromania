local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")

local GlobalENV = getgenv and getgenv() or _G
local Typeof = typeof

local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

-- =====================================
-- ОЧИСТКА ПРЕДЫДУЩЕГО ЗАПУСКА
-- =====================================
if GlobalENV.PidromaniaConnections then
    for _, c in ipairs(GlobalENV.PidromaniaConnections) do pcall(function() c:Disconnect() end) end
end
GlobalENV.PidromaniaConnections = {}

local function track(conn)
    table.insert(GlobalENV.PidromaniaConnections, conn)
    return conn
end

pcall(function() RunService:UnbindFromRenderStep("PidromaniaDrone") end)
pcall(function() ContextActionService:UnbindAction("PidromaniaGeneralHotkeys") end)
pcall(function() ContextActionService:UnbindAction("DroneControlsOverride") end)
if GlobalENV.QuadcopterConnection then pcall(function() GlobalENV.QuadcopterConnection:Disconnect() end) end
if Workspace:FindFirstChild("LocalQuadcopter") then pcall(function() Workspace.LocalQuadcopter:Destroy() end) end
for _, name in ipairs({ "DroneUI", "AutoClickerUI" }) do
    local old = LocalPlayer.PlayerGui:FindFirstChild(name)
    if old then pcall(function() old:Destroy() end) end
end
pcall(function() UserInputService.MouseIconEnabled = true end)
pcall(function() mouse.TargetFilter = nil end)

-- Если прошлый запуск оставил персонажа в рэгдолле на тросе - возвращаем его в норму
do
    local char = LocalPlayer.Character
    if char then
        pcall(function()
            for _, d in ipairs(char:GetDescendants()) do
                if d.Name == "PidromaniaRagdoll" then
                    d:Destroy()
                elseif d:IsA("Motor6D") then
                    d.Enabled = true
                end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end)
    end
end

-- =====================================
-- ХЕЛПЕРЫ
-- =====================================
-- Создание объекта: свойства задаются до Parent (быстрее и без лишних перерисовок)
local function new(class, props, parent)
    local obj = Instance.new(class)
    if props then
        for k, v in pairs(props) do obj[k] = v end
    end
    if parent then obj.Parent = parent end
    return obj
end

local function tween(obj, time, goal, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), goal)
    tw:Play()
    return tw
end

local function pick(value, default)
    if type(value) == type(default) then return value end
    return default
end

-- =====================================
-- КОНФИГ И СТИЛЬ
-- =====================================
local CONFIG = {
    UiOffsetX = -290,
    MainOffsetY = 15,
    SettingsOffsetY = 250,
    SpyOffsetY = 480,
    DroneSpeed = 90,
    Acceleration = 3,
    HoverHeight = 5,
    Collision = false,
    TurnSpeed = 2.5,
    Deadzone = 0.05,
}

local STYLE = {
    Background = Color3.fromRGB(20, 20, 25),
    Panel = Color3.fromRGB(30, 30, 40),
    Button = Color3.fromRGB(60, 60, 80),
    Accent = Color3.fromRGB(50, 100, 255),
    ToggleOnColor = Color3.fromRGB(50, 100, 255),
    TextMain = Color3.fromRGB(200, 220, 255),
    TextSub = Color3.fromRGB(180, 180, 220),
    Danger = Color3.fromRGB(200, 50, 50),
    InspectColor = Color3.fromRGB(50, 200, 50),
    Success = Color3.fromRGB(0, 200, 100),
    Corner = UDim.new(0, 8),
    Font = Enum.Font.Gotham,
    FontBold = Enum.Font.GothamBold,
}

local function corner(obj, radius)
    return new("UICorner", { CornerRadius = radius or STYLE.Corner }, obj)
end

-- =====================================
-- СОСТОЯНИЕ
-- =====================================
local Settings = {
    RouteLog = false, Teleport = false, DeleteEnabled = false, InspectEnabled = false,
    PilotAllowed = false, AnalyzeGui = false, ClickerAllowed = false, PlatformAllowed = false,
}
local ActiveModes = { Deleting = false, Inspecting = false, Piloting = false, ClickerActive = false }

local DroneState = { Invisible = true, SunMode = true, HideUI = false }
local clickerCPS = 6
local clickAtCursor = false

local listOrder, labelsOrder = {}, {}
local uiName, settingsUiName, spyUiName = "PidromaniaTools", "PidromaniaSettings", "PidromaniaSpy"
local isUiVisible = true
local isMouseUnlocked = false

local isPowered = true
local camMode = "Orbit"
local originalStats = { WalkSpeed = 16, JumpPower = 50 }
local DroneModel, Hitbox, PrimaryPart, EyePart, linVel, alignOri
local Props = {}
local UI_Elements = {}
local Keys = { W = false, A = false, S = false, D = false, Q = false, E = false }
local currentVelocity = Vector3.zero
local orbitYaw, fpvRotation = 0, CFrame.identity
local propSpin, currentPropSpeed, planeRoll, tiltX, tiltZ = 0, 0, 0, 0, 0

-- =====================================
-- СОХРАНЕНИЕ НАСТРОЕК
-- =====================================
local SAVE_DIR = "@Pidromania"
local SAVE_FILE = SAVE_DIR .. "/PidromaniaTools.json"
local saveQueued = false

local function saveSettings()
    if not writefile or saveQueued then return end
    saveQueued = true
    task.delay(0.5, function()
        saveQueued = false
        pcall(function()
            if isfolder and makefolder and not isfolder(SAVE_DIR) then
                makefolder(SAVE_DIR)
            end
            writefile(SAVE_FILE, HttpService:JSONEncode({
                Drone = {
                    Invisible = DroneState.Invisible,
                    SunMode = DroneState.SunMode,
                    HideUI = DroneState.HideUI,
                    Collision = CONFIG.Collision,
                    Speed = CONFIG.DroneSpeed,
                },
                Clicker = { CPS = clickerCPS, AtCursor = clickAtCursor },
            }))
        end)
    end)
end

local function loadSettings()
    if not (isfile and readfile and isfile(SAVE_FILE)) then return end
    pcall(function()
        local data = HttpService:JSONDecode(readfile(SAVE_FILE))
        local d, c = data.Drone or {}, data.Clicker or {}
        DroneState.Invisible = pick(d.Invisible, DroneState.Invisible)
        DroneState.SunMode = pick(d.SunMode, DroneState.SunMode)
        DroneState.HideUI = pick(d.HideUI, DroneState.HideUI)
        CONFIG.Collision = pick(d.Collision, CONFIG.Collision)
        CONFIG.DroneSpeed = math.clamp(pick(d.Speed, CONFIG.DroneSpeed), 1, 300)
        clickerCPS = math.clamp(pick(c.CPS, clickerCPS), 0.1, 200)
        clickAtCursor = pick(c.AtCursor, clickAtCursor)
    end)
end
loadSettings()

-- =====================================
-- ANTI-AFK
-- =====================================
track(LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end))

-- =====================================
-- УТИЛИТЫ GUI-АНАЛИЗАТОРА
-- =====================================
local function colorToString(color)
    return string.format("RGB(%d, %d, %d)", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255))
end

local function getPath(instance)
    local path, current = "", instance
    while current and current ~= game do
        path = path == "" and current.Name or (current.Name .. "." .. path)
        current = current.Parent
    end
    return path
end

-- =====================================
-- УВЕДОМЛЕНИЯ (один ScreenGui на все)
-- =====================================
local NOTIFY_W, NOTIFY_H, NOTIFY_GAP, MAX_NOTIFICATIONS = 280, 55, 10, 3
local notifications = {}

do
    local old = CoreGui:FindFirstChild("PidromaniaNotify")
    if old then old:Destroy() end
end
local notifyGui = new("ScreenGui", {
    Name = "PidromaniaNotify", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100,
}, CoreGui)

local function layoutNotifications()
    for i, n in ipairs(notifications) do
        local fromBottom = 75 + (#notifications - i) * (NOTIFY_H + NOTIFY_GAP)
        n.YOffset = fromBottom
        tween(n.Frame, 0.3, { Position = UDim2.new(1, -NOTIFY_W - 10, 1, -fromBottom) })
    end
end

local function removeNotification(n)
    if n.Removed then return end
    n.Removed = true
    local idx = table.find(notifications, n)
    if idx then table.remove(notifications, idx) end
    layoutNotifications()
    tween(n.Frame, 0.3, { Position = UDim2.new(1, 50, 1, -n.YOffset) }, Enum.EasingDirection.In)
    task.delay(0.35, function() n.Frame:Destroy() end)
end

local function showNotification(titleText, statusText)
    local frame = new("Frame", {
        Size = UDim2.new(0, NOTIFY_W, 0, NOTIFY_H),
        Position = UDim2.new(1, 50, 1, -75),
        BackgroundColor3 = STYLE.Background,
        BorderSizePixel = 0,
    }, notifyGui)
    corner(frame, UDim.new(0, 10))

    new("TextLabel", {
        Size = UDim2.new(1, -10, 0, 20), Position = UDim2.new(0, 5, 0, 5), BackgroundTransparency = 1,
        TextColor3 = STYLE.TextSub, Text = titleText, Font = STYLE.FontBold, TextSize = 14,
    }, frame)
    new("TextLabel", {
        Size = UDim2.new(1, -10, 0, 25), Position = UDim2.new(0, 5, 0, 25), BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(240, 240, 255), Text = statusText, Font = STYLE.FontBold, TextSize = 18,
    }, frame)

    local n = { Frame = frame, YOffset = 0, Removed = false }
    table.insert(notifications, n)
    while #notifications > MAX_NOTIFICATIONS do removeNotification(notifications[1]) end
    layoutNotifications()
    task.delay(3, function() removeNotification(n) end)
end

-- =====================================
-- АВТОКЛИКЕР
-- =====================================
local function createAutoClickerUI()
    if LocalPlayer.PlayerGui:FindFirstChild("AutoClickerUI") then return end

    local screenGui = new("ScreenGui", { Name = "AutoClickerUI", ResetOnSpawn = false, IgnoreGuiInset = true })
    local mainFrame = new("Frame", {
        Name = "MainFrame", Size = UDim2.new(0, 240, 0, 200), Position = UDim2.new(0, 15, 1, -240),
        BackgroundColor3 = STYLE.Background, BorderSizePixel = 0,
    }, screenGui)
    corner(mainFrame)

    local header = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = STYLE.Panel }, mainFrame)
    corner(header)
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 1, -10),
        BackgroundColor3 = STYLE.Panel, BorderSizePixel = 0,
    }, header)
    new("TextLabel", {
        Text = "AutoClicker System", Size = UDim2.new(1, -15, 1, 0), Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1, TextColor3 = STYLE.ToggleOnColor, Font = STYLE.FontBold, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local content = new("Frame", {
        Name = "ContentFrame", Size = UDim2.new(1, -20, 1, -50), Position = UDim2.new(0, 10, 0, 45),
        BackgroundTransparency = 1,
    }, mainFrame)
    new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) }, content)

    new("TextLabel", {
        Name = "StatusLabel", Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1,
        TextColor3 = ActiveModes.ClickerActive and STYLE.Success or STYLE.Danger, Font = STYLE.FontBold, TextSize = 13,
        Text = ActiveModes.ClickerActive and "СТАТУС: АКТИВЕН (U)" or "СТАТУС: ОЖИДАНИЕ (U)",
        TextXAlignment = Enum.TextXAlignment.Left,
    }, content)
    new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, TextColor3 = STYLE.TextMain,
        Font = STYLE.Font, TextSize = 13, Text = "Кликов в секунду (CPS):", TextXAlignment = Enum.TextXAlignment.Left,
    }, content)

    local cpsInput = new("TextBox", {
        Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = STYLE.Button, TextColor3 = Color3.new(1, 1, 1),
        Font = STYLE.FontBold, TextSize = 14, Text = tostring(clickerCPS), PlaceholderText = "Введите число (напр. 6)",
    }, content)
    corner(cpsInput, UDim.new(0, 6))
    cpsInput.FocusLost:Connect(function()
        local val = tonumber(cpsInput.Text)
        if val and val > 0 then
            clickerCPS = math.min(val, 200)
            cpsInput.Text = tostring(clickerCPS)
            saveSettings()
            showNotification("АВТОКЛИКЕР", "СКОРОСТЬ: " .. clickerCPS .. " CPS")
        else
            cpsInput.Text = tostring(clickerCPS)
        end
    end)

    local modeBtn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = clickAtCursor and STYLE.Accent or STYLE.Button,
        TextColor3 = Color3.new(1, 1, 1), Font = STYLE.FontBold, TextSize = 12,
        Text = clickAtCursor and "Цель: КУРСОР МЫШИ" or "Цель: ЛЕВЫЙ УГОЛ",
    }, content)
    corner(modeBtn, UDim.new(0, 6))
    modeBtn.MouseButton1Click:Connect(function()
        clickAtCursor = not clickAtCursor
        modeBtn.BackgroundColor3 = clickAtCursor and STYLE.Accent or STYLE.Button
        modeBtn.Text = clickAtCursor and "Цель: КУРСОР МЫШИ" or "Цель: ЛЕВЫЙ УГОЛ"
        saveSettings()
    end)

    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

task.spawn(function()
    while true do
        if ActiveModes.ClickerActive and clickerCPS > 0 then
            local x, y = 5, 40
            if clickAtCursor then
                local m = UserInputService:GetMouseLocation()
                x, y = m.X, m.Y
            end
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
            task.wait(0.01)
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
            task.wait(math.max(0, 1 / clickerCPS - 0.01))
        else
            task.wait(0.1)
        end
    end
end)

-- =====================================
-- ДРОН: СОСТОЯНИЕ ПЕРСОНАЖА / ВНЕШНИЙ ВИД
-- =====================================
local function setCharacterState(stateName)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    hrp.Anchored = false
    hum.PlatformStand = false
    if stateName == "StartControl" then
        originalStats.WalkSpeed = hum.WalkSpeed
        originalStats.JumpPower = hum.JumpPower
        hum.WalkSpeed, hum.JumpPower = 0, 0
    elseif stateName == "StopControl" then
        hum.WalkSpeed, hum.JumpPower = originalStats.WalkSpeed, originalStats.JumpPower
    end
end

local function updateDroneAppearance()
    if not DroneModel or not Hitbox then return end
    Hitbox.CanCollide = CONFIG.Collision
    local alpha = DroneState.Invisible and 1 or (CONFIG.Collision and 0 or 0.4)
    if PrimaryPart then PrimaryPart.Transparency = alpha end
    if EyePart then EyePart.Transparency = alpha end
    for _, p in ipairs(Props) do
        p.Arm.Transparency = alpha
        p.Prop.Transparency = DroneState.Invisible and 1 or (CONFIG.Collision and 0.2 or 0.6)
    end
end

local SUN_COLOR = Color3.fromRGB(255, 255, 200)

local function updateDroneLighting()
    if not EyePart then return end
    local light = EyePart:FindFirstChildOfClass("PointLight")
    if isPowered then
        local sun = DroneState.SunMode
        EyePart.Color = sun and SUN_COLOR or STYLE.ToggleOnColor
        EyePart.Material = Enum.Material.Neon
        if light then
            light.Color = EyePart.Color
            light.Brightness = sun and 15 or 2
            light.Range = sun and 60 or 12
            light.Shadows = sun
            light.Enabled = true
        end
    else
        EyePart.Color = Color3.fromRGB(30, 30, 30)
        EyePart.Material = Enum.Material.Glass
        if light then light.Enabled = false end
    end
end

local function updateDroneUIHints()
    if not ActiveModes.Piloting or not UI_Elements.Status then return end
    local camText = camMode == "Orbit" and "Орбита" or "Самолет"
    local pwrText = isPowered and "<font color='#00C864'>ВКЛ</font>" or "<font color='#C83232'>ВЫКЛ</font>"
    UI_Elements.Status.RichText = true
    UI_Elements.Status.Text = string.format("Кам: %s  |  Питание: %s", camText, pwrText)

    if camMode == "Plane" then
        UI_Elements.Hints.Text = "[САМОЛЕТ]\nМышь - Направление\nW / S - Газ / Тормоз\nA / D - Скользить вбок\nJ - Вернуться в орбиту\nB - Выкл/Вкл двигатели\nK - Скрыть/показать UI\nT / ЛКМ по себе - Захват"
    else
        UI_Elements.Hints.Text = "[УПРАВЛЕНИЕ]\nW A S D - Движение\nE / Q - Вверх / Вниз\nB - Выкл/Вкл двигатели\nJ - Режим Самолета\nK - Скрыть/показать UI\nT / ЛКМ по себе - Захват"
    end
end

local function applyDroneUIVisibility()
    local ui = LocalPlayer.PlayerGui:FindFirstChild("DroneUI")
    if ui then ui.Enabled = not DroneState.HideUI end
end

local function createDroneVehicle()
    local model = new("Model", { Name = "LocalQuadcopter" })

    Hitbox = new("Part", {
        Name = "DroneHitbox", Size = Vector3.new(2.2, 0.8, 2.2), Transparency = 1,
        CanCollide = CONFIG.Collision, Anchored = false, Massless = false,
        CustomPhysicalProperties = PhysicalProperties.new(0.3, 0.1, 0.1, 1, 1),
    }, model)

    local attach = new("Attachment", nil, Hitbox)
    linVel = new("LinearVelocity", {
        Attachment0 = attach, RelativeTo = Enum.ActuatorRelativeTo.World,
        MaxForce = 150000, VectorVelocity = Vector3.zero,
    }, Hitbox)
    alignOri = new("AlignOrientation", {
        Attachment0 = attach, Mode = Enum.OrientationAlignmentMode.OneAttachment,
        MaxTorque = 150000, Responsiveness = 40,
    }, Hitbox)

    PrimaryPart = new("Part", {
        Size = Vector3.new(1.2, 0.4, 1.2), Color = Color3.fromRGB(30, 30, 40),
        Anchored = true, CanCollide = false, Massless = true,
    }, model)

    EyePart = new("Part", {
        Size = Vector3.new(0.6, 0.45, 0.6), Color = STYLE.ToggleOnColor, Material = Enum.Material.Neon,
        Anchored = true, CanCollide = false,
    }, model)
    new("PointLight", { Color = STYLE.ToggleOnColor, Brightness = 2, Range = 12 }, EyePart)

    local offsets = {
        Vector3.new(0.8, 0.2, 0.8), Vector3.new(-0.8, 0.2, 0.8),
        Vector3.new(0.8, 0.2, -0.8), Vector3.new(-0.8, 0.2, -0.8),
    }
    Props = {}
    for i, offset in ipairs(offsets) do
        local arm = new("Part", {
            Size = Vector3.new(0.2, 0.2, 1.5), Color = STYLE.Button, Anchored = true, CanCollide = false,
        }, model)
        local prop = new("Part", {
            Size = Vector3.new(1.2, 0.1, 1.2), Color = Color3.fromRGB(200, 255, 255),
            Material = Enum.Material.ForceField, Anchored = true, CanCollide = false,
        }, model)
        new("CylinderMesh", nil, prop)
        table.insert(Props, { Arm = arm, Prop = prop, Offset = offset, Index = i })
    end

    model.Parent = Workspace
    return model
end

-- =====================================
-- ДРОН: ЗАХВАТ ПЕРСОНАЖА ТРОСОМ (рэгдолл-груз)
-- =====================================
local RAG_NAME = "PidromaniaRagdoll"
local GRAB = {
    Length = 14,       -- длина троса в висящем состоянии (studs)
    ClawSpeed = 160,   -- скорость вылета крюка (studs/сек)
    ReelSpeed = 70,    -- скорость подтягивания, если ты был далеко (studs/сек)
    JointAngle = 55,   -- свобода сгибания суставов в рэгдолле (градусы)
    TwistAngle = 40,
}
local ROPE_COLOR = Color3.fromRGB(110, 80, 50)

local grab = {
    Active = false,    -- трос зацеплен, персонаж висит
    Busy = false,      -- крюк в полёте
    Token = 0,         -- инвалидирует старый полёт при отмене
    Char = nil,
    Conn = nil,
    Claw = nil,
    Rope = nil,
    Created = {},      -- всё, что создали (трос, аттачменты, констрейнты) - чистим при отпускании
    Motors = {},       -- Motor6D, которые мы отключили
}

local function refreshGrabUI()
    if UI_Elements.RefreshGrab then UI_Elements.RefreshGrab() end
end

local function ragdollOn(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    grab.Motors = {}

    for _, m in ipairs(char:GetDescendants()) do
        if m:IsA("Motor6D") and m.Name ~= "RootJoint" and m.Part0 and m.Part1
            and m.Part0.Parent == char and m.Part1.Parent == char then
            local isNeck = m.Name == "Neck"
            local a0 = new("Attachment", { Name = RAG_NAME, CFrame = m.C0 }, m.Part0)
            local a1 = new("Attachment", { Name = RAG_NAME, CFrame = m.C1 }, m.Part1)
            local socket = new("BallSocketConstraint", {
                Name = RAG_NAME, Attachment0 = a0, Attachment1 = a1,
                LimitsEnabled = true, UpperAngle = isNeck and 35 or GRAB.JointAngle,
                TwistLimitsEnabled = true,
                TwistLowerAngle = isNeck and -25 or -GRAB.TwistAngle,
                TwistUpperAngle = isNeck and 25 or GRAB.TwistAngle,
            }, m.Part0)
            -- соседние части не должны толкаться
            local noCol = new("NoCollisionConstraint", { Name = RAG_NAME, Part0 = m.Part0, Part1 = m.Part1 }, m.Part0)
            table.insert(grab.Created, a0)
            table.insert(grab.Created, a1)
            table.insert(grab.Created, socket)
            table.insert(grab.Created, noCol)
            m.Enabled = false
            table.insert(grab.Motors, m)
        end
    end

    -- чтобы дрон не бился об висящего персонажа, если включена коллизия
    if Hitbox then
        for _, p in ipairs(char:GetChildren()) do
            if p:IsA("BasePart") then
                local nc = new("NoCollisionConstraint", { Name = RAG_NAME, Part0 = Hitbox, Part1 = p }, Hitbox)
                table.insert(grab.Created, nc)
            end
        end
    end

    if hum then
        hum.PlatformStand = true
        hum:ChangeState(Enum.HumanoidStateType.Physics)
    end
    if hrp then hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0) end
end

local function releaseGrab()
    grab.Token += 1
    if grab.Conn then grab.Conn:Disconnect() grab.Conn = nil end
    if grab.Claw then pcall(function() grab.Claw:Destroy() end) grab.Claw = nil end

    local wasActive = grab.Active
    local char = grab.Char
    grab.Active, grab.Busy, grab.Rope = false, false, nil

    for _, o in ipairs(grab.Created) do pcall(function() o:Destroy() end) end
    grab.Created = {}
    for _, m in ipairs(grab.Motors) do
        if m.Parent then m.Enabled = true end
    end
    grab.Motors = {}

    if wasActive and char and char.Parent then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp then
            -- ставим персонажа на ноги, сохраняя скорость (улетает по инерции)
            local vel = hrp.AssemblyLinearVelocity
            local _, yaw = hrp.CFrame:ToOrientation()
            hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 2, 0)) * CFrame.Angles(0, yaw, 0)
            hrp.AssemblyLinearVelocity = vel
            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end
        if hum and hum.Health > 0 then
            hum.PlatformStand = false
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end
    grab.Char = nil
    refreshGrabUI()
end

local function startGrab()
    if grab.Active or grab.Busy or not (Hitbox and DroneModel) then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) or hum.Health <= 0 then return end

    grab.Busy, grab.Char = true, char
    grab.Token += 1
    local token = grab.Token

    local droneAtt = new("Attachment", { Name = RAG_NAME, Position = Vector3.new(0, -0.4, 0) }, Hitbox)
    table.insert(grab.Created, droneAtt)

    -- крюк, который летит к персонажу, и верёвка-луч за ним
    local claw = new("Part", {
        Name = "DroneClaw", Shape = Enum.PartType.Ball, Size = Vector3.new(0.6, 0.6, 0.6),
        Color = Color3.fromRGB(180, 180, 190), Material = Enum.Material.Metal,
        Anchored = true, CanCollide = false, CanTouch = false, Massless = true,
        CFrame = Hitbox.CFrame * CFrame.new(0, -0.4, 0),
    }, DroneModel)
    local clawAtt = new("Attachment", nil, claw)
    new("Beam", {
        Attachment0 = droneAtt, Attachment1 = clawAtt, Width0 = 0.15, Width1 = 0.15,
        FaceCamera = true, Segments = 1, Color = ColorSequence.new(ROPE_COLOR),
    }, claw)
    grab.Claw = claw

    local reeling = false
    grab.Conn = RunService.Heartbeat:Connect(function(dt)
        if token ~= grab.Token then return end
        if not (hrp.Parent and Hitbox and Hitbox.Parent and hum.Health > 0) then
            releaseGrab()
            return
        end

        if not reeling then
            -- фаза 1: крюк летит к персонажу
            local pos = claw.Position
            local to = hrp.Position - pos
            local step = GRAB.ClawSpeed * dt
            if to.Magnitude > step + 1 then
                claw.CFrame = CFrame.new(pos + to.Unit * step)
                return
            end

            -- фаза 2: зацепили
            reeling = true
            claw:Destroy()
            grab.Claw = nil

            local charAtt = new("Attachment", { Name = RAG_NAME, Position = Vector3.new(0, 0.5, 0) }, hrp)
            table.insert(grab.Created, charAtt)
            grab.Rope = new("RopeConstraint", {
                Name = RAG_NAME, Attachment0 = droneAtt, Attachment1 = charAtt,
                Length = math.max(GRAB.Length, (hrp.Position - Hitbox.Position).Magnitude + 1),
                Visible = true, Thickness = 0.15, Color = BrickColor.new("Reddish brown"),
            }, Hitbox)
            table.insert(grab.Created, grab.Rope)

            ragdollOn(char)
            grab.Active, grab.Busy = true, false
            refreshGrabUI()
            showNotification("ЗАХВАТ", "ТРОС ЗАЦЕПЛЕН")
            return
        end

        -- фаза 3: подтягиваем до рабочей длины и не даём гуманоиду встать
        local rope = grab.Rope
        if rope and rope.Length > GRAB.Length then
            rope.Length = math.max(GRAB.Length, rope.Length - GRAB.ReelSpeed * dt)
        end
        if not hum.PlatformStand then hum.PlatformStand = true end
    end)
    refreshGrabUI()
end

local function toggleGrab()
    if grab.Active or grab.Busy then
        releaseGrab()
        showNotification("ЗАХВАТ", "ОТПУЩЕН")
    else
        startGrab()
    end
end

-- =====================================
-- ДРОН: UI
-- =====================================
local function createDroneUI()
    local screenGui = new("ScreenGui", { Name = "DroneUI", ResetOnSpawn = false, IgnoreGuiInset = true })
    local mainFrame = new("Frame", {
        Name = "MainFrame", Size = UDim2.new(0, 280, 0, 485), Position = UDim2.new(0, 15, 1, -500),
        BackgroundColor3 = STYLE.Background, BorderSizePixel = 0,
    }, screenGui)
    corner(mainFrame)

    local header = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = STYLE.Panel }, mainFrame)
    corner(header)
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 1, -10),
        BackgroundColor3 = STYLE.Panel, BorderSizePixel = 0,
    }, header)
    new("TextLabel", {
        Text = "Quadcopter Control", Size = UDim2.new(1, -15, 1, 0), Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1, TextColor3 = STYLE.TextMain, Font = STYLE.FontBold, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local content = new("Frame", {
        Size = UDim2.new(1, -20, 1, -50), Position = UDim2.new(0, 10, 0, 45), BackgroundTransparency = 1,
    }, mainFrame)
    new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, content)

    UI_Elements.Status = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, TextColor3 = STYLE.TextMain,
        Font = STYLE.Font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    }, content)
    UI_Elements.Speed = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(100, 200, 255),
        Font = STYLE.FontBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    }, content)

    -- Лимит скорости
    local speedFrame = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, content)
    local function speedButton(text, pos)
        local b = new("TextButton", {
            Size = UDim2.new(0, 35, 1, 0), Position = pos, Text = text, BackgroundColor3 = STYLE.Button,
            TextColor3 = Color3.new(1, 1, 1), Font = STYLE.FontBold, TextSize = 18,
        }, speedFrame)
        corner(b, UDim.new(0, 6))
        return b
    end
    local btnMinus = speedButton("-", UDim2.new(0, 0, 0, 0))
    local btnPlus = speedButton("+", UDim2.new(1, -35, 0, 0))
    UI_Elements.MaxSpeedTxt = new("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0), Position = UDim2.new(0, 40, 0, 0), BackgroundTransparency = 1,
        TextColor3 = STYLE.TextMain, Font = STYLE.FontBold, TextSize = 13,
    }, speedFrame)

    local function updateSpeedUI() UI_Elements.MaxSpeedTxt.Text = "Лимит: " .. CONFIG.DroneSpeed end
    local function changeSpeed(amount)
        if amount > 0 then
            CONFIG.DroneSpeed = CONFIG.DroneSpeed == 1 and 5 or math.min(300, CONFIG.DroneSpeed + 5)
        else
            CONFIG.DroneSpeed = CONFIG.DroneSpeed <= 5 and 1 or math.max(1, CONFIG.DroneSpeed - 5)
        end
        updateSpeedUI()
        saveSettings()
    end
    btnMinus.MouseButton1Click:Connect(function() changeSpeed(-5) end)
    btnPlus.MouseButton1Click:Connect(function() changeSpeed(5) end)

    -- Универсальная кнопка-переключатель (с автосохранением)
    local function makeToggleBtn(label, getter, onToggle)
        local b = new("TextButton", {
            Size = UDim2.new(1, 0, 0, 30), TextColor3 = Color3.new(1, 1, 1), Font = STYLE.FontBold, TextSize = 12,
        })
        corner(b, UDim.new(0, 6))
        local function refresh()
            local on = getter()
            b.Text = label .. ": " .. (on and "ВКЛ" or "ВЫКЛ")
            b.BackgroundColor3 = on and STYLE.Success or STYLE.Danger
        end
        b.MouseButton1Click:Connect(function()
            onToggle()
            refresh()
            saveSettings()
        end)
        refresh()
        b.Parent = content
    end

    makeToggleBtn("Коллизия", function() return CONFIG.Collision end, function()
        CONFIG.Collision = not CONFIG.Collision
        updateDroneAppearance()
    end)
    makeToggleBtn("Невидимость", function() return DroneState.Invisible end, function()
        DroneState.Invisible = not DroneState.Invisible
        updateDroneAppearance()
    end)
    makeToggleBtn("Солнце", function() return DroneState.SunMode end, function()
        DroneState.SunMode = not DroneState.SunMode
        updateDroneLighting()
    end)
    makeToggleBtn("Скрыть UI (K)", function() return DroneState.HideUI end, function()
        DroneState.HideUI = not DroneState.HideUI
        applyDroneUIVisibility()
    end)

    -- Кнопка захвата тросом (состояние не сохраняется в файл)
    local grabBtn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 30), TextColor3 = Color3.new(1, 1, 1), Font = STYLE.FontBold, TextSize = 12,
    })
    corner(grabBtn, UDim.new(0, 6))
    UI_Elements.RefreshGrab = function()
        local on = grab.Active or grab.Busy
        grabBtn.Text = on and "Трос (T): ОТПУСТИТЬ" or "Трос (T): ЗАХВАТИТЬ МЕНЯ"
        grabBtn.BackgroundColor3 = on and STYLE.Danger or STYLE.Accent
    end
    grabBtn.MouseButton1Click:Connect(toggleGrab)
    UI_Elements.RefreshGrab()
    grabBtn.Parent = content

    new("Frame", { Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = STYLE.Button, BorderSizePixel = 0 }, content)

    UI_Elements.Hints = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 125), BackgroundTransparency = 1, TextColor3 = STYLE.TextSub,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        Font = STYLE.Font, TextSize = 12,
    }, content)

    screenGui.Enabled = not DroneState.HideUI
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    updateSpeedUI()
    return screenGui
end

-- =====================================
-- ДРОН: УПРАВЛЕНИЕ
-- =====================================
local function getSafeDronePosition()
    local pos = Camera.CFrame.Position
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then pos = hrp.Position end

    if pos.Y < -400 or pos.Y ~= pos.Y then
        local spawns = {}
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("SpawnLocation") then table.insert(spawns, obj) end
        end
        if #spawns > 0 then return spawns[math.random(1, #spawns)].Position + Vector3.new(0, 15, 0) end
        return Vector3.new(0, 150, 0)
    end
    return pos + Vector3.new(0, CONFIG.HoverHeight, 0)
end

local KeyToState = {
    [Enum.KeyCode.W] = "W", [Enum.KeyCode.A] = "A", [Enum.KeyCode.S] = "S",
    [Enum.KeyCode.D] = "D", [Enum.KeyCode.Q] = "Q", [Enum.KeyCode.E] = "E",
}

local function handleDroneInput(_, inputState, inputObject)
    if not ActiveModes.Piloting then return Enum.ContextActionResult.Pass end
    local isPressed = (inputState == Enum.UserInputState.Begin)
    local key = inputObject.KeyCode

    local stateKey = KeyToState[key]
    if stateKey then
        Keys[stateKey] = isPressed
    elseif key == Enum.KeyCode.B and isPressed then
        isPowered = not isPowered
        updateDroneLighting()
        updateDroneUIHints()
    elseif key == Enum.KeyCode.K and isPressed then
        DroneState.HideUI = not DroneState.HideUI
        applyDroneUIVisibility()
        saveSettings()
        showNotification("UI ДРОНА", DroneState.HideUI and "СКРЫТ (K - показать)" or "ПОКАЗАН")
    elseif key == Enum.KeyCode.T and isPressed then
        toggleGrab()
    elseif key == Enum.KeyCode.J and isPressed then
        camMode = camMode == "Orbit" and "Plane" or "Orbit"
        if camMode == "Orbit" then
            Camera.CameraType = Enum.CameraType.Custom
            Camera.CameraSubject = PrimaryPart
            local _, y = fpvRotation:ToOrientation()
            orbitYaw = y
        else
            Camera.CameraType = Enum.CameraType.Scriptable
            fpvRotation = CFrame.Angles(0, orbitYaw, 0)
        end
        updateDroneUIHints()
    end
    return Enum.ContextActionResult.Sink
end

local function toggleDroneSystem(state)
    if state then
        isPowered = true
        camMode = "Orbit"
        Camera = Workspace.CurrentCamera
        DroneModel = createDroneVehicle()
        createDroneUI()
        updateDroneAppearance()
        updateDroneLighting()

        -- чтобы дрон/крюк не перекрывали клики мыши по персонажу
        pcall(function() mouse.TargetFilter = DroneModel end)

        Hitbox.Position = getSafeDronePosition()
        orbitYaw = math.atan2(-Camera.CFrame.LookVector.X, -Camera.CFrame.LookVector.Z)
        fpvRotation = CFrame.Angles(0, orbitYaw, 0)
        tiltX, tiltZ, planeRoll = 0, 0, 0
        currentVelocity = Vector3.zero

        Camera.CameraType = Enum.CameraType.Custom
        Camera.CameraSubject = PrimaryPart

        setCharacterState("StartControl")
        updateDroneUIHints()

        ContextActionService:BindActionAtPriority(
            "DroneControlsOverride", handleDroneInput, false, Enum.ContextActionPriority.High.Value + 10,
            Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
            Enum.KeyCode.Q, Enum.KeyCode.E, Enum.KeyCode.B, Enum.KeyCode.J, Enum.KeyCode.K, Enum.KeyCode.T
        )
    else
        -- сначала отпускаем груз, пока дрон ещё существует
        releaseGrab()

        Camera = Workspace.CurrentCamera
        Camera.CameraType = Enum.CameraType.Custom
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then Camera.CameraSubject = hum end
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default

        setCharacterState("StopControl")
        ContextActionService:UnbindAction("DroneControlsOverride")
        pcall(function() mouse.TargetFilter = nil end)

        if DroneModel then DroneModel:Destroy() DroneModel = nil end
        Hitbox, PrimaryPart, EyePart = nil, nil, nil
        local ui = LocalPlayer.PlayerGui:FindFirstChild("DroneUI")
        if ui then ui:Destroy() end
        UI_Elements.Status, UI_Elements.Speed, UI_Elements.Hints, UI_Elements.RefreshGrab = nil, nil, nil, nil
        for k in pairs(Keys) do Keys[k] = false end
    end
end

-- =====================================
-- ОСНОВНОЙ UI (лог координат)
-- =====================================
local function createMainUI()
    local old = CoreGui:FindFirstChild(uiName)
    if old then old:Destroy() end

    local screenGui = new("ScreenGui", { Name = uiName, ResetOnSpawn = false, IgnoreGuiInset = true })
    local frame = new("Frame", {
        Name = "MainFrame", Size = UDim2.new(0, 280, 0, 230),
        Position = UDim2.new(1, CONFIG.UiOffsetX, 0, CONFIG.MainOffsetY),
        BackgroundColor3 = STYLE.Background, BorderSizePixel = 0,
    }, screenGui)
    corner(frame)

    local header = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = STYLE.Panel }, frame)
    corner(header)
    new("TextLabel", {
        Text = "Pidromania Tools", Size = UDim2.new(1, -15, 1, 0), Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1, TextColor3 = STYLE.TextMain, Font = STYLE.FontBold, TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local scroll = new("ScrollingFrame", {
        Name = "ListContainer", Size = UDim2.new(1, -10, 1, -90), Position = UDim2.new(0, 5, 0, 45),
        BackgroundTransparency = 1, ScrollBarThickness = 4, ScrollBarImageColor3 = STYLE.Button,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), BorderSizePixel = 0,
    }, frame)
    new("UIListLayout", { Padding = UDim.new(0, 4) }, scroll)

    local copyBtn = new("TextButton", {
        Name = "CopyAllBtn", Size = UDim2.new(1, -10, 0, 35), Position = UDim2.new(0, 5, 1, -40),
        BackgroundColor3 = STYLE.Button, TextColor3 = Color3.fromRGB(240, 245, 255), Text = "COPY DATA",
        Font = STYLE.FontBold, TextSize = 14,
    }, frame)
    corner(copyBtn)

    local function flash(color, text)
        copyBtn.BackgroundColor3, copyBtn.Text = color, text
        task.delay(1, function()
            copyBtn.BackgroundColor3, copyBtn.Text = STYLE.Button, "COPY DATA"
        end)
    end
    copyBtn.MouseButton1Click:Connect(function()
        if #listOrder == 0 then return flash(STYLE.Danger, "EMPTY!") end
        local lines = {}
        for i, coords in ipairs(listOrder) do lines[i] = labelsOrder[i] .. " - " .. coords end
        if setclipboard then setclipboard(table.concat(lines, "\n")) end
        flash(STYLE.Success, "COPIED")
    end)

    screenGui.Parent = CoreGui
end

local function addCoordinateToUI(coordsString, label)
    local gui = CoreGui:FindFirstChild(uiName)
    local container = gui and gui:FindFirstChild("MainFrame") and gui.MainFrame:FindFirstChild("ListContainer")
    if not container then return end
    local entry = new("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1 }, container)
    new("TextLabel", {
        Text = label .. " - " .. coordsString, Size = UDim2.new(1, -5, 1, 0), Position = UDim2.new(0, 5, 0, 0),
        BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1), Font = STYLE.Font, TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, entry)
    task.wait()
    container.CanvasPosition = Vector2.new(0, container.AbsoluteCanvasSize.Y)
end

-- =====================================
-- UI НАСТРОЕК
-- =====================================
local function createSettingsUI()
    local old = CoreGui:FindFirstChild(settingsUiName)
    if old then old:Destroy() end

    local screenGui = new("ScreenGui", { Name = settingsUiName, ResetOnSpawn = false, IgnoreGuiInset = true })
    local frame = new("Frame", {
        Name = "SettingsFrame", Size = UDim2.new(0, 280, 0, 220),
        Position = UDim2.new(1, CONFIG.UiOffsetX, 0, CONFIG.SettingsOffsetY), BackgroundColor3 = STYLE.Background,
    }, screenGui)
    corner(frame)

    local header = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = STYLE.Panel }, frame)
    corner(header)
    new("TextLabel", {
        Text = "System Controls", Size = UDim2.new(1, -15, 1, 0), Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1, TextColor3 = STYLE.TextMain, Font = STYLE.FontBold, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local list = new("ScrollingFrame", {
        Size = UDim2.new(1, -10, 0, 180), Position = UDim2.new(0, 5, 0, 35), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = STYLE.Button, ClipsDescendants = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
    }, frame)
    new("UIListLayout", { Padding = UDim.new(0, 5) }, list)

    local onChanged = {
        DeleteEnabled = function(v) if not v then ActiveModes.Deleting = false end end,
        InspectEnabled = function(v) if not v then ActiveModes.Inspecting = false end end,
        PilotAllowed = function(v)
            if not v and ActiveModes.Piloting then
                ActiveModes.Piloting = false
                toggleDroneSystem(false)
                showNotification("КВАДРОКОПТЕР", "ОТКЛЮЧЕН")
            end
        end,
        ClickerAllowed = function(v)
            if v then
                createAutoClickerUI()
            else
                if ActiveModes.ClickerActive then
                    ActiveModes.ClickerActive = false
                    showNotification("АВТОКЛИКЕР", "ВЫКЛЮЧЕН")
                end
                local ui = LocalPlayer.PlayerGui:FindFirstChild("AutoClickerUI")
                if ui then ui:Destroy() end
            end
        end,
    }

    local function createToggle(name, key)
        local row = new("Frame", { Size = UDim2.new(1, -5, 0, 28), BackgroundTransparency = 1 }, list)
        new("TextLabel", {
            Text = name, Size = UDim2.new(0.6, 0, 1, 0), BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1),
            Font = STYLE.Font, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
        local bg = new("Frame", {
            Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -45, 0.5, -10), BackgroundColor3 = STYLE.Button,
        }, row)
        corner(bg, UDim.new(0, 10))
        local knob = new("Frame", {
            Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, -8),
            BackgroundColor3 = Color3.fromRGB(200, 200, 200),
        }, bg)
        corner(knob, UDim.new(0, 8))

        local function refresh()
            local on = Settings[key]
            bg.BackgroundColor3 = on and STYLE.ToggleOnColor or STYLE.Button
            knob.BackgroundColor3 = on and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 200)
            tween(knob, 0.2, { Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) })
        end

        row.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            Settings[key] = not Settings[key]
            refresh()
            if onChanged[key] then onChanged[key](Settings[key]) end
        end)
        refresh()
    end

    createToggle("Log Coords (Z)", "RouteLog")
    createToggle("Teleport (X)", "Teleport")
    createToggle("Delete (C)", "DeleteEnabled")
    createToggle("Inspect (V)", "InspectEnabled")
    createToggle("Allow Pilot (H)", "PilotAllowed")
    createToggle("Analyze GUI (P)", "AnalyzeGui")
    createToggle("AutoClicker (U)", "ClickerAllowed")
    createToggle("Platform (B)", "PlatformAllowed")

    screenGui.Parent = CoreGui
end

-- =====================================
-- SPY UI
-- =====================================
local dropdownMode, spectatingPlayer, originalCameraSubject = nil, nil, nil
local activeSpyPage = "http"
local spectateCharConn, teleportingToPlayer, originalPosition = nil, nil, nil
local pages, buttons = {}, {}
local dropdownList, remoteSpyList, httpSpyPage
local MAX_HTTP_LOGS = 200

local function stopSpectating()
    if spectateCharConn then spectateCharConn:Disconnect() spectateCharConn = nil end
    if originalCameraSubject then Workspace.CurrentCamera.CameraSubject = originalCameraSubject end
    spectatingPlayer, originalCameraSubject = nil, nil
end

local function createSpyUI()
    local old = CoreGui:FindFirstChild(spyUiName)
    if old then old:Destroy() end

    local screenGui = new("ScreenGui", { Name = spyUiName, ResetOnSpawn = false, IgnoreGuiInset = true })
    local frame = new("Frame", {
        Name = "SpyFrame", Size = UDim2.new(0, 280, 0, 340),
        Position = UDim2.new(1, CONFIG.UiOffsetX, 0, CONFIG.SpyOffsetY),
        BackgroundColor3 = STYLE.Background, ClipsDescendants = true,
    }, screenGui)
    corner(frame)

    local topBar = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = STYLE.Panel }, frame)
    corner(topBar)
    new("TextLabel", {
        Text = "Spy Utility | Pidromania", Size = UDim2.new(1, -15, 1, 0), Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1, TextColor3 = STYLE.TextMain, Font = STYLE.FontBold, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, topBar)

    local toolBar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 35), Position = UDim2.new(0, 0, 0, 30), BackgroundColor3 = Color3.fromRGB(25, 25, 30),
    }, frame)
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4),
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, toolBar)
    new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, toolBar)

    local function toolbarButton(name, text)
        local btn = new("TextButton", {
            Name = name, Size = UDim2.new(0, 64, 0, 24), BackgroundColor3 = STYLE.Button,
            Font = Enum.Font.GothamSemibold, TextColor3 = STYLE.TextMain, Text = text, TextSize = 11,
        }, toolBar)
        corner(btn, UDim.new(0, 4))
        return btn
    end
    buttons.spectate = toolbarButton("SpectateButton", "👁 Spec")
    buttons.teleport = toolbarButton("TeleportButton", "⚡ TP")
    buttons.remote = toolbarButton("RemoteSpyButton", "📡 R.Spy")
    buttons.http = toolbarButton("HttpSpyButton", "🌐 HTTP")

    local pagesFrame = new("Frame", {
        Name = "PagesFrame", Size = UDim2.new(1, 0, 1, -65), Position = UDim2.new(0, 0, 0, 65), BackgroundTransparency = 1,
    }, frame)
    local function createPage(name)
        local sf = new("ScrollingFrame", {
            Name = name, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
            Visible = false, ScrollBarImageColor3 = STYLE.Button, ScrollBarThickness = 4,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
        }, pagesFrame)
        new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, sf)
        new("UIPadding", {
            PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5),
            PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5),
        }, sf)
        return sf
    end
    dropdownList = createPage("DropdownList")
    remoteSpyList = createPage("RemoteSpyList")
    httpSpyPage = createPage("HttpSpyPage")
    pages.spectate, pages.teleport, pages.remote, pages.http = dropdownList, dropdownList, remoteSpyList, httpSpyPage

    local function actionButton(parent, text, color, textColor)
        local b = new("TextButton", {
            Size = UDim2.new(1, 0, 0, 25), BackgroundColor3 = color, Font = STYLE.FontBold,
            TextColor3 = textColor or Color3.new(1, 1, 1), Text = text, TextSize = 12, LayoutOrder = -1,
        }, parent)
        corner(b, UDim.new(0, 4))
        return b
    end

    local httpClearBtn = actionButton(httpSpyPage, "🗑️ Clear HTTP Logs", STYLE.Danger, Color3.fromRGB(255, 220, 220))
    httpClearBtn.MouseButton1Click:Connect(function()
        for _, c in ipairs(httpSpyPage:GetChildren()) do
            if c.Name == "HttpLogEntry" then c:Destroy() end
        end
    end)

    local REMOTE_COLOR = Color3.fromRGB(70, 100, 140)
    local remoteCopyAllBtn = actionButton(remoteSpyList, "📋 Copy All Remotes", REMOTE_COLOR)
    remoteCopyAllBtn.MouseButton1Click:Connect(function()
        local all = {}
        for _, r in ipairs(game:GetDescendants()) do
            if r:IsA("RemoteEvent") or r:IsA("RemoteFunction") then
                table.insert(all, string.format("[%s] %s", r:IsA("RemoteEvent") and "RE" or "RF", r:GetFullName()))
            end
        end
        table.sort(all)

        local function flash(text, color)
            remoteCopyAllBtn.Text, remoteCopyAllBtn.BackgroundColor3 = text, color
            task.delay(1.5, function()
                remoteCopyAllBtn.Text, remoteCopyAllBtn.BackgroundColor3 = "📋 Copy All Remotes", REMOTE_COLOR
            end)
        end
        if #all == 0 then return flash("❌ НИЧЕГО НЕ НАЙДЕНО", STYLE.Danger) end
        if setclipboard then
            setclipboard(table.concat(all, "\n"))
            flash("✅ СКОПИРОВАНО!", STYLE.Success)
        end
    end)

    screenGui.Parent = CoreGui
end

local function updateDropdownList()
    for _, c in ipairs(dropdownList:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    local players = Players:GetPlayers()
    table.sort(players, function(a, b) return a.Name:lower() < b.Name:lower() end)

    for _, plr in ipairs(players) do
        if plr ~= LocalPlayer then
            local active = (dropdownMode == "spectate" and spectatingPlayer == plr)
                or (dropdownMode == "teleport" and teleportingToPlayer == plr)
            local btn = new("TextButton", {
                Size = UDim2.new(1, -5, 0, 25), BackgroundColor3 = active and STYLE.InspectColor or STYLE.Button,
                Font = Enum.Font.GothamSemibold,
                TextColor3 = active and Color3.fromRGB(200, 255, 200) or STYLE.TextMain,
                Text = string.format(" %s (@%s)", plr.DisplayName, plr.Name), TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            })
            corner(btn, UDim.new(0, 4))

            btn.MouseButton1Click:Connect(function()
                if dropdownMode == "spectate" then
                    if spectatingPlayer == plr then
                        stopSpectating()
                        return updateDropdownList()
                    end
                    local prevOriginal = originalCameraSubject or Workspace.CurrentCamera.CameraSubject
                    if spectateCharConn then spectateCharConn:Disconnect() spectateCharConn = nil end
                    spectatingPlayer, originalCameraSubject = plr, prevOriginal
                    local function setCam(char)
                        Workspace.CurrentCamera.CameraSubject = char:FindFirstChildOfClass("Humanoid") or char
                    end
                    if plr.Character then setCam(plr.Character) end
                    spectateCharConn = plr.CharacterAdded:Connect(setCam)
                    updateDropdownList()
                elseif dropdownMode == "teleport" then
                    local lHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if not lHRP then return end
                    if teleportingToPlayer == plr then
                        if originalPosition then lHRP.CFrame = originalPosition end
                        teleportingToPlayer, originalPosition = nil, nil
                        return updateDropdownList()
                    end
                    local tHRP = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                    if tHRP then
                        originalPosition = originalPosition or lHRP.CFrame
                        lHRP.CFrame = tHRP.CFrame
                        teleportingToPlayer = plr
                        updateDropdownList()
                    end
                end
            end)
            btn.Parent = dropdownList
        end
    end
end

local function updateRemoteSpyList()
    for _, c in ipairs(remoteSpyList:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    local remotes = {}
    for _, r in ipairs(game:GetDescendants()) do
        if r:IsA("RemoteEvent") or r:IsA("RemoteFunction") then table.insert(remotes, r) end
    end
    table.sort(remotes, function(a, b) return a:GetFullName() < b:GetFullName() end)

    for _, r in ipairs(remotes) do
        local rPath = r:GetFullName()
        local rType = r:IsA("RemoteEvent") and "RE" or "RF"
        local row = new("Frame", {
            Name = r.Name, Size = UDim2.new(1, -5, 0, 30), BackgroundColor3 = Color3.fromRGB(40, 40, 50), BorderSizePixel = 0,
        })
        corner(row, UDim.new(0, 4))
        new("TextLabel", {
            Size = UDim2.new(1, -105, 1, 0), Position = UDim2.new(0, 4, 0, 0), BackgroundTransparency = 1,
            Font = STYLE.Font, TextColor3 = STYLE.TextSub, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
            Text = string.format("[%s] %s", rType, rPath), TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)

        local fireBtn = new("TextButton", {
            Size = UDim2.new(0, 40, 0, 22), Position = UDim2.new(1, -44, 0.5, -11), BackgroundColor3 = STYLE.Danger,
            Font = STYLE.FontBold, TextColor3 = Color3.new(1, 1, 1), Text = "Fire", TextSize = 10,
        }, row)
        corner(fireBtn, UDim.new(0, 4))
        fireBtn.MouseButton1Click:Connect(function()
            pcall(function()
                if r:IsA("RemoteEvent") then r:FireServer() else r:InvokeServer() end
            end)
        end)

        local copyBtn = new("TextButton", {
            Size = UDim2.new(0, 55, 0, 22), Position = UDim2.new(1, -102, 0.5, -11),
            BackgroundColor3 = Color3.fromRGB(70, 100, 140), Font = STYLE.FontBold,
            TextColor3 = Color3.new(1, 1, 1), Text = "Copy", TextSize = 10,
        }, row)
        corner(copyBtn, UDim.new(0, 4))
        copyBtn.MouseButton1Click:Connect(function() if setclipboard then setclipboard(rPath) end end)

        row.Parent = remoteSpyList
    end
end

local function setActiveSpyPage(pageName)
    if pageName == "spectate" or pageName == "teleport" then
        dropdownMode = pageName
        updateDropdownList()
    elseif pageName == "remote" then
        updateRemoteSpyList()
    end
    activeSpyPage = pageName
    local target = pages[pageName]
    for _, page in pairs(pages) do page.Visible = (page == target) end
    for name, btn in pairs(buttons) do
        local selected = (name == pageName)
        btn.BackgroundColor3 = selected and Color3.fromRGB(80, 50, 100) or STYLE.Button
        btn.TextColor3 = selected and Color3.new(1, 1, 1) or STYLE.TextMain
    end
end

createMainUI()
createSettingsUI()
createSpyUI()

for name, btn in pairs(buttons) do
    btn.MouseButton1Click:Connect(function() setActiveSpyPage(name) end)
end

local function logHttpRequest(...)
    local logs = {}
    for _, c in ipairs(httpSpyPage:GetChildren()) do
        if c.Name == "HttpLogEntry" then table.insert(logs, c) end
    end
    if #logs >= MAX_HTTP_LOGS then logs[1]:Destroy() end

    new("TextLabel", {
        Name = "HttpLogEntry", Size = UDim2.new(1, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, Font = STYLE.Font, TextColor3 = Color3.fromRGB(200, 255, 200), TextSize = 11,
        TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Text = table.concat({ ... }, " "),
    }, httpSpyPage)
end

-- =====================================
-- HTTP ХУК
-- =====================================
local Hook = { Hooks = {}, Cache = setmetatable({}, { __mode = "k" }) }
local Http = {}
local UrlIntercepts = {
    ["http://127.0.0.1:6463/rpc?v=1"] = { Callback = function() return "" end },
}

function Http:ScanHTTPRequest(Args)
    local Request = {}
    for _, Arg in next, Args do
        if Typeof(Arg) == "string" then
            Request.Url = Arg
            break
        elseif Typeof(Arg) == "table" then
            local Url = Arg.Url or Arg.url
            if Url then
                Request.Url = Url
                Request.Body = Arg.Body or Arg.body
                Request.IsPost = Request.Body and true or false
                Request.IsTable = true
                Request.Headers = Arg.Headers
                break
            end
        end
    end
    return Request
end

function Hook:FindIntercept(Url)
    for UrlMatch, Data in next, UrlIntercepts do
        if string.find(Url, UrlMatch, 1, true) then return Data end
    end
end

local function HttpCallback(OldFunc, ...)
    local Request = Http:ScanHTTPRequest({ ... })
    if not Request or not Request.Url then return OldFunc(...) end

    logHttpRequest(string.format("[%s]: %s", Request.IsPost and "POST" or "GET", Request.Url))
    if Request.Body then logHttpRequest(string.format("  ↳ [Body] %s", tostring(Request.Body))) end

    local Response
    local Intercept = Hook:FindIntercept(Request.Url)
    if not Intercept or Intercept.PassResponce then
        local _, r = pcall(OldFunc, ...)
        Response = r
    end
    if not Intercept then return Response end

    local Spoofed = Intercept.Callback
    if Typeof(Spoofed) == "function" then
        Spoofed = Intercept.PassResponce and Spoofed(Response, Request) or Spoofed(Request)
    end
    if Request.IsTable then return Hook:Hook(Response or {}, { ["Body"] = Spoofed }) end
    return Spoofed
end
Hook.Alliases = { ["HTTP_HOOK"] = HttpCallback }

function Hook:IsObject(Obj) return Typeof(Obj) == "Instance" end
function Hook:AddRefernce(Inst, Hooks) if Inst then self.Hooks[Inst] = Hooks end end

function Hook:Hook(Object, HooksList)
    if self.Cache[Object] then return self.Cache[Object] end
    local Proxy = newproxy(true)
    local Meta = getmetatable(Proxy)
    Meta.__index = function(_, Key)
        local HookFunc = HooksList[Key]
        if HookFunc then return HookFunc end
        local Value = Object[Key]
        if type(Value) == "function" then
            return function(_, ...) return Value(Object, ...) end
        end
        return Value
    end
    Meta.__newindex = function(_, Key, New) Object[Key] = New end
    Meta.__tostring = function() return tostring(Object) end
    Meta.__metatable = getmetatable(Object)
    self.Cache[Object] = Proxy
    return Proxy
end

function Hook:ApplyHooks()
    for Object, Data in next, self.Hooks do
        local IsObject = self:IsObject(Object)
        local IsReadOnly = type(Object) == "table" and table.isfrozen(Object)
        if IsReadOnly then setreadonly(Object, false) end

        for Key, Value in next, Data.Hooks do
            local Success, OldValue = pcall(function() return Object[Key] end)
            if Success then
                if Typeof(OldValue) == "function" then
                    if IsObject then
                        local OldFunc = OldValue
                        OldValue = function(_, ...) return OldFunc(Object, ...) end
                    end
                    if iscclosure and iscclosure(OldValue) and newcclosure then OldValue = newcclosure(OldValue) end
                end
                if type(Value) == "string" and self.Alliases[Value] then
                    local CB, Old = self.Alliases[Value], OldValue
                    Value = function(...) return CB(Old, ...) end
                end
                Data.Hooks[Key] = Value
                if not IsObject then Object[Key] = Value end
            end
        end

        if IsObject then
            local Proxy = self:Hook(Object, Data.Hooks)
            if Data.Globals then
                for _, Global in next, Data.Globals do GlobalENV[Global] = Proxy end
            end
        elseif IsReadOnly then
            setreadonly(Object, true)
        end
    end
end

Hook:AddRefernce(game, {
    Globals = { "game", "Game" },
    Hooks = { HttpGet = "HTTP_HOOK", HttpGetAsync = "HTTP_HOOK", HttpPost = "HTTP_HOOK", HttpPostAsync = "HTTP_HOOK" },
})
Hook:AddRefernce(GlobalENV, { Hooks = { http_request = "HTTP_HOOK", request = "HTTP_HOOK" } })
if http then Hook:AddRefernce(http, { Hooks = { request = "HTTP_HOOK" } }) end
if syn then Hook:AddRefernce(syn, { Hooks = { request = "HTTP_HOOK" } }) end
pcall(function() Hook:ApplyHooks() end)
setActiveSpyPage("http")

-- =====================================
-- ПОСТРОЙКА ПЛАТФОРМЫ И ГОРЯЧИЕ КЛАВИШИ
-- =====================================
local function notifyToggle(title, state, onText, offText)
    showNotification(title, state and (onText or "ВКЛЮЧЕНО") or (offText or "ВЫКЛЮЧЕНО"))
end

local function spawnPlatformUnderPlayer()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local footDist = (hum and hum.HipHeight > 0) and (hum.HipHeight + hrp.Size.Y * 0.5) or 3
    local pos = hrp.Position - Vector3.new(0, footDist + 0.5, 0)
    new("Part", {
        Name = "PidromaniaPlatform",
        Size = Vector3.new(14, 1, 14),
        Position = pos,
        Color = Color3.fromRGB(0, 170, 255),
        Material = Enum.Material.SmoothPlastic,
        Anchored = true,
        CanCollide = true,
    }, Workspace)
    showNotification("ПЛАТФОРМА", "ПОСТРОЕНА")
end

local function scanGuiUnderCursor()
    local found, seen = {}, {}
    local function collect(list)
        for _, v in ipairs(list) do
            if not seen[v] then seen[v] = true table.insert(found, v) end
        end
    end
    collect(CoreGui:GetGuiObjectsAtPosition(mouse.X, mouse.Y))
    collect(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(mouse.X, mouse.Y))

    if #found == 0 then return showNotification("GUI АНАЛИЗАТОР", "НИЧЕГО НЕ НАЙДЕНО") end

    local out = { "📋 Результаты сканирования:\n" }
    for i, obj in ipairs(found) do
        local bg, transp = "N/A", "N/A"
        if obj:IsA("GuiObject") then
            pcall(function()
                bg = colorToString(obj.BackgroundColor3)
                transp = string.format("%.2f", obj.BackgroundTransparency)
            end)
        end
        local line = string.format("%d. [%s]\nПуть: %s\nЦвет: %s | Прозрачность: %s\n", i, obj.ClassName, getPath(obj), bg, transp)
        table.insert(out, line .. "------------------")
        print(line)
    end

    if setclipboard then
        setclipboard(table.concat(out, "\n"))
        showNotification("GUI АНАЛИЗАТОР", "СКОПИРОВАНО В БУФЕР")
    else
        showNotification("GUI АНАЛИЗАТОР", "ВЫВЕДЕНО В КОНСОЛЬ (F9)")
    end
end

local function handleToolHotkeys(_, inputState, inputObject)
    if inputState ~= Enum.UserInputState.Begin then return Enum.ContextActionResult.Pass end
    if UserInputService:GetFocusedTextBox() then return Enum.ContextActionResult.Pass end

    local key = inputObject.KeyCode
    local handled = true

    if key == Enum.KeyCode.Z and Settings.RouteLog then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local p = hrp.Position
            local coords = string.format("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
            table.insert(listOrder, coords)
            local lbl = #listOrder == 1 and "Start" or tostring(#listOrder - 1)
            table.insert(labelsOrder, lbl)
            addCoordinateToUI(coords, lbl)
            if setclipboard then setclipboard(coords) end
        end

    elseif key == Enum.KeyCode.X and Settings.Teleport then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local hit = mouse.Hit.Position
            if hit.Y ~= math.huge and hit == hit then hrp.CFrame = CFrame.new(hit.X, hit.Y + 2, hit.Z) end
        end

    elseif key == Enum.KeyCode.C and Settings.DeleteEnabled then
        ActiveModes.Deleting = not ActiveModes.Deleting
        notifyToggle("УДАЛЕНИЕ", ActiveModes.Deleting)

    elseif key == Enum.KeyCode.V and Settings.InspectEnabled then
        ActiveModes.Inspecting = not ActiveModes.Inspecting
        notifyToggle("ИНСПЕКТОР", ActiveModes.Inspecting)

    elseif key == Enum.KeyCode.H and Settings.PilotAllowed then
        ActiveModes.Piloting = not ActiveModes.Piloting
        toggleDroneSystem(ActiveModes.Piloting)
        notifyToggle("КВАДРОКОПТЕР", ActiveModes.Piloting, "АКТИВИРОВАН", "ОТКЛЮЧЕН")

    elseif key == Enum.KeyCode.U and Settings.ClickerAllowed then
        ActiveModes.ClickerActive = not ActiveModes.ClickerActive
        local ui = LocalPlayer.PlayerGui:FindFirstChild("AutoClickerUI")
        local statusLbl = ui and ui:FindFirstChild("StatusLabel", true)
        if statusLbl then
            statusLbl.TextColor3 = ActiveModes.ClickerActive and STYLE.Success or STYLE.Danger
            statusLbl.Text = ActiveModes.ClickerActive and "СТАТУС: АКТИВЕН (U)" or "СТАТУС: ОЖИДАНИЕ (U)"
        end
        notifyToggle("АВТОКЛИКЕР", ActiveModes.ClickerActive, "АКТИВЕН", "ПАУЗА")

    elseif key == Enum.KeyCode.P and Settings.AnalyzeGui then
        scanGuiUnderCursor()

    elseif key == Enum.KeyCode.B and Settings.PlatformAllowed then
        spawnPlatformUnderPlayer()

    else
        handled = false
    end

    return handled and Enum.ContextActionResult.Sink or Enum.ContextActionResult.Pass
end

ContextActionService:BindActionAtPriority(
    "PidromaniaGeneralHotkeys", handleToolHotkeys, false, Enum.ContextActionPriority.High.Value + 5,
    Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V,
    Enum.KeyCode.H, Enum.KeyCode.P, Enum.KeyCode.U, Enum.KeyCode.B
)

-- =====================================
-- CTRL: РАЗБЛОКИРОВКА МЫШИ + КРАСНЫЙ КРУЖОК
-- =====================================
do
    local old = CoreGui:FindFirstChild("PidromaniaCursor")
    if old then old:Destroy() end
end
local cursorGui = new("ScreenGui", {
    Name = "PidromaniaCursor", ResetOnSpawn = false, IgnoreGuiInset = true,
    DisplayOrder = 2147483647, Enabled = false,
}, CoreGui)
local dot = new("Frame", {
    Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(255, 40, 40), BorderSizePixel = 0,
}, cursorGui)
corner(dot, UDim.new(1, 0))
new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }, dot)

local function setUnlocked(state)
    if isMouseUnlocked == state then return end
    isMouseUnlocked = state
    cursorGui.Enabled = state
    UserInputService.MouseIconEnabled = not state
    if state then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        local m = UserInputService:GetMouseLocation()
        dot.Position = UDim2.fromOffset(m.X, m.Y)
    end
end

local function isCtrl(input)
    return input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.RightControl
end

track(UserInputService.InputBegan:Connect(function(input)
    if isCtrl(input) then setUnlocked(true) end
end))
track(UserInputService.InputEnded:Connect(function(input)
    if isCtrl(input) then setUnlocked(false) end
end))
track(UserInputService.WindowFocusReleased:Connect(function() setUnlocked(false) end))

track(RunService.RenderStepped:Connect(function()
    if not isMouseUnlocked then return end
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = false
    local m = UserInputService:GetMouseLocation()
    dot.Position = UDim2.fromOffset(m.X, m.Y)
end))

-- Скрытие основных панелей по G
track(UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode ~= Enum.KeyCode.G or UserInputService:GetFocusedTextBox() then return end
    isUiVisible = not isUiVisible
    local function slide(guiName, targetY)
        local gui = CoreGui:FindFirstChild(guiName)
        local frame = gui and gui:FindFirstChildOfClass("Frame")
        if frame then
            tween(frame, 0.4, { Position = UDim2.new(1, isUiVisible and CONFIG.UiOffsetX or 50, 0, targetY) })
        end
    end
    slide(uiName, CONFIG.MainOffsetY)
    slide(settingsUiName, CONFIG.SettingsOffsetY)
    slide(spyUiName, CONFIG.SpyOffsetY)
end))

-- =====================================
-- УДАЛЕНИЕ / ИНСПЕКТОР / ЗАХВАТ ПО КЛИКУ
-- =====================================
local canInteract = true
local function cooldown()
    canInteract = false
    task.delay(0.3, function() canInteract = true end)
end

track(mouse.Button1Down:Connect(function()
    if not canInteract or isMouseUnlocked then return end
    local target = mouse.Target
    if not target then return end

    -- Клик по своему персонажу во время полёта на дроне - захват / отпускание
    if ActiveModes.Piloting then
        local char = LocalPlayer.Character
        if char and target:IsDescendantOf(char) then
            toggleGrab()
            cooldown()
            return
        end
    end

    if ActiveModes.Deleting then
        if target:IsA("BasePart") and target.Anchored then
            pcall(function() target:Destroy() end)
            cooldown()
        end
    elseif ActiveModes.Inspecting then
        warn("--- [ 🔍 ИНСПЕКТОР ] ---")
        print("Имя: " .. target.Name)
        print("Класс: " .. target.ClassName)
        print("Полный путь: " .. target:GetFullName())
        if target:IsA("BasePart") then
            print(string.format("Позиция: %.2f, %.2f, %.2f", target.Position.X, target.Position.Y, target.Position.Z))
        end
        print("------------------------")
        cooldown()
    end
end))

-- =====================================
-- СОБЫТИЯ ПЕРСОНАЖА / ИГРОКОВ
-- =====================================
local function refreshSpyListIfNeeded()
    if activeSpyPage == "spectate" or activeSpyPage == "teleport" then updateDropdownList() end
end

local function onCharAdded(char)
    char:WaitForChild("Humanoid").Died:Connect(function()
        if spectatingPlayer then
            if spectateCharConn then spectateCharConn:Disconnect() spectateCharConn = nil end
            spectatingPlayer, originalCameraSubject = nil, nil
        end
        teleportingToPlayer, originalPosition = nil, nil
        refreshSpyListIfNeeded()
        releaseGrab()
        if ActiveModes.Piloting then
            ActiveModes.Piloting = false
            toggleDroneSystem(false)
        end
    end)
end
if LocalPlayer.Character then task.spawn(onCharAdded, LocalPlayer.Character) end
track(LocalPlayer.CharacterAdded:Connect(onCharAdded))
track(Players.PlayerAdded:Connect(refreshSpyListIfNeeded))
track(Players.PlayerRemoving:Connect(function(p)
    if spectatingPlayer == p then stopSpectating() end
    if teleportingToPlayer == p then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if originalPosition and hrp then hrp.CFrame = originalPosition end
        teleportingToPlayer, originalPosition = nil, nil
    end
    refreshSpyListIfNeeded()
end))

-- =====================================
-- ФИЗИКА ДРОНА + ПРИНУДИТЕЛЬНАЯ КАМЕРА
-- Приоритет выше стандартной камеры Roblox, поэтому игра не может её перехватить.
-- =====================================
RunService:BindToRenderStep("PidromaniaDrone", Enum.RenderPriority.Camera.Value + 1, function(dt)
    if not ActiveModes.Piloting or not Hitbox or not PrimaryPart then return end

    -- Принудительная привязка камеры каждый кадр
    Camera = Workspace.CurrentCamera
    if camMode == "Plane" then
        if Camera.CameraType ~= Enum.CameraType.Scriptable then Camera.CameraType = Enum.CameraType.Scriptable end
    else
        if Camera.CameraType ~= Enum.CameraType.Custom then Camera.CameraType = Enum.CameraType.Custom end
        if Camera.CameraSubject ~= PrimaryPart then Camera.CameraSubject = PrimaryPart end
    end

    local moveInput = Vector3.zero
    local droneRotation = CFrame.identity

    if isPowered then
        linVel.Enabled = true
        alignOri.Enabled = true

        if camMode == "Plane" then
            local offsetX, offsetY = 0, 0
            -- При зажатом Ctrl (работа с UI) самолёт мышью не рулится
            if not isMouseUnlocked then
                local screen = Camera.ViewportSize
                local cx, cy = screen.X / 2, screen.Y / 2
                offsetX, offsetY = (mouse.X - cx) / cx, (mouse.Y - cy) / cy
                local dz = CONFIG.Deadzone
                offsetX = math.abs(offsetX) < dz and 0 or offsetX - math.sign(offsetX) * dz
                offsetY = math.abs(offsetY) < dz and 0 or offsetY - math.sign(offsetY) * dz
            end

            fpvRotation = fpvRotation * CFrame.Angles(-offsetY * CONFIG.TurnSpeed * dt, -offsetX * CONFIG.TurnSpeed * dt, 0)

            local look, right, up = fpvRotation.LookVector, fpvRotation.RightVector, fpvRotation.UpVector
            if Keys.W then moveInput += look end
            if Keys.S then moveInput -= look end
            if Keys.D then moveInput += right end
            if Keys.A then moveInput -= right end
            if Keys.E then moveInput += up end
            if Keys.Q then moveInput -= up end

            planeRoll += ((-offsetX * math.rad(60)) - planeRoll) * 0.1
            droneRotation = fpvRotation * CFrame.Angles(0, 0, planeRoll)
        else
            local camLook, camRight = Camera.CFrame.LookVector, Camera.CFrame.RightVector
            local flatLook = Vector3.new(camLook.X, 0, camLook.Z)
            local lookDir = flatLook.Magnitude > 0.001 and flatLook.Unit or Vector3.new(0, 0, -1)
            local flatRight = Vector3.new(camRight.X, 0, camRight.Z)
            local rightDir = flatRight.Magnitude > 0.001 and flatRight.Unit or Vector3.new(1, 0, 0)

            if Keys.W then moveInput += lookDir end
            if Keys.S then moveInput -= lookDir end
            if Keys.D then moveInput += rightDir end
            if Keys.A then moveInput -= rightDir end
            if Keys.E then moveInput += Vector3.yAxis end
            if Keys.Q then moveInput -= Vector3.yAxis end

            if Keys.W or Keys.S or Keys.A or Keys.D then
                local targetYaw = math.atan2(-lookDir.X, -lookDir.Z)
                local diff = (targetYaw - orbitYaw + math.pi) % (math.pi * 2) - math.pi
                orbitYaw += diff * 0.15
            end

            droneRotation = CFrame.Angles(0, orbitYaw, 0)

            local localVel = droneRotation:VectorToObjectSpace(currentVelocity)
            local tiltMult = 35
            tiltX += (math.clamp((localVel.Z / CONFIG.DroneSpeed) * tiltMult, -tiltMult, tiltMult) - tiltX) * 0.1
            tiltZ += (math.clamp((localVel.X / CONFIG.DroneSpeed) * -tiltMult, -tiltMult, tiltMult) - tiltZ) * 0.1
            droneRotation = droneRotation * CFrame.Angles(math.rad(tiltX), 0, math.rad(tiltZ))
        end

        moveInput = moveInput.Magnitude > 0.001 and moveInput.Unit or Vector3.zero

        currentVelocity = currentVelocity:Lerp(moveInput * CONFIG.DroneSpeed, CONFIG.Acceleration * dt)
        linVel.VectorVelocity = currentVelocity
        alignOri.CFrame = droneRotation

        currentPropSpeed = math.min(2000, currentPropSpeed + 4000 * dt)
    else
        linVel.Enabled = false
        alignOri.Enabled = false

        currentVelocity = Hitbox.AssemblyLinearVelocity
        local tumble = Hitbox.CFrame - Hitbox.Position
        orbitYaw = math.atan2(-tumble.LookVector.X, -tumble.LookVector.Z)
        fpvRotation = tumble
        tiltX, tiltZ, planeRoll = 0, 0, 0

        currentPropSpeed = math.max(0, currentPropSpeed - 1500 * dt)
    end

    local finalCFrame = Hitbox.CFrame
    PrimaryPart.CFrame = finalCFrame
    EyePart.CFrame = finalCFrame * CFrame.new(0, 0, -0.3)

    propSpin = (propSpin + currentPropSpeed * dt) % 360
    for _, p in ipairs(Props) do
        local angle = (p.Index == 1 or p.Index == 4) and 45 or -45
        p.Arm.CFrame = finalCFrame * CFrame.new(p.Offset.X / 2, 0, p.Offset.Z / 2) * CFrame.Angles(0, math.rad(angle), 0)
        local dir = (p.Index % 2 == 0) and 1 or -1
        p.Prop.CFrame = finalCFrame * CFrame.new(p.Offset) * CFrame.Angles(0, math.rad(propSpin * dir), 0)
    end

    if camMode == "Plane" then
        Camera.CFrame = Camera.CFrame:Lerp(finalCFrame * CFrame.new(0, 3, 12), math.min(1, 10 * dt))
    end

    if UI_Elements.Speed then
        UI_Elements.Speed.Text = "СКОРОСТЬ: " .. math.floor(currentVelocity.Magnitude) .. " km/h"
    end
end)

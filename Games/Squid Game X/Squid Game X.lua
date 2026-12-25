local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- ==============================================================================
-- === ЛОКАЛИЗАЦИЯ ===
-- ==============================================================================
local currentLang = "ru"

local translations = {
    ru = {
        hubTitle = "Pidromania Hub: Squid Game X",
        byAuthor = "by @Pidromania",
        teleports = "Телепорты",
        settings = "Настройки",
        utilities = "Полезности",
        saveFriend = "Спасти друга",
        languageLabel = "Язык интерфейса:",
        lang_ru = "Русский",
        lang_uk = "Українська",
        lang_kk = "Қазақ",
        lang_en = "English (US)",
        exitDoorLabel = "Показать выход (ExitDoor)",
        cloneBridgeLabel = "Создать клонов на мосту",
        deleteHoneycombLabel = "Авто-Соты (Удалить Main)",
        teleportPlayersLabel = "Заморозить игроков у себя",
        takeBabyLabel = "Взять ребенка (Спам)",
        tugOfWarLabel = "Канатка (Спам)",
        afkLabel = "АФК (Телепорт в бездну)",
        selectFriendLabel = "1) Выбрать друга:",
        freezeSelfLabel = "2) Заморозить себя",
        danceHint = "3) Попросите друга потанцевать танец с другом",
        tpFriendLabel = "4) Телепортировать друга (Магнит)",
        tp_frontman = "🎮 Комната фронтмэна",
        tp_jumpRope = "Скакалка",
        tp_safeHideSeek = "🛡️ Безопасная зона (Прятки)",
        tp_safeDinner = "🍽️ Безопасная зона (Ужин)",
        tp_boats = "Лодки",
        tp_boatsFinish = "Лодки финиш"
    },
    uk = {
        hubTitle = "Pidromania Hub: Squid Game X",
        byAuthor = "by @Pidromania",
        teleports = "Телепорти",
        settings = "Налаштування",
        utilities = "Корисності",
        saveFriend = "Врятувати друга",
        languageLabel = "Мова інтерфейсу:",
        lang_ru = "Російська",
        lang_uk = "Українська",
        lang_kk = "Қазақ",
        lang_en = "English (US)",
        exitDoorLabel = "Показати вихід (ExitDoor)",
        cloneBridgeLabel = "Створити клонів на мосту",
        deleteHoneycombLabel = "Авто-Стільники (Видалити Main)",
        teleportPlayersLabel = "Заморозити гравців біля себе",
        takeBabyLabel = "Взяти дитину (Спам)",
        tugOfWarLabel = "Перетягування каната (Спам)",
        afkLabel = "АФК (Телепорт у прірву)",
        selectFriendLabel = "1) Обрати друга:",
        freezeSelfLabel = "2) Заморозити себе",
        danceHint = "3) Попросіть друга потанцювати танець з другом",
        tpFriendLabel = "4) Телепортувати друга (Магніт)",
        tp_frontman = "🎮 Кімната фронтмена",
        tp_jumpRope = "Скакалка",
        tp_safeHideSeek = "🛡️ Безпечна зона (Схованки)",
        tp_safeDinner = "🍽️ Безпечна зона (Вечеря)",
        tp_boats = "Човни",
        tp_boatsFinish = "Човни фініш"
    },
    kk = {
        hubTitle = "Pidromania Hub: Squid Game X",
        byAuthor = "by @Pidromania",
        teleports = "Телепорттар",
        settings = "Параметрлер",
        utilities = "Құралдар",
        saveFriend = "Досты құтқару",
        languageLabel = "Интерфейс тілі:",
        lang_ru = "Орыс",
        lang_uk = "Украин",
        lang_kk = "Қазақ",
        lang_en = "Ағылшын (АҚШ)",
        exitDoorLabel = "Шығуды көрсету (ExitDoor)",
        cloneBridgeLabel = "Көпірде клондар жасау",
        deleteHoneycombLabel = "Авто-Кәрез (Main өшіру)",
        teleportPlayersLabel = "Ойыншыларды қатыру",
        takeBabyLabel = "Баланы алу (Спам)",
        tugOfWarLabel = "Арқан тарту (Спам)",
        afkLabel = "АФК (Телепорт түбіне)",
        selectFriendLabel = "1) Досты таңдау:",
        freezeSelfLabel = "2) Өзіңді қатыру",
        danceHint = "3) Досты би билеуге шақырыңыз",
        tpFriendLabel = "4) Досты телепортау (Магнит)",
        tp_frontman = "🎮 Фронтмен бөлмесі",
        tp_jumpRope = "Секіртпе",
        tp_safeHideSeek = "🛡️ Қауіпсіз аймақ (Тығылмақ)",
        tp_safeDinner = "🍽️ Қауіпсіз аймақ (Кешкі ас)",
        tp_boats = "Қайықтар",
        tp_boatsFinish = "Қайықтар мәресі"
    },
    en = {
        hubTitle = "Pidromania Hub: Squid Game X",
        byAuthor = "by @Pidromania",
        teleports = "Teleports",
        settings = "Settings",
        utilities = "Utilities",
        saveFriend = "Save Friend",
        languageLabel = "Interface language:",
        lang_ru = "Russian",
        lang_uk = "Ukrainian",
        lang_kk = "Қазақ",
        lang_en = "English (US)",
        exitDoorLabel = "Show Exit (ExitDoor)",
        cloneBridgeLabel = "Spawn Clones on Bridge",
        deleteHoneycombLabel = "Auto-Honeycomb (Delete Main)",
        teleportPlayersLabel = "Freeze Players Near Me",
        takeBabyLabel = "Take Baby (Spam)",
        tugOfWarLabel = "Tug of War (Spam)",
        afkLabel = "AFK (Teleport to Void)",
        selectFriendLabel = "1) Select Friend:",
        freezeSelfLabel = "2) Freeze Self",
        danceHint = "3) Ask friend to dance friend dance",
        tpFriendLabel = "4) Teleport Friend (Magnet)",
        tp_frontman = "🎮 Frontman Room",
        tp_jumpRope = "Jump Rope",
        tp_safeHideSeek = "🛡️ Safe Zone (Hide & Seek)",
        tp_safeDinner = "🍽️ Safe Zone (Dinner)",
        tp_boats = "Boats",
        tp_boatsFinish = "Boats Finish"
    }
}

local function T(key)
    return translations[currentLang] and translations[currentLang][key] or ("???" .. key .. "???")
end

-- ==============================================================================
-- === КООРДИНАТЫ (БЕЗ СТЕКЛА) ===
-- ==============================================================================
local CUSTOM_TELEPORTS = {
    {"tp_frontman", 7944.32, 120.69, 3618.20},
    {"tp_jumpRope", -56.06, 119.97, 3.07},
    {"tp_safeHideSeek", -622.17, 183.55, 399.09},
    {"tp_safeDinner", 8162.46, 48.53, 23396.95},
    {"tp_boats", -2799.48, -785.78, 15508.45},
    {"tp_boatsFinish", -4158.55, -788.55, 15585.78}
}

local function teleport(x, y, z)
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
    end
end

-- ==============================================================================
-- === ПЕРЕМЕННЫЕ СОСТОЯНИЯ (ДЛЯ СОХРАНЕНИЯ) ===
-- ==============================================================================
local exitDoorESPEnabled = false
local freezePlayersEnabled = false
local takeBabyEnabled = false
local tugOfWarEnabled = false

-- ==============================================================================
-- === 💾 СОХРАНЕНИЕ / ЗАГРУЗКА НАСТРОЕК ===
-- ==============================================================================
local FOLDER_NAME = "@Pidromania"
local FILE_NAME = FOLDER_NAME .. "/SquidGameX_Config.json"

local function SaveConfig()
    if writefile then
        pcall(function()
            if isfolder and makefolder and not isfolder(FOLDER_NAME) then 
                makefolder(FOLDER_NAME) 
            end
            local data = { 
                language = currentLang,
                exitDoor = exitDoorESPEnabled,
                freezePlayers = freezePlayersEnabled,
                takeBaby = takeBabyEnabled,
                tugOfWar = tugOfWarEnabled
            }
            local success, encoded = pcall(function() return HttpService:JSONEncode(data) end)
            if success then 
                writefile(FILE_NAME, encoded) 
            end
        end)
    end
end

local function LoadConfig()
    if readfile and isfile and isfile(FILE_NAME) then
        local success, content = pcall(function() return readfile(FILE_NAME) end)
        if success then
            local decodeSuccess, data = pcall(function() return HttpService:JSONDecode(content) end)
            if decodeSuccess and type(data) == "table" then
                if data.language and translations[data.language] then currentLang = data.language end
                if type(data.exitDoor) == "boolean" then exitDoorESPEnabled = data.exitDoor end
                if type(data.freezePlayers) == "boolean" then freezePlayersEnabled = data.freezePlayers end
                if type(data.takeBaby) == "boolean" then takeBabyEnabled = data.takeBaby end
                if type(data.tugOfWar) == "boolean" then tugOfWarEnabled = data.tugOfWar end
            end
        end
    end
end

-- ==============================================================================
-- === ЛОГИКА ФУНКЦИЙ ===
-- ==============================================================================
local SPECIAL_PLAYERS = {
    ["luken_god"] = { text = "Даже тут у него 12000 LvL", color = Color3.fromRGB(0, 255, 0), nickColor = Color3.fromRGB(0, 255, 0) },
    ["curlycheburashka"] = { text = "Викуля Красотуля", color = Color3.fromRGB(255, 105, 180), nickColor = Color3.fromRGB(255, 105, 180) },
    ["82lena28"] = { text = "Pidromania Dev", color = Color3.fromRGB(30, 144, 255), nickColor = Color3.fromRGB(30, 144, 255) },
    ["arrowennos"] = { text = "AlHiMiK", color = Color3.fromRGB(0, 100, 0), nickColor = Color3.fromRGB(0, 100, 0) }
}

local FRIENDS_LIST = {
    ["luken_god"]=true, ["curlycheburashka"]=true, ["82lena28"]=true, ["arrowennos"]=true, ["danil7082d"]=true, ["minikokosich"]=true
}

local function isFriend(playerName) 
    return FRIENDS_LIST[string.lower(playerName)] == true 
end

-- === ЗАМОРОЗКА ИГРОКОВ ===
local freezePlayersConnection = nil
local frozenPlayers = {}

local function toggleFreezePlayers(enabled)
    freezePlayersEnabled = enabled
    SaveConfig()
    
    if enabled then
        frozenPlayers = {}
        local localChar = player.Character
        if not localChar or not localChar:FindFirstChild("HumanoidRootPart") then return end
        local localPos = localChar.HumanoidRootPart.Position

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player and not isFriend(plr.Name) and plr.Character then
                local root = plr.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local freezePos = localPos + Vector3.new(0, 0, 3)
                    root.CFrame = CFrame.new(freezePos)
                    frozenPlayers[plr.Name] = freezePos
                end
            end
        end

        freezePlayersConnection = RunService.RenderStepped:Connect(function()
            for pName, freezePos in pairs(frozenPlayers) do
                local plr = Players:FindFirstChild(pName)
                if plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    plr.Character.HumanoidRootPart.CFrame = CFrame.new(freezePos)
                end
            end
        end)
    else
        if freezePlayersConnection then 
            freezePlayersConnection:Disconnect() 
            freezePlayersConnection = nil 
        end
        frozenPlayers = {}
    end
end

-- === РЕБЕНОК И КАНАТКА ===
local takeBabyThread = nil
local function toggleTakeBaby(enabled)
    takeBabyEnabled = enabled
    SaveConfig()
    if enabled then
        takeBabyThread = task.spawn(function()
            while takeBabyEnabled do
                pcall(function() ReplicatedStorage.Remotes.BabyAction:FireServer() end)
                task.wait(0.1)
            end
        end)
    else
        if takeBabyThread then 
            task.cancel(takeBabyThread) 
            takeBabyThread = nil 
        end
    end
end

local tugOfWarThread = nil
local function toggleTugOfWar(enabled)
    tugOfWarEnabled = enabled
    SaveConfig()
    if enabled then
        tugOfWarThread = task.spawn(function()
            while tugOfWarEnabled do
                pcall(function() Workspace.Map.TugOfWar.Remotes.Tester228505:FireServer() end)
                task.wait(1/30)
            end
        end)
    else
        if tugOfWarThread then 
            task.cancel(tugOfWarThread) 
            tugOfWarThread = nil 
        end
    end
end

-- === ESP ДВЕРЕЙ ===
local exitDoorConnection = nil
local exitDoorDrawings = {}

local function toggleExitDoorESP(enabled)
    exitDoorESPEnabled = enabled
    SaveConfig()
    
    if exitDoorConnection then 
        exitDoorConnection:Disconnect() 
        exitDoorConnection = nil 
    end
    
    for _, espData in pairs(exitDoorDrawings) do
        if espData.box and espData.box.Remove then espData.box:Remove() end
        if espData.label and espData.label.Remove then espData.label:Remove() end
    end
    exitDoorDrawings = {}

    if enabled then
        local hideSeekFolder = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("HideNSeek") and Workspace.Map.HideNSeek:FindFirstChild("Elements") or Workspace
        local exitDoors = {}
        for _, obj in ipairs(hideSeekFolder:GetDescendants()) do
            if obj.Name == "ExitDoor" then
                local part = obj:FindFirstChildWhichIsA("BasePart")
                if part then table.insert(exitDoors, {part = part}) end
            end
        end

        for i, data in ipairs(exitDoors) do
            local box = Drawing.new("Square") 
            box.Color = Color3.fromRGB(0, 255, 0) 
            box.Thickness = 4 
            box.Filled = false 
            box.Visible = false
            
            local label = Drawing.new("Text") 
            label.Text = "EXIT #" .. i 
            label.Size = 24 
            label.Color = Color3.fromRGB(50, 255, 50) 
            label.Outline = true 
            label.Center = true 
            label.Visible = false
            
            table.insert(exitDoorDrawings, { part = data.part, box = box, label = label })
        end

        exitDoorConnection = RunService.RenderStepped:Connect(function()
            local Camera = workspace.CurrentCamera
            if not Camera then return end
            
            for _, esp in ipairs(exitDoorDrawings) do
                if not esp.part or not esp.part.Parent then
                    esp.box.Visible = false 
                    esp.label.Visible = false 
                    continue
                end
                
                local pos = esp.part.Position
                local screenPos, onScreen = Camera:WorldToViewportPoint(pos)
                
                if onScreen then
                    local size = math.clamp(7000 / (Camera.CFrame.Position - pos).Magnitude, 60, 500)
                    esp.box.Position = Vector2.new(screenPos.X - size/2, screenPos.Y - size/2)
                    esp.box.Size = Vector2.new(size, size) 
                    esp.box.Visible = true
                    
                    esp.label.Position = Vector2.new(screenPos.X, screenPos.Y - size/2 - 30) 
                    esp.label.Visible = true
                else
                    esp.box.Visible = false 
                    esp.label.Visible = false
                end
            end
        end)
    end
end

-- Загрузка настроек и активация фоновых процессов до отрисовки меню
LoadConfig()
if exitDoorESPEnabled then toggleExitDoorESP(true) end
if freezePlayersEnabled then toggleFreezePlayers(true) end
if takeBabyEnabled then toggleTakeBaby(true) end
if tugOfWarEnabled then toggleTugOfWar(true) end

-- ==============================================================================
-- === ИСПРАВЛЕННЫЙ ESP ИГРОКОВ ===
-- ==============================================================================
local EspObjects = {}

local function removeEsp(playerName)
    if EspObjects[playerName] then
        for _, drawing in pairs(EspObjects[playerName]) do
            if drawing.Remove then 
                drawing.Visible = false 
                drawing:Remove() 
            end
        end
        EspObjects[playerName] = nil
    end
end

Players.PlayerRemoving:Connect(function(plr)
    removeEsp(plr.Name)
end)

spawn(function()
    local function toScreen(pos, Camera)
        if not Camera then return Vector2.new(0,0), false end
        local vp, on = Camera:WorldToViewportPoint(pos)
        return Vector2.new(vp.X, vp.Y), on
    end

    while true do
        local Camera = workspace.CurrentCamera
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == player then continue end
            
            local pName = plr.Name
            local char = plr.Character
            local hum = char and char:FindFirstChild("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local head = char and char:FindFirstChild("Head")

            -- Если игрок мертв или модель не прогрузилась — прячем ESP
            if not char or not hum or not root or not head or hum.Health <= 0 then
                if EspObjects[pName] then
                    for _, d in pairs(EspObjects[pName]) do d.Visible = false end
                end
                continue
            end

            local specialData = SPECIAL_PLAYERS[string.lower(pName)]
            
            -- Подсветка (Highlight)
            if specialData and not char:FindFirstChild("EspHighlight") then
                local hl = Instance.new("Highlight") 
                hl.Name = "EspHighlight" 
                hl.FillColor = specialData.color 
                hl.OutlineColor = specialData.color 
                hl.FillTransparency = 0.7 
                hl.Parent = char
            end

            -- Создаем рамки, если их еще нет
            if not EspObjects[pName] then
                EspObjects[pName] = {
                    box = Drawing.new("Square"), 
                    name = Drawing.new("Text"), 
                    cLabel = Drawing.new("Text"),
                    bg = Drawing.new("Square"), 
                    hp = Drawing.new("Square")
                }
                EspObjects[pName].box.Thickness = 3 
                EspObjects[pName].box.Filled = false
                EspObjects[pName].name.Size = 24 
                EspObjects[pName].name.Outline = true 
                EspObjects[pName].name.Center = true
                EspObjects[pName].cLabel.Size = 27 
                EspObjects[pName].cLabel.Outline = true 
                EspObjects[pName].cLabel.Center = true
                EspObjects[pName].bg.Filled = true 
                EspObjects[pName].bg.Thickness = 0
                EspObjects[pName].hp.Filled = true 
                EspObjects[pName].hp.Thickness = 0
            end

            local e = EspObjects[pName]
            local hPos, hVis = toScreen(head.Position, Camera)
            local rPos, rVis = toScreen(root.Position, Camera)

            if hVis and rVis then
                local height = math.abs(hPos.Y - rPos.Y) * 2.8
                local width = height * 0.65
                e.box.Size = Vector2.new(width, height) 
                e.box.Position = Vector2.new(hPos.X - width/2, hPos.Y - height*0.15)
                e.name.Text = pName 
                e.name.Position = Vector2.new(hPos.X, hPos.Y - 30)

                if specialData then
                    e.box.Visible = false 
                    e.name.Visible = false 
                    e.bg.Visible = false 
                    e.hp.Visible = false
                    e.cLabel.Text = specialData.text 
                    e.cLabel.Color = specialData.color 
                    e.cLabel.Position = Vector2.new(hPos.X, hPos.Y - 55) 
                    e.cLabel.Visible = true
                else
                    e.box.Color = Color3.fromRGB(255,0,0) 
                    e.name.Color = Color3.fromRGB(255,255,255)
                    e.box.Visible = true 
                    e.name.Visible = true 
                    e.cLabel.Visible = false
                    
                    e.bg.Size = Vector2.new(width*0.9, 6) 
                    e.bg.Position = Vector2.new(hPos.X - width*0.45, hPos.Y - 8) 
                    e.bg.Color = Color3.fromRGB(40,40,40) 
                    e.bg.Visible = true
                    
                    e.hp.Size = Vector2.new((width*0.9)*(hum.Health/hum.MaxHealth), 6) 
                    e.hp.Position = e.bg.Position 
                    e.hp.Color = Color3.fromRGB(0,255,0) 
                    e.hp.Visible = true
                end
            else
                e.box.Visible = false 
                e.name.Visible = false 
                e.cLabel.Visible = false 
                e.bg.Visible = false 
                e.hp.Visible = false
            end
        end
        RunService.RenderStepped:Wait()
    end
end)

-- ==============================================================================
-- === ПРОЧИЕ УТИЛИТЫ ===
-- ==============================================================================
local function deleteHoneycombMain()
    local map = Workspace:FindFirstChild("Map") if not map then return end
    local honeycomb = map:FindFirstChild("Honeycomb") if not honeycomb then return end
    local shapes = honeycomb:FindFirstChild("Shapes") if not shapes then return end
    local playerShape = shapes:FindFirstChild(player.Name) if not playerShape then return end
    for _, obj in ipairs(playerShape:GetChildren()) do 
        if obj.Name == "Main" then obj:Destroy() end 
    end
end

local function toggleAfkMode(enabled)
    if enabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(8037.54, -20000, 3718.87))
    end
end

local selectedFriendName = nil
local selfFreezeEnabled = false
local selfFreezeConnection = nil
local friendMagnetEnabled = false
local friendMagnetConnection = nil

local function toggleSelfFreeze(enabled)
    selfFreezeEnabled = enabled
    if enabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local freezePos = player.Character.HumanoidRootPart.CFrame
        selfFreezeConnection = RunService.RenderStepped:Connect(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = freezePos
            else 
                toggleSelfFreeze(false) 
            end
        end)
    else
        if selfFreezeConnection then 
            selfFreezeConnection:Disconnect() 
            selfFreezeConnection = nil 
        end
    end
end

local function toggleFriendMagnet(enabled)
    friendMagnetEnabled = enabled
    if enabled and selectedFriendName then
        friendMagnetConnection = RunService.RenderStepped:Connect(function()
            local targetPlr = Players:FindFirstChild(selectedFriendName)
            if not targetPlr then toggleFriendMagnet(false) return end
            if player.Character and targetPlr.Character then
                local myRoot = player.Character:FindFirstChild("HumanoidRootPart")
                local targetRoot = targetPlr.Character:FindFirstChild("HumanoidRootPart")
                if myRoot and targetRoot then
                    targetRoot.CFrame = CFrame.new(myRoot.Position + Vector3.new(0, 0, 3))
                end
            end
        end)
    else
        if friendMagnetConnection then 
            friendMagnetConnection:Disconnect() 
            friendMagnetConnection = nil 
        end
    end
end

local function spawnAllBridgeClones()
    local bridgePositions = {
        Vector3.new(1276, 100.6, -1071), Vector3.new(1286, 100.6, -1071), Vector3.new(1276, 100.6, -1061), Vector3.new(1286, 100.6, -1061),
        Vector3.new(1276, 100.6, -1051), Vector3.new(1286, 100.6, -1051), Vector3.new(1276, 100.6, -1041), Vector3.new(1286, 100.6, -1041),
        Vector3.new(1276, 100.6, -1031), Vector3.new(1286, 100.6, -1031), Vector3.new(1276, 100.6, -1021), Vector3.new(1286, 100.6, -1021),
        Vector3.new(1276, 100.6, -1011), Vector3.new(1286, 100.6, -1011), Vector3.new(1276, 100.6, -1001), Vector3.new(1286, 100.6, -1001),
        Vector3.new(1276, 100.6, -991),  Vector3.new(1286, 100.6, -991),  Vector3.new(1276, 100.6, -981),  Vector3.new(1286, 100.6, -981)
    }
    for index, pos in ipairs(bridgePositions) do
        pcall(function()
            local model = Players:CreateHumanoidModelFromUserId(1923012479)
            if model then
                model.Parent = Workspace
                local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso")
                if root then
                    model.PrimaryPart = root
                    root.CFrame = CFrame.new(pos.X, pos.Y + 2, pos.Z)
                    
                    local hl = Instance.new("Highlight") 
                    hl.FillColor = Color3.fromRGB(255,0,0) 
                    hl.FillTransparency = 0.5 
                    hl.Parent = model
                    
                    for _, p in ipairs(model:GetDescendants()) do 
                        if p:IsA("BasePart") then p.CanCollide = false end 
                    end
                    task.delay(120, function() model:Destroy() end)
                else 
                    model:Destroy() 
                end
            end
        end)
        task.wait(0.05)
    end
end

-- ==============================================================================
-- === КОМПОНЕНТЫ ИНТЕРФЕЙСА ===
-- ==============================================================================
local function createToggleSwitch(parent, label, initialEnabled, onToggle)
    local switchFrame = Instance.new("Frame")
    switchFrame.Size = UDim2.new(1, -10 * 1.5, 0, 30 * 1.5) 
    switchFrame.Position = UDim2.new(0, 5 * 1.5, 0, 0)
    switchFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 80) 
    switchFrame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6 * 1.5)
    corner.Parent = switchFrame

    local lbl = Instance.new("TextLabel")
    lbl.Text = label 
    lbl.Size = UDim2.new(0, 180 * 1.5, 1, 0) 
    lbl.Position = UDim2.new(0, 5 * 1.5, 0, 0)
    lbl.BackgroundTransparency = 1 
    lbl.TextColor3 = Color3.fromRGB(240, 240, 255) 
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 14 * 1.5 
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = switchFrame

    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 40 * 1.5, 0, 20 * 1.5) 
    toggleBg.Position = UDim2.new(1, -45 * 1.5, 0.5, -10 * 1.5)
    toggleBg.Parent = switchFrame
    
    local cornerBg = Instance.new("UICorner")
    cornerBg.CornerRadius = UDim.new(0, 10 * 1.5)
    cornerBg.Parent = toggleBg

    local toggleKnob = Instance.new("Frame")
    toggleKnob.Size = UDim2.new(0, 16 * 1.5, 0, 16 * 1.5) 
    toggleKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    toggleKnob.Parent = toggleBg
    
    local cornerKnob = Instance.new("UICorner")
    cornerKnob.CornerRadius = UDim.new(0, 8 * 1.5)
    cornerKnob.Parent = toggleKnob

    local isEnabled = initialEnabled
    
    local function updateToggle()
        if isEnabled then
            toggleBg.BackgroundColor3 = Color3.fromRGB(50, 100, 255) 
            toggleKnob.Position = UDim2.new(1, -18 * 1.5, 0.5, -8 * 1.5)
        else
            toggleBg.BackgroundColor3 = Color3.fromRGB(80, 80, 90) 
            toggleKnob.Position = UDim2.new(0, 2 * 1.5, 0.5, -8 * 1.5)
        end
    end
    updateToggle()

    switchFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled = not isEnabled
            onToggle(isEnabled)
            updateToggle()
        end
    end)
    return switchFrame
end

local function getPlayerListForDropdown()
    local list = {}
    for _, plr in ipairs(Players:GetPlayers()) do 
        if plr ~= player then table.insert(list, plr.Name) end 
    end
    table.sort(list) 
    return list
end

local function createFriendDropdown(parent, label, yPosition, onSelect)
    local frame = Instance.new("Frame") 
    frame.Size = UDim2.new(1, -10, 0, 180) 
    frame.Position = UDim2.new(0, 5, 0, yPosition) 
    frame.BackgroundColor3 = Color3.fromRGB(60, 60, 80) 
    frame.Parent = parent
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 6)
    fCorner.Parent = frame
    
    local lbl = Instance.new("TextLabel") 
    lbl.Text = label 
    lbl.Size = UDim2.new(1, -10, 0, 20) 
    lbl.Position = UDim2.new(0, 5, 0, 2) 
    lbl.BackgroundTransparency = 1 
    lbl.TextColor3 = Color3.fromRGB(200, 200, 255) 
    lbl.Font = Enum.Font.GothamSemibold 
    lbl.TextSize = 16 
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame
    
    local scroll = Instance.new("ScrollingFrame") 
    scroll.Size = UDim2.new(1, -10, 1, -25) 
    scroll.Position = UDim2.new(0, 5, 0, 22) 
    scroll.BackgroundTransparency = 1 
    scroll.ScrollBarThickness = 4
    scroll.Parent = frame
    
    local layout = Instance.new("UIListLayout") 
    layout.Padding = UDim.new(0, 2)
    layout.Parent = scroll

    local function refreshList()
        for _, child in ipairs(scroll:GetChildren()) do 
            if child:IsA("GuiObject") then child:Destroy() end 
        end
        local count = 0
        for _, name in ipairs(getPlayerListForDropdown()) do
            local btn = Instance.new("TextButton") 
            btn.Text = name 
            btn.Size = UDim2.new(1, 0, 0, 25) 
            btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70) 
            btn.TextColor3 = Color3.fromRGB(255, 255, 255) 
            btn.Font = Enum.Font.Gotham 
            btn.TextSize = 14 
            btn.Parent = scroll
            
            local bCorner = Instance.new("UICorner")
            bCorner.CornerRadius = UDim.new(0, 4)
            bCorner.Parent = btn
            
            if isFriend(name) then 
                btn.BackgroundColor3 = Color3.fromRGB(30, 120, 30) 
                btn.TextColor3 = Color3.fromRGB(200, 255, 200) 
            end
            
            if name == selectedFriendName then 
                btn.BorderColor3 = Color3.fromRGB(255, 255, 255) 
                btn.BorderSizePixel = 2 
            else 
                btn.BorderSizePixel = 0 
            end
            
            btn.MouseButton1Click:Connect(function() 
                selectedFriendName = name 
                refreshList() 
                onSelect(name) 
            end)
            count = count + 1
        end
        scroll.CanvasSize = UDim2.new(0, 0, 0, count * 27)
    end
    refreshList() 
    return frame, refreshList
end

-- ==============================================================================
-- === MAIN GUI ===
-- ==============================================================================
local screenGui, mainFrame, contentContainer, leftPanel, minimizedFrame

local function rebuildGUI()
    if screenGui then screenGui:Destroy() end
    
    screenGui = Instance.new("ScreenGui") 
    screenGui.Name = "PidromaniaHub" 
    screenGui.ResetOnSpawn = false 
    screenGui.Parent = player:WaitForChild("PlayerGui")

    minimizedFrame = Instance.new("Frame") 
    minimizedFrame.Size = UDim2.new(0, 120, 0, 30) 
    minimizedFrame.Position = UDim2.new(0, 10, 0, 10) 
    minimizedFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40) 
    minimizedFrame.Visible = false 
    minimizedFrame.Active = true 
    minimizedFrame.Draggable = true
    minimizedFrame.Parent = screenGui
    
    local minCorner = Instance.new("UICorner")
    minCorner.CornerRadius = UDim.new(0, 6)
    minCorner.Parent = minimizedFrame
    
    local minLbl = Instance.new("TextLabel") 
    minLbl.Text = "Squid Game X" 
    minLbl.Size = UDim2.new(1,0,1,0) 
    minLbl.BackgroundTransparency = 1 
    minLbl.TextColor3 = Color3.fromRGB(220,220,255) 
    minLbl.Font = Enum.Font.GothamBold 
    minLbl.TextSize = 14
    minLbl.Parent = minimizedFrame
    
    minimizedFrame.InputBegan:Connect(function(inp) 
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then 
            mainFrame.Visible = true 
            minimizedFrame.Visible = false 
        end 
    end)

    mainFrame = Instance.new("Frame") 
    mainFrame.Size = UDim2.new(0, 800*1.5, 0, 500*1.5) 
    mainFrame.Position = UDim2.new(0.5, -(800*1.5)/2, 0.5, -(500*1.5)/2) 
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25) 
    mainFrame.Active = true 
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    
    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 10)
    mainCorner.Parent = mainFrame

    local header = Instance.new("Frame") 
    header.Size = UDim2.new(1, 0, 0, 35*1.5) 
    header.BackgroundColor3 = Color3.fromRGB(30, 30, 40) 
    header.Parent = mainFrame
    
    local hCorner = Instance.new("UICorner")
    hCorner.CornerRadius = UDim.new(0, 6)
    hCorner.Parent = header
    
    local title = Instance.new("TextLabel") 
    title.Text = T("hubTitle") 
    title.Position = UDim2.new(0, 10, 0, 0) 
    title.BackgroundTransparency = 1 
    title.TextColor3 = Color3.fromRGB(220, 220, 255) 
    title.Font = Enum.Font.GothamBold 
    title.TextSize = 14*1.5 
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Size = UDim2.new(0, TextService:GetTextSize(title.Text, title.TextSize, title.Font, Vector2.new(math.huge, math.huge)).X, 1, 0)
    title.Parent = header
    
    local author = Instance.new("TextLabel") 
    author.Text = "  " .. T("byAuthor") 
    author.Size = UDim2.new(0, 0, 1, 0) 
    author.Position = UDim2.new(0, 10 + title.Size.X.Offset, 0, 0) 
    author.BackgroundTransparency = 1 
    author.TextColor3 = Color3.fromRGB(150, 150, 180) 
    author.Font = Enum.Font.GothamSemibold 
    author.TextSize = 12*1.5 
    author.TextXAlignment = Enum.TextXAlignment.Left
    author.Parent = header
    
    local minBtn = Instance.new("TextButton") 
    minBtn.Text = "--" 
    minBtn.Size = UDim2.new(0, 30, 0, 30) 
    minBtn.Position = UDim2.new(1, -35, 0, 2) 
    minBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70) 
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255) 
    minBtn.Font = Enum.Font.GothamBold 
    minBtn.TextSize = 18
    minBtn.Parent = header
    
    minBtn.MouseButton1Click:Connect(function() 
        mainFrame.Visible = false 
        minimizedFrame.Visible = true 
    end)

    leftPanel = Instance.new("Frame") 
    leftPanel.Size = UDim2.new(0, 200*1.5, 1, -35*1.5) 
    leftPanel.Position = UDim2.new(0, 0, 0, 35*1.5) 
    leftPanel.BackgroundColor3 = Color3.fromRGB(25, 25, 30) 
    leftPanel.Parent = mainFrame
    
    local lCorner = Instance.new("UICorner")
    lCorner.CornerRadius = UDim.new(0, 8)
    lCorner.Parent = leftPanel
    
    local rightPanel = Instance.new("Frame") 
    rightPanel.Size = UDim2.new(1, -210*1.5, 1, -35*1.5) 
    rightPanel.Position = UDim2.new(0, 210*1.5, 0, 35*1.5) 
    rightPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 35) 
    rightPanel.Parent = mainFrame
    
    local rCorner = Instance.new("UICorner")
    rCorner.CornerRadius = UDim.new(0, 8)
    rCorner.Parent = rightPanel
    
    contentContainer = Instance.new("ScrollingFrame") 
    contentContainer.Size = UDim2.new(1, -10, 1, -10) 
    contentContainer.Position = UDim2.new(0, 5, 0, 5) 
    contentContainer.BackgroundTransparency = 1 
    contentContainer.ScrollBarThickness = 4
    contentContainer.Parent = rightPanel
    
    local cCorner = Instance.new("UICorner")
    cCorner.CornerRadius = UDim.new(0, 6)
    cCorner.Parent = contentContainer

    local function clearContent() 
        for _, c in ipairs(contentContainer:GetChildren()) do 
            if c:IsA("GuiObject") then c:Destroy() end 
        end 
        contentContainer.CanvasSize = UDim2.new(0, 0, 0, 0) 
    end 

    local function showTeleports()
        clearContent()
        local lbl = Instance.new("TextLabel") 
        lbl.Text = T("teleports") 
        lbl.Size = UDim2.new(1, 0, 0, 25*1.5) 
        lbl.BackgroundTransparency = 1 
        lbl.TextColor3 = Color3.fromRGB(200, 200, 255) 
        lbl.Font = Enum.Font.GothamBold 
        lbl.TextSize = 14*1.5
        lbl.Parent = contentContainer
        
        for i, data in ipairs(CUSTOM_TELEPORTS) do
            local key, x, y, z = unpack(data)
            local btn = Instance.new("TextButton") 
            btn.Text = T(key) 
            btn.Size = UDim2.new(1, -10, 0, 30*1.5) 
            btn.Position = UDim2.new(0, 5, 0, 30*1.5 + (i-1)*35*1.5) 
            btn.BackgroundColor3 = Color3.fromRGB(60, 60, 80) 
            btn.TextColor3 = Color3.fromRGB(240, 240, 255) 
            btn.Font = Enum.Font.GothamSemibold 
            btn.TextSize = 14*1.5 
            btn.AutoButtonColor = true
            btn.Parent = contentContainer
            
            local bCorner = Instance.new("UICorner")
            bCorner.CornerRadius = UDim.new(0, 6)
            bCorner.Parent = btn
            
            btn.MouseButton1Click:Connect(function() teleport(x,y,z) end)
        end
        contentContainer.CanvasSize = UDim2.new(0, 0, 0, #CUSTOM_TELEPORTS * 35*1.5 + 40)
    end

    local function showSettings()
        clearContent()
        local lbl = Instance.new("TextLabel") 
        lbl.Text = T("languageLabel") 
        lbl.Size = UDim2.new(1, 0, 0, 25*1.5) 
        lbl.BackgroundTransparency = 1 
        lbl.TextColor3 = Color3.fromRGB(200, 200, 255) 
        lbl.Font = Enum.Font.GothamBold 
        lbl.TextSize = 14*1.5
        lbl.Parent = contentContainer
        
        local langs = { {code="ru", name=T("lang_ru")}, {code="uk", name=T("lang_uk")}, {code="kk", name=T("lang_kk")}, {code="en", name=T("lang_en")} }
        local y = 30*1.5
        
        for _, lang in ipairs(langs) do
            local btn = Instance.new("TextButton") 
            btn.Text = lang.name 
            btn.Size = UDim2.new(1, -10, 0, 30*1.5) 
            btn.Position = UDim2.new(0, 5, 0, y) 
            btn.BackgroundColor3 = Color3.fromRGB(60, 60, 80) 
            btn.TextColor3 = Color3.fromRGB(240, 240, 255) 
            btn.Font = Enum.Font.GothamSemibold 
            btn.TextSize = 14*1.5
            btn.Parent = contentContainer
            
            local bCorner = Instance.new("UICorner")
            bCorner.CornerRadius = UDim.new(0, 6)
            bCorner.Parent = btn
            
            btn.MouseButton1Click:Connect(function()
                currentLang = lang.code
                SaveConfig()
                rebuildGUI()
            end)
            y = y + 35*1.5
        end
        contentContainer.CanvasSize = UDim2.new(0, 0, 0, y)
    end

    local function showUtilities()
        clearContent()
        local lbl = Instance.new("TextLabel") 
        lbl.Text = T("utilities") 
        lbl.Size = UDim2.new(1, 0, 0, 25*1.5) 
        lbl.BackgroundTransparency = 1 
        lbl.TextColor3 = Color3.fromRGB(200, 200, 255) 
        lbl.Font = Enum.Font.GothamBold 
        lbl.TextSize = 14*1.5
        lbl.Parent = contentContainer
        
        local y = 30*1.5

        local cloneBtn = Instance.new("TextButton") 
        cloneBtn.Text = "🎭 " .. T("cloneBridgeLabel") 
        cloneBtn.Size = UDim2.new(1, -10, 0, 35*1.5) 
        cloneBtn.Position = UDim2.new(0, 5, 0, y) 
        cloneBtn.BackgroundColor3 = Color3.fromRGB(80, 50, 100) 
        cloneBtn.TextColor3 = Color3.fromRGB(255, 220, 255) 
        cloneBtn.Font = Enum.Font.GothamBold 
        cloneBtn.TextSize = 14*1.5 
        cloneBtn.Parent = contentContainer
        
        local cbCorner = Instance.new("UICorner")
        cbCorner.CornerRadius = UDim.new(0, 6)
        cbCorner.Parent = cloneBtn
        
        cloneBtn.MouseButton1Click:Connect(function() spawnAllBridgeClones() end) 
        y = y + 40*1.5

        local hcBtn = Instance.new("TextButton") 
        hcBtn.Text = "🍪 " .. T("deleteHoneycombLabel") 
        hcBtn.Size = UDim2.new(1, -10, 0, 35*1.5) 
        hcBtn.Position = UDim2.new(0, 5, 0, y) 
        hcBtn.BackgroundColor3 = Color3.fromRGB(150, 100, 50) 
        hcBtn.TextColor3 = Color3.fromRGB(255, 230, 200) 
        hcBtn.Font = Enum.Font.GothamBold 
        hcBtn.TextSize = 14*1.5 
        hcBtn.Parent = contentContainer
        
        local hbCorner = Instance.new("UICorner")
        hbCorner.CornerRadius = UDim.new(0, 6)
        hbCorner.Parent = hcBtn
        
        hcBtn.MouseButton1Click:Connect(function() deleteHoneycombMain() end) 
        y = y + 40*1.5

        -- Переключатели загружают реальные сохраненные статусы
        local exitSw = createToggleSwitch(contentContainer, T("exitDoorLabel"), exitDoorESPEnabled, function(s) toggleExitDoorESP(s) end) 
        exitSw.Position = UDim2.new(0, 5*1.5, 0, y) 
        y = y + 35*1.5
        
        local frzSw = createToggleSwitch(contentContainer, T("teleportPlayersLabel"), freezePlayersEnabled, function(s) toggleFreezePlayers(s) end) 
        frzSw.Position = UDim2.new(0, 5*1.5, 0, y) 
        y = y + 35*1.5
        
        local bbSw = createToggleSwitch(contentContainer, T("takeBabyLabel"), takeBabyEnabled, function(s) toggleTakeBaby(s) end) 
        bbSw.Position = UDim2.new(0, 5*1.5, 0, y) 
        y = y + 35*1.5
        
        local towSw = createToggleSwitch(contentContainer, T("tugOfWarLabel"), tugOfWarEnabled, function(s) toggleTugOfWar(s) end) 
        towSw.Position = UDim2.new(0, 5*1.5, 0, y) 
        y = y + 35*1.5
        
        local afkSw = createToggleSwitch(contentContainer, T("afkLabel"), false, function(s) toggleAfkMode(s) end) 
        afkSw.Position = UDim2.new(0, 5*1.5, 0, y) 
        y = y + 35*1.5

        contentContainer.CanvasSize = UDim2.new(0, 0, 0, y)
    end

    local function showSaveFriend()
        clearContent()
        local y = 5
        local instrLbl = Instance.new("TextLabel") 
        instrLbl.Text = "Инструкция" 
        instrLbl.Size = UDim2.new(1, 0, 0, 25*1.5) 
        instrLbl.BackgroundTransparency = 1 
        instrLbl.TextColor3 = Color3.fromRGB(200, 200, 255) 
        instrLbl.Font = Enum.Font.GothamBold 
        instrLbl.TextSize = 14*1.5 
        instrLbl.Parent = contentContainer
        y = y + 30*1.5
        
        local drop, refDrop = createFriendDropdown(contentContainer, T("selectFriendLabel"), y, function(name) selectedFriendName = name end) 
        y = y + 183
        
        local t1 = createToggleSwitch(contentContainer, T("freezeSelfLabel"), selfFreezeEnabled, function(s) toggleSelfFreeze(s) end) 
        t1.Position = UDim2.new(0, 5, 0, y) 
        y = y + 48
        
        local dLbl = Instance.new("TextLabel") 
        dLbl.Text = "  " .. T("danceHint") 
        dLbl.Size = UDim2.new(1, -10, 0, 45) 
        dLbl.Position = UDim2.new(0, 5, 0, y) 
        dLbl.BackgroundColor3 = Color3.fromRGB(40, 40, 50) 
        dLbl.TextColor3 = Color3.fromRGB(255, 200, 100) 
        dLbl.Font = Enum.Font.GothamSemibold 
        dLbl.TextSize = 13*1.5 
        dLbl.TextXAlignment = Enum.TextXAlignment.Left 
        dLbl.Parent = contentContainer
        
        local dCorner = Instance.new("UICorner")
        dCorner.CornerRadius = UDim.new(0, 6)
        dCorner.Parent = dLbl
        y = y + 48
        
        local t2 = createToggleSwitch(contentContainer, T("tpFriendLabel"), friendMagnetEnabled, function(s) toggleFriendMagnet(s) end) 
        t2.Position = UDim2.new(0, 5, 0, y) 
        y = y + 48
        
        contentContainer.CanvasSize = UDim2.new(0, 0, 0, y) 
        if refDrop then refDrop() end
    end

    local menuY = 5
    local function makeBtn(text, icon, cb)
        local btn = Instance.new("TextButton") 
        btn.Text = "  "..icon.."  "..text 
        btn.Size = UDim2.new(1, -10, 0, 35*1.5) 
        btn.Position = UDim2.new(0, 5, 0, menuY) 
        menuY = menuY + (38*1.5) 
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60) 
        btn.TextColor3 = Color3.fromRGB(220, 220, 255) 
        btn.Font = Enum.Font.GothamSemibold 
        btn.TextSize = 14*1.5 
        btn.Parent = leftPanel
        
        local bCorner = Instance.new("UICorner")
        bCorner.CornerRadius = UDim.new(0, 6)
        bCorner.Parent = btn
        
        btn.MouseButton1Click:Connect(cb)
    end

    makeBtn(T("teleports"), "🌐", showTeleports)
    makeBtn(T("utilities"), "🛠️", showUtilities)
    makeBtn(T("saveFriend"), "💾", showSaveFriend)
    makeBtn(T("settings"), "⚙️", showSettings)

    showTeleports()
end

rebuildGUI()

UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.G and mainFrame then
        mainFrame.Visible = not mainFrame.Visible
        if minimizedFrame then minimizedFrame.Visible = not mainFrame.Visible end
    end
end)

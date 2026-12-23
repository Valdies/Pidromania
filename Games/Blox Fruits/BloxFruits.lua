local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local player = Players.LocalPlayer

local function mk(cls, props, parent)
	local o = Instance.new(cls)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local translations = {
	ru = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Море", farm = "Фарм", locations = "Локации", tools = "Инструменты", settings = "Настройки",
		selectFloor = "Выберите море:", floorFmt = "Море %d — %s",
		sea1 = "Первое море", sea2 = "Второе море", sea3 = "Третье море",
		selectLocation = "Выберите локацию:", submergeBtn = "Погрузиться в Подводный мир (Submarine)",
		freezeToggle = "Фриз игрока на месте", questFarmToggle = "Фарм квестов", materialFarmToggle = "Фарм предметов",
		autoRaidToggle = "Авто Рейды", bringMobsToggle = "Притягивать мобов (под ноги)",
		selectMaterialBtn = "Выбрать материал...", noMaterialSelected = "Сначала выберите материал!",
		materialWindowTitle = "Выберите материал для фарма", mainWeaponTitle = "Основное оружие:",
		selectSkillsBtn = "Выбрать скиллы", skillsNone = "(нет)", skillWindowTitle = "Скиллы для атаки",
		skillToggleFmt = "Скилл [%s]", doneBtn = "Готово", inputMethodFmt = "Метод скиллов/Gun: %s",
		weaponAttackToggle = "Атака M1 (Melee/Sword/Fruit)", mobFarmAboveToggle = "Фарм мобов (+15Y)",
		mobFarmBelowToggle = "Фарм мобов (-15Y)", fruitFarmToggle = "Фарм фруктом (+15Y)",
		masteryTargetTitle = "Mastery Farm — что качать:", hpDrainTitle = "Снос ХП осн. оружием:",
		masteryFarmToggle = "Mastery Farm", autoPvpToggle = "Авто PvP (защита при атаке)",
		pAtkToggle = "Атака игроков", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Настройки:", languageTitle = "Язык интерфейса:",
		radarClear = "Радар 1000 st: чисто",
		notifSystem = "Система", notifError = "Ошибка", notifSubmarine = "Submarine",
		notifSubFlying = "Летим к Submarine Worker...", notifSubArrived = "Вы в Подводном мире!",
		notifMastery = "Mastery", notifNoFruit = "Фрукт не найден!", notifMasteryStop = "Mastery Farm остановлен",
		notifQuest = "Квест", notifQuestStart = "Фарм квестов начат", notifQuestStop = "Фарм квестов остановлен",
		notifNoLevel = "Уровень не найден, ждём...", notifNoQuest = "Нет квеста для ур. ",
		notifQuestRetry1 = "Не взят ", notifQuestRetry2 = " — повтор...",
		notifMatStart = "Фарм материалов начат", notifMatStop = "Фарм материалов остановлен",
		notifRaidStart = "Фарм рейда запущен", notifRaidStop = "Авто Рейды остановлены",
		notifRaid = "Рейд", notifRaidDone = "Рейд закончился!",
		notifIslandCleared = " остров очищен", notifFlyingIsland = "Летим на остров ",
		notifPvp = "PvP Защита", notifPvpEnd = "Бой окончен, возврат к задачам", notifPvpAtk = "Атакован игроком: "
	},
	en = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Sea", farm = "Farm", locations = "Locations", tools = "Tools", settings = "Settings",
		selectFloor = "Select sea:", floorFmt = "Sea %d — %s",
		sea1 = "First Sea", sea2 = "Second Sea", sea3 = "Third Sea",
		selectLocation = "Select location:", submergeBtn = "Dive to Submerged Island (Submarine)",
		freezeToggle = "Freeze player in place", questFarmToggle = "Quest Farm", materialFarmToggle = "Material Farm",
		autoRaidToggle = "Auto Raid", bringMobsToggle = "Bring Mobs (under feet)",
		selectMaterialBtn = "Select material...", noMaterialSelected = "Select a material first!",
		materialWindowTitle = "Select material to farm", mainWeaponTitle = "Main weapon:",
		selectSkillsBtn = "Select skills", skillsNone = "(none)", skillWindowTitle = "Attack skills",
		skillToggleFmt = "Skill [%s]", doneBtn = "Done", inputMethodFmt = "Skill/Gun method: %s",
		weaponAttackToggle = "M1 Attack (Melee/Sword/Fruit)", mobFarmAboveToggle = "Mob Farm (+15Y)",
		mobFarmBelowToggle = "Mob Farm (-15Y)", fruitFarmToggle = "Fruit Farm (+15Y)",
		masteryTargetTitle = "Mastery Farm — target:", hpDrainTitle = "HP drain (main weapon):",
		masteryFarmToggle = "Mastery Farm", autoPvpToggle = "Auto PvP (defense on attack)",
		pAtkToggle = "Attack players", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Settings:", languageTitle = "Interface language:",
		radarClear = "Radar 1000 st: clear",
		notifSystem = "System", notifError = "Error", notifSubmarine = "Submarine",
		notifSubFlying = "Flying to Submarine Worker...", notifSubArrived = "You are in Submerged Island!",
		notifMastery = "Mastery", notifNoFruit = "Fruit not found!", notifMasteryStop = "Mastery Farm stopped",
		notifQuest = "Quest", notifQuestStart = "Quest farm started", notifQuestStop = "Quest farm stopped",
		notifNoLevel = "Level not found, waiting...", notifNoQuest = "No quest for lvl ",
		notifQuestRetry1 = "Failed to take ", notifQuestRetry2 = " — retrying...",
		notifMatStart = "Material farm started", notifMatStop = "Material farm stopped",
		notifRaidStart = "Auto Raid started", notifRaidStop = "Auto Raid stopped",
		notifRaid = "Raid", notifRaidDone = "Raid finished!",
		notifIslandCleared = " island cleared", notifFlyingIsland = "Flying to island ",
		notifPvp = "PvP Defense", notifPvpEnd = "Fight ended, returning to tasks", notifPvpAtk = "Attacked by player: "
	},
	uk = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Море", farm = "Фарм", locations = "Локації", tools = "Інструменти", settings = "Налаштування",
		selectFloor = "Оберіть море:", floorFmt = "Море %d — %s",
		sea1 = "Перше море", sea2 = "Друге море", sea3 = "Третє море",
		selectLocation = "Оберіть локацію:", submergeBtn = "Зануритися у Підводний світ (Submarine)",
		freezeToggle = "Фриз гравця на місці", questFarmToggle = "Фарм квестів", materialFarmToggle = "Фарм предметів",
		autoRaidToggle = "Авто Рейди", bringMobsToggle = "Притягувати мобів (під ноги)",
		selectMaterialBtn = "Обрати матеріал...", noMaterialSelected = "Спочатку оберіть матеріал!",
		materialWindowTitle = "Оберіть матеріал для фарму", mainWeaponTitle = "Основна зброя:",
		selectSkillsBtn = "Обрати скіли", skillsNone = "(немає)", skillWindowTitle = "Скіли для атаки",
		skillToggleFmt = "Скіл [%s]", doneBtn = "Готово", inputMethodFmt = "Метод скілів/Gun: %s",
		weaponAttackToggle = "Атака M1 (Melee/Sword/Fruit)", mobFarmAboveToggle = "Фарм мобів (+15Y)",
		mobFarmBelowToggle = "Фарм мобів (-15Y)", fruitFarmToggle = "Фарм фруктом (+15Y)",
		masteryTargetTitle = "Mastery Farm — що качати:", hpDrainTitle = "Знесення ХП осн. зброєю:",
		masteryFarmToggle = "Mastery Farm", autoPvpToggle = "Авто PvP (захист при атаці)",
		pAtkToggle = "Атака гравців", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Налаштування:", languageTitle = "Мова інтерфейсу:",
		radarClear = "Радар 1000 st: чисто",
		notifSystem = "Система", notifError = "Помилка", notifSubmarine = "Submarine",
		notifSubFlying = "Летимо до Submarine Worker...", notifSubArrived = "Ви у Підводному світі!",
		notifMastery = "Mastery", notifNoFruit = "Фрукт не знайдено!", notifMasteryStop = "Mastery Farm зупинено",
		notifQuest = "Квест", notifQuestStart = "Фарм квестів розпочато", notifQuestStop = "Фарм квестів зупинено",
		notifNoLevel = "Рівень не знайдено, чекаємо...", notifNoQuest = "Немає квесту для рів. ",
		notifQuestRetry1 = "Не взято ", notifQuestRetry2 = " — повтор...",
		notifMatStart = "Фарм матеріалів розпочато", notifMatStop = "Фарм матеріалів зупинено",
		notifRaidStart = "Фарм рейду запущено", notifRaidStop = "Авто Рейди зупинено",
		notifRaid = "Рейд", notifRaidDone = "Рейд закінчився!",
		notifIslandCleared = " острів зачищено", notifFlyingIsland = "Летимо на острів ",
		notifPvp = "PvP Захист", notifPvpEnd = "Бій завершено, повернення до завдань", notifPvpAtk = "Атаковано гравцем: "
	}
}

local LANGUAGES = {
	{ code = "ru", name = "Русский" },
	{ code = "en", name = "English" },
	{ code = "uk", name = "Українська" }
}

local WEAPON_CATEGORIES = {"Melee", "Blox Fruit", "Sword", "Gun"}
local SKILL_ORDER = {"Z", "X", "C", "V", "F"}
local VK_CODES = { Z = 0x5A, X = 0x58, C = 0x43, V = 0x56, F = 0x46 }
local FRIEND_IDS = {8171079849}
local FRIEND_NAMES = {"SaLatik_Hunter"}
local SUBMARINE_WORKER_POS = Vector3.new(-16267.81, 25.59, 1374.85)
local CONFIG_DIR = "@Pidromania"
local CONFIG_FILE = "@Pidromania/BloxFruits_Config.json"
local BRING_RADIUS = 300
local BRING_SPEED = 160

local State = {
	language = "ru",
	mainWeapon = "Melee", masteryTarget = "Blox Fruit", hpDrainPercent = 70, inputMethod = "VIM",
	selectedSkills = { Z = true, X = true, C = true, V = true, F = false },
	isFrozen = false, isQuestFarming = false, isMaterialFarming = false, isAutoRaiding = false, selectedMaterialType = nil,
	bringMobsEnabled = false, currentQuestTarget = nil, currentHoverMob = nil,
	weaponAttackEnabled = false, mobFarmAboveActive = false, mobFarmBelowActive = false,
	fruitFarmActive = false, masteryFarmActive = false, raidHoverActive = false,
	autoPvpEnabled = false, aimbotActive = false, playerAttackEnabled = false, stickToPlayerActive = false,
	lastUserMouseMove = 0, isScriptMovingMouse = false, ignoreMouseMoveUntil = 0,
	expectedMousePos = Vector2.new(0, 0), lastScriptAimMouse = 0,
	isPressingSkill = false, lastSkillCast = 0, lastGunShot = 0, lastEquippedTool = nil, lastEquipTime = 0
}
local function T(k)
	local tbl = translations[State.language] or translations.ru
	return tbl[k] or translations.ru[k] or k
end

local Connections = {}
local UIRefs = { toggleUpdaters = {} }
local MAX_FLIGHT_SPEED = 240
local activeNotifications = {}
local currentSkillIdx = 1
local savedCollide = {}
local broughtMobs = {}
local anchorMob = nil
local anchorPos = nil
local isLoadingConfig = false
local suppressSave = false
local pendingToggles = {}
local scriptMoveSeq = 0

local PvpState = {
	active = false,
	target = nil,
	lastHitTime = 0,
	lastSkillKey = "Z",
	saved = nil
}

local friendCache = {}
local function checkAndCacheFriend(plr)
	if plr == player then return end
	for _, id in ipairs(FRIEND_IDS) do if plr.UserId == id then friendCache[plr.UserId] = true return end end
	for _, name in ipairs(FRIEND_NAMES) do if plr.Name == name then friendCache[plr.UserId] = true return end end
	task.spawn(function()
		local ok, res = pcall(function() return player:IsFriendsWith(plr.UserId) end)
		friendCache[plr.UserId] = (ok and res == true) or false
	end)
end
for _, plr in ipairs(Players:GetPlayers()) do checkAndCacheFriend(plr) end
Players.PlayerAdded:Connect(checkAndCacheFriend)

local function isFriendPlayer(plr)
	if friendCache[plr.UserId] ~= nil then return friendCache[plr.UserId] end
	for _, id in ipairs(FRIEND_IDS) do if plr.UserId == id then return true end end
	for _, name in ipairs(FRIEND_NAMES) do if plr.Name == name then return true end end
	return false
end

local function isAnyFarmActive()
	return State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding
		or State.mobFarmAboveActive or State.mobFarmBelowActive or State.fruitFarmActive or State.masteryFarmActive
		or State.raidHoverActive or PvpState.active
end

local function isFarmingOrAttacking()
	return State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding
		or State.raidHoverActive or State.mobFarmAboveActive or State.mobFarmBelowActive
		or State.fruitFarmActive or State.masteryFarmActive or State.weaponAttackEnabled
end

if _G.PidromaniaMouseConn then _G.PidromaniaMouseConn:Disconnect() end
_G.PidromaniaMouseConn = UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		if State.isScriptMovingMouse or tick() < State.ignoreMouseMoveUntil then return end
		State.lastUserMouseMove = tick()
	end
end)
local function isMousePausedByUser() return (tick() - State.lastUserMouseMove) < 2 end
local function resetMousePauseOnStart() State.lastUserMouseMove = 0 State.ignoreMouseMoveUntil = tick() + 0.4 end

local function showNotification(titleText, msgText)
	if activeNotifications[msgText] then return end
	activeNotifications[msgText] = true
	local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
	local gui = mk("ScreenGui", {Name="Notify_"..msgText, ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, (okCore and coreGui) or player:WaitForChild("PlayerGui"))
	local frame = mk("Frame", {Size=UDim2.new(0,380,0,100), Position=UDim2.new(1,10,1,-120), BorderSizePixel=0, BackgroundColor3=Color3.fromRGB(20,20,25)}, gui)
	mk("UICorner", {CornerRadius=UDim.new(0,14)}, frame)
	mk("TextLabel", {Size=UDim2.new(1,-16,0,35), Position=UDim2.new(0,8,0,8), BackgroundTransparency=1, Font=Enum.Font.GothamBold, TextSize=20, Text=titleText, TextColor3=Color3.fromRGB(180,180,220)}, frame)
	mk("TextLabel", {Size=UDim2.new(1,-16,0,48), Position=UDim2.new(0,8,0,45), BackgroundTransparency=1, Font=Enum.Font.GothamBold, TextSize=24, Text=msgText, TextColor3=Color3.fromRGB(255,255,255), TextTruncate=Enum.TextTruncate.AtEnd}, frame)
	TweenService:Create(frame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position=UDim2.new(1,-390,1,-120)}):Play()
	task.spawn(function()
		task.wait(4)
		local tOut = TweenService:Create(frame, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position=UDim2.new(1,10,1,-120)})
		tOut:Play()
		tOut.Completed:Wait()
		gui:Destroy()
		activeNotifications[msgText] = nil
	end)
end

local FLOORS = { {1,"sea1",100117331123089}, {2,"sea2",79091703265657}, {3,"sea3",85211729168715} }
local QUESTList = {
	{Name="BanditQuest1",Stage=1,MinLevel=0,MaxLevel=9,Target="Bandit",Count=5,SpawnLocation=Vector3.new(1145.0,17.0,1634.0)},
	{Name="JungleQuest",Stage=1,MinLevel=10,MaxLevel=14,Target="Monkey",Count=6,SpawnLocation=Vector3.new(-1612.6,37.2,141.5)},
	{Name="JungleQuest",Stage=2,MinLevel=15,MaxLevel=29,Target="Gorilla",Count=8,SpawnLocation=Vector3.new(-1307.2,19.0,-479.4)},
	{Name="PirateQuest",Stage=1,MinLevel=30,MaxLevel=39,Target="Pirate",Count=8,SpawnLocation=Vector3.new(-1214.9,5.1,3910.1)},
	{Name="PirateQuest",Stage=2,MinLevel=40,MaxLevel=59,Target="Brute",Count=8,SpawnLocation=Vector3.new(-1098.0,15.2,4317.9)},
	{Name="DesertQuest",Stage=1,MinLevel=60,MaxLevel=74,Target="Desert Bandit",Count=8,SpawnLocation=Vector3.new(920.2,6.8,4485.6)},
	{Name="DesertQuest",Stage=2,MinLevel=75,MaxLevel=89,Target="Desert Officer",Count=6,SpawnLocation=Vector3.new(1609.4,2.0,4349.6)},
	{Name="SnowQuest",Stage=1,MinLevel=90,MaxLevel=100,Target="Snow Bandit",Count=7,SpawnLocation=Vector3.new(1271.5,87.7,-1365.3)},
	{Name="SnowQuest",Stage=2,MinLevel=100,MaxLevel=119,Target="Snowman",Count=8,SpawnLocation=Vector3.new(1190.2,106.2,-1441.8)},
	{Name="MarineQuest",Stage=1,MinLevel=120,MaxLevel=149,Target="Chief Petty Officer",Count=8,SpawnLocation=Vector3.new(-4651.6,21.0,4463.8)},
	{Name="SkyQuest",Stage=1,MinLevel=150,MaxLevel=174,Target="Sky Bandit",Count=7,SpawnLocation=Vector3.new(-4996.3,278.5,-2843.2)},
	{Name="SkyQuest",Stage=2,MinLevel=175,MaxLevel=189,Target="Dark Master",Count=8,SpawnLocation=Vector3.new(-5225.9,389.0,-2284.3)},
	{Name="PrisonerQuest",Stage=1,MinLevel=190,MaxLevel=209,Target="Prisoner",Count=8,SpawnLocation=Vector3.new(5320.4,2.0,403.0)},
	{Name="PrisonerQuest",Stage=2,MinLevel=210,MaxLevel=249,Target="Dangerous Prisoner",Count=8,SpawnLocation=Vector3.new(5619.6,2.0,683.6)},
	{Name="ColosseumQuest",Stage=1,MinLevel=250,MaxLevel=274,Target="Toga Warrior",Count=7,SpawnLocation=Vector3.new(-1829.4,7.7,-2761.9)},
	{Name="ColosseumQuest",Stage=2,MinLevel=275,MaxLevel=299,Target="Gladiator",Count=8,SpawnLocation=Vector3.new(-1358.7,7.8,-3210.9)},
	{Name="MagmaQuest",Stage=1,MinLevel=300,MaxLevel=324,Target="Military Soldier",Count=7,SpawnLocation=Vector3.new(-5318.0,9.3,8614.6)},
	{Name="MagmaQuest",Stage=2,MinLevel=325,MaxLevel=374,Target="Military Spy",Count=8,SpawnLocation=Vector3.new(-5852.9,77.6,8821.4)},
	{Name="FishmanQuest",Stage=1,MinLevel=375,MaxLevel=399,Target="Fishman Warrior",Count=8,SpawnLocation=Vector3.new(60886.9,18.9,1590.9)},
	{Name="FishmanQuest",Stage=2,MinLevel=400,MaxLevel=449,Target="Fishman Commando",Count=7,SpawnLocation=Vector3.new(61924.1,18.9,1480.8)},
	{Name="SkyExp1Quest",Stage=1,MinLevel=450,MaxLevel=474,Target="God's Guard",Count=7,SpawnLocation=Vector3.new(-4729.7,845.7,-1915.7)},
	{Name="SkyExp1Quest",Stage=2,MinLevel=475,MaxLevel=524,Target="Shanda",Count=9,SpawnLocation=Vector3.new(-7691.4,5545.9,-513.9)},
	{Name="SkyExp2Quest",Stage=1,MinLevel=525,MaxLevel=549,Target="Royal Squad",Count=8,SpawnLocation=Vector3.new(-7616.7,5607.3,-1467.8)},
	{Name="SkyExp2Quest",Stage=2,MinLevel=550,MaxLevel=624,Target="Royal Soldier",Count=8,SpawnLocation=Vector3.new(-7851.8,5607.3,-1728.9)},
	{Name="FountainQuest",Stage=1,MinLevel=625,MaxLevel=649,Target="Galley Pirate",Count=8,SpawnLocation=Vector3.new(5698.5,38.9,3964.0)},
	{Name="FountainQuest",Stage=2,MinLevel=650,MaxLevel=699,Target="Galley Captain",Count=9,SpawnLocation=Vector3.new(5503.0,38.9,4923.6)},
	{Name="Area1Quest",Stage=1,MinLevel=700,MaxLevel=724,Target="Raider",Count=8,SpawnLocation=Vector3.new(381.62,39.23,2347.52)},
	{Name="Area1Quest",Stage=2,MinLevel=725,MaxLevel=774,Target="Mercenary",Count=8,SpawnLocation=Vector3.new(-1029.28,73.03,1413.74)},
	{Name="Area2Quest",Stage=1,MinLevel=775,MaxLevel=799,Target="Swan Pirate",Count=8,SpawnLocation=Vector3.new(1017.12,76.82,1298.27)},
	{Name="Area2Quest",Stage=2,MinLevel=800,MaxLevel=874,Target="Factory Staff",Count=8,SpawnLocation=Vector3.new(-71.25,76.75,-408.97)},
	{Name="MarineQuest3",Stage=1,MinLevel=875,MaxLevel=899,Target="Marine Lieutenant",Count=8,SpawnLocation=Vector3.new(-2915.35,76.87,-3040.90)},
	{Name="MarineQuest3",Stage=2,MinLevel=900,MaxLevel=949,Target="Marine Captain",Count=9,SpawnLocation=Vector3.new(-1812.42,76.76,-3240.19)},
	{Name="ZombieQuest",Stage=1,MinLevel=950,MaxLevel=974,Target="Zombie",Count=8,SpawnLocation=Vector3.new(-5581.22,52.27,-884.49)},
	{Name="ZombieQuest",Stage=2,MinLevel=975,MaxLevel=999,Target="Vampire",Count=8,SpawnLocation=Vector3.new(-6063.41,10.20,-1346.91)},
	{Name="SnowMountainQuest",Stage=1,MinLevel=1000,MaxLevel=1049,Target="Snow Trooper",Count=8,SpawnLocation=Vector3.new(574.84,405.22,-5542.23)},
	{Name="SnowMountainQuest",Stage=2,MinLevel=1050,MaxLevel=1099,Target="Winter Warrior",Count=9,SpawnLocation=Vector3.new(1296.86,433.22,-5311.17)},
	{Name="IceSideQuest",Stage=1,MinLevel=1100,MaxLevel=1124,Target="Lab Subordinate",Count=8,SpawnLocation=Vector3.new(-5722.64,19.75,-4498.96)},
	{Name="IceSideQuest",Stage=2,MinLevel=1125,MaxLevel=1174,Target="Horned Warrior",Count=9,SpawnLocation=Vector3.new(-6415.25,19.75,-5793.57)},
	{Name="FireSideQuest",Stage=1,MinLevel=1175,MaxLevel=1199,Target="Magma Ninja",Count=8,SpawnLocation=Vector3.new(-5188.06,19.75,-6088.37)},
	{Name="FireSideQuest",Stage=2,MinLevel=1200,MaxLevel=1249,Target="Lava Pirate",Count=8,SpawnLocation=Vector3.new(-5152.00,19.75,-4738.19)},
	{Name="ShipQuest1",Stage=1,MinLevel=1250,MaxLevel=1274,Target="Ship Deckhand",Count=8,SpawnLocation=Vector3.new(1174.38,129.52,32986.25)},
	{Name="ShipQuest1",Stage=2,MinLevel=1275,MaxLevel=1299,Target="Ship Engineer",Count=8,SpawnLocation=Vector3.new(920.70,43.85,32744.49)},
	{Name="ShipQuest2",Stage=1,MinLevel=1300,MaxLevel=1324,Target="Ship Steward",Count=8,SpawnLocation=Vector3.new(920.34,148.26,33443.54)},
	{Name="ShipQuest2",Stage=2,MinLevel=1325,MaxLevel=1349,Target="Ship Officer",Count=8,SpawnLocation=Vector3.new(923.78,184.85,33346.15)},
	{Name="FrostQuest",Stage=1,MinLevel=1350,MaxLevel=1374,Target="Arctic Warrior",Count=8,SpawnLocation=Vector3.new(6155.74,32.16,-6193.88)},
	{Name="FrostQuest",Stage=2,MinLevel=1375,MaxLevel=1424,Target="Snow Lurker",Count=8,SpawnLocation=Vector3.new(5491.06,32.62,-6885.48)},
	{Name="ForgottenQuest",Stage=1,MinLevel=1425,MaxLevel=1449,Target="Sea Soldier",Count=8,SpawnLocation=Vector3.new(-3374.31,30.55,-9767.11)},
	{Name="ForgottenQuest",Stage=2,MinLevel=1450,MaxLevel=1499,Target="Water Fighter",Count=8,SpawnLocation=Vector3.new(-3287.43,243.20,-10423.24)},
	{Name="PiratePortQuest",Stage=1,MinLevel=1500,MaxLevel=1524,Target="Pirate Millionaire",Count=8,SpawnLocation=Vector3.new(-130.78,57.35,5762.56)},
	{Name="PiratePortQuest",Stage=2,MinLevel=1525,MaxLevel=1574,Target="Pistol Billionaire",Count=8,SpawnLocation=Vector3.new(-803.98,85.15,6028.94)},
	{Name="DragonCrewQuest",Stage=1,MinLevel=1575,MaxLevel=1599,Target="Dragon Crew Warrior",Count=8,SpawnLocation=Vector3.new(6862.10,56.10,-809.83)},
	{Name="DragonCrewQuest",Stage=2,MinLevel=1600,MaxLevel=1624,Target="Dragon Crew Archer",Count=8,SpawnLocation=Vector3.new(6821.57,484.74,409.51)},
	{Name="VenomCrewQuest",Stage=1,MinLevel=1625,MaxLevel=1649,Target="Hydra Enforcer",Count=8,SpawnLocation=Vector3.new(4548.66,1002.60,436.52)},
	{Name="VenomCrewQuest",Stage=2,MinLevel=1650,MaxLevel=1699,Target="Venomous Assailant",Count=8,SpawnLocation=Vector3.new(4569.75,1144.72,874.96)},
	{Name="MarineTreeIsland",Stage=1,MinLevel=1700,MaxLevel=1724,Target="Marine Commodore",Count=8,SpawnLocation=Vector3.new(2610.59,129.47,-7934.55)},
	{Name="MarineTreeIsland",Stage=2,MinLevel=1725,MaxLevel=1774,Target="Marine Rear Admiral",Count=8,SpawnLocation=Vector3.new(3726.02,124.31,-7144.17)},
	{Name="DeepForestIsland3",Stage=1,MinLevel=1775,MaxLevel=1799,Target="Fishman Raider",Count=8,SpawnLocation=Vector3.new(-10408.46,332.14,-8377.39)},
	{Name="DeepForestIsland3",Stage=2,MinLevel=1800,MaxLevel=1824,Target="Fishman Captain",Count=8,SpawnLocation=Vector3.new(-11028.33,332.14,-8953.12)},
	{Name="DeepForestIsland",Stage=1,MinLevel=1825,MaxLevel=1849,Target="Forest Pirate",Count=8,SpawnLocation=Vector3.new(-13347.04,332.75,-7782.38)},
	{Name="DeepForestIsland",Stage=2,MinLevel=1850,MaxLevel=1899,Target="Mythological Pirate",Count=8,SpawnLocation=Vector3.new(-13554.56,469.96,-6820.59)},
	{Name="DeepForestIsland2",Stage=1,MinLevel=1900,MaxLevel=1924,Target="Jungle Pirate",Count=8,SpawnLocation=Vector3.new(-11692.78,332.11,-10593.83)},
	{Name="DeepForestIsland2",Stage=2,MinLevel=1925,MaxLevel=1974,Target="Musketeer Pirate",Count=8,SpawnLocation=Vector3.new(-13268.80,391.34,-9767.33)},
	{Name="HauntedQuest1",Stage=1,MinLevel=1975,MaxLevel=1999,Target="Reborn Skeleton",Count=8,SpawnLocation=Vector3.new(-8763.04,142.48,5998.68)},
	{Name="HauntedQuest1",Stage=2,MinLevel=2000,MaxLevel=2024,Target="Living Zombie",Count=8,SpawnLocation=Vector3.new(-10160.25,139.00,5980.26)},
	{Name="HauntedQuest2",Stage=1,MinLevel=2025,MaxLevel=2049,Target="Demonic Soul",Count=8,SpawnLocation=Vector3.new(-9475.51,172.48,6143.71)},
	{Name="HauntedQuest2",Stage=2,MinLevel=2050,MaxLevel=2449,Target="Posessed Mummy",Count=8,SpawnLocation=Vector3.new(-9571.32,6.17,6214.69)},
	{Name="TikiQuest1",Stage=1,MinLevel=2450,MaxLevel=2474,Target="Isle Outlaw",Count=8,SpawnLocation=Vector3.new(-16248.34,22.04,-214.92)},
	{Name="TikiQuest1",Stage=2,MinLevel=2475,MaxLevel=2499,Target="Island Boy",Count=8,SpawnLocation=Vector3.new(-16849.87,22.04,-191.95)},
	{Name="TikiQuest2",Stage=1,MinLevel=2500,MaxLevel=2524,Target="Sun-kissed Warrior",Count=8,SpawnLocation=Vector3.new(-16278.05,22.04,1054.83)},
	{Name="TikiQuest2",Stage=2,MinLevel=2525,MaxLevel=2549,Target="Isle Champion",Count=8,SpawnLocation=Vector3.new(-16774.46,22.04,1053.09)},
	{Name="TikiQuest3",Stage=1,MinLevel=2550,MaxLevel=2574,Target="Serpent Hunter",Count=8,SpawnLocation=Vector3.new(-16584.82,107.40,1393.16)},
	{Name="TikiQuest3",Stage=2,MinLevel=2575,MaxLevel=2599,Target="Skull Slayer",Count=8,SpawnLocation=Vector3.new(-16837.36,71.62,1644.85)},
	{Name="SubmergedQuest1",Stage=1,MinLevel=2600,MaxLevel=2624,Target="Reef Bandit",Count=8,SpawnLocation=Vector3.new(10899.86,-2145.23,9279.29)},
	{Name="SubmergedQuest1",Stage=2,MinLevel=2625,MaxLevel=2649,Target="Coral Pirate",Count=8,SpawnLocation=Vector3.new(10824.54,-2087.29,9357.23)},
	{Name="SubmergedQuest2",Stage=1,MinLevel=2650,MaxLevel=2674,Target="Sea Chanter",Count=8,SpawnLocation=Vector3.new(10581.51,-2072.55,10020.65)},
	{Name="SubmergedQuest2",Stage=2,MinLevel=2675,MaxLevel=2699,Target="Ocean Prophet",Count=8,SpawnLocation=Vector3.new(11090.99,-2008.51,10179.66)},
	{Name="SubmergedQuest3",Stage=1,MinLevel=2700,MaxLevel=2724,Target="High Disciple",Count=8,SpawnLocation=Vector3.new(9854.44,-1994.28,9963.94)},
	{Name="SubmergedQuest3",Stage=2,MinLevel=2725,MaxLevel=9999,Target="Grand Devotee",Count=8,SpawnLocation=Vector3.new(9719.88,-1989.86,10134.22)}
}

local MATERIALS = {
	["PLASMA"] = {mobs={["Ship Deckhand"]=true,["Ship Engineer"]=true,["Ship Steward"]=true,["Ship Officer"]=true}, spawnLocation=Vector3.new(1174.38,129.52,32986.25)},
	["BONES"] = {mobs={["Reborn Skeleton"]=true,["Living Zombie"]=true,["Demonic Soul"]=true,["Posessed Mummy"]=true}, spawnLocation=Vector3.new(-9475.51,172.48,6143.71)},
	["FISH_TAIL"] = {mobs={["Raider"]=true,["Mercenary"]=true}, spawnLocation=Vector3.new(381.62,39.23,2347.52)},
	["MYSTIC_DROP"] = {mobs={["Sea Soldier"]=true,["Water Fighter"]=true}, spawnLocation=Vector3.new(-3374.31,30.55,-9767.11)},
	["DEMONIC_FLAME"] = {mobs={["Demonic Soul"]=true}, spawnLocation=Vector3.new(-9502.15,175.90,6157.83)},
	["DRAGON_SCALES"] = {mobs={["Dragon Crew Warrior"]=true,["Dragon Crew Archer"]=true}, spawnLocation=Vector3.new(6862.10,56.10,-809.83)},
	["ENCHANTED_COCOA"] = {mobs={["Hydra Enforcer"]=true,["Venomous Assailant"]=true}, spawnLocation=Vector3.new(4562.26,1006.05,619.54)},
	["MINI_TUSK"] = {mobs={["Mythological Pirate"]=true}, spawnLocation=Vector3.new(-13554.56,469.96,-6820.59)},
	["GUNPOWDER"] = {mobs={["Pistol Billionaire"]=true}, spawnLocation=Vector3.new(-124.92,85.06,6223.58)},
	["RADIOACTIVE_MATERIAL"] = {mobs={["Factory Staff"]=true}, spawnLocation=Vector3.new(-71.25,76.75,-408.97)},
	["VAMPIRE_FANG"] = {mobs={["Vampire"]=true}, spawnLocation=Vector3.new(-6063.41,10.20,-1346.91)}
}

local function saveConfig()
	if isLoadingConfig or suppressSave or not writefile then return end
	pcall(function()
		if isfolder and makefolder and not isfolder(CONFIG_DIR) then
			makefolder(CONFIG_DIR)
		end
		local data = {
			language = State.language,
			mainWeapon = State.mainWeapon,
			masteryTarget = State.masteryTarget,
			hpDrainPercent = State.hpDrainPercent,
			inputMethod = State.inputMethod,
			selectedSkills = State.selectedSkills,
			selectedMaterialType = State.selectedMaterialType,
			isFrozen = State.isFrozen,
			isQuestFarming = State.isQuestFarming,
			isMaterialFarming = State.isMaterialFarming,
			isAutoRaiding = State.isAutoRaiding,
			bringMobsEnabled = State.bringMobsEnabled,
			weaponAttackEnabled = State.weaponAttackEnabled,
			mobFarmAboveActive = State.mobFarmAboveActive,
			mobFarmBelowActive = State.mobFarmBelowActive,
			fruitFarmActive = State.fruitFarmActive,
			masteryFarmActive = State.masteryFarmActive,
			autoPvpEnabled = State.autoPvpEnabled,
			aimbotActive = State.aimbotActive,
			playerAttackEnabled = State.playerAttackEnabled,
			stickToPlayerActive = State.stickToPlayerActive
		}
		writefile(CONFIG_FILE, HttpService:JSONEncode(data))
	end)
end

local function loadConfig()
	if not (readfile and isfile) then return end
	local ok, raw = pcall(function()
		if isfile(CONFIG_FILE) then return readfile(CONFIG_FILE) end
		return nil
	end)
	if not ok or type(raw) ~= "string" or raw == "" then return end
	local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if not okDec or type(data) ~= "table" then return end

	isLoadingConfig = true
	if type(data.language) == "string" and translations[data.language] then State.language = data.language end
	if type(data.mainWeapon) == "string" then State.mainWeapon = data.mainWeapon end
	if type(data.masteryTarget) == "string" then State.masteryTarget = data.masteryTarget end
	if type(data.hpDrainPercent) == "number" then State.hpDrainPercent = math.clamp(data.hpDrainPercent, 50, 90) end
	if type(data.inputMethod) == "string" then State.inputMethod = data.inputMethod end
	if type(data.selectedSkills) == "table" then
		for _, k in ipairs(SKILL_ORDER) do
			if type(data.selectedSkills[k]) == "boolean" then
				State.selectedSkills[k] = data.selectedSkills[k]
			end
		end
	end
	if type(data.selectedMaterialType) == "string" and MATERIALS[data.selectedMaterialType] then
		State.selectedMaterialType = data.selectedMaterialType
	end
	if type(data.weaponAttackEnabled) == "boolean" then State.weaponAttackEnabled = data.weaponAttackEnabled end
	if type(data.playerAttackEnabled) == "boolean" then State.playerAttackEnabled = data.playerAttackEnabled end
	if type(data.autoPvpEnabled) == "boolean" then State.autoPvpEnabled = data.autoPvpEnabled end

	local startKeys = {
		"isFrozen", "isQuestFarming", "isMaterialFarming", "isAutoRaiding", "bringMobsEnabled",
		"mobFarmAboveActive", "mobFarmBelowActive", "fruitFarmActive", "masteryFarmActive",
		"aimbotActive", "stickToPlayerActive"
	}
	for _, k in ipairs(startKeys) do
		if data[k] == true then pendingToggles[k] = true end
	end
	isLoadingConfig = false
end

local function setNoclip(enabled)
	if enabled then
		if Connections.noclip then return end
		Connections.noclip = RunService.Stepped:Connect(function()
			local char = player.Character
			if not char then return end
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					if savedCollide[part] == nil then
						savedCollide[part] = part.CanCollide
					end
					part.CanCollide = false
				end
			end
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end)
	else
		if Connections.noclip then
			Connections.noclip:Disconnect()
			Connections.noclip = nil
		end
		for part, wasCollide in pairs(savedCollide) do
			if part and part.Parent then
				part.CanCollide = wasCollide
			end
		end
		table.clear(savedCollide)
	end
end

local function updateNoclipState()
	if not isAnyFarmActive() and not Connections.flight then
		setNoclip(false)
	end
end

local function stopFlight()
	if Connections.flight then Connections.flight:Disconnect() Connections.flight = nil end
	updateNoclipState()
end

local function flyTo(targetPos, onComplete)
	stopFlight()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	setNoclip(true)
	local lastPos, goalPos = hrp.Position, Vector3.new(targetPos.X, targetPos.Y + 20, targetPos.Z)
	Connections.flight = RunService.Heartbeat:Connect(function(dt)
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if not root then stopFlight() return end
		local delta = goalPos - lastPos
		local dist = delta.Magnitude
		if dist < 0.01 or MAX_FLIGHT_SPEED * dt >= dist then
			root.CFrame = CFrame.new(goalPos)
			root.AssemblyLinearVelocity = Vector3.zero
			stopFlight()
			if onComplete then onComplete() end
		else
			local np = lastPos + delta.Unit * (MAX_FLIGHT_SPEED * dt)
			root.CFrame = CFrame.new(np)
			root.AssemblyLinearVelocity = Vector3.zero
			lastPos = np
		end
	end)
end

local function flyToSync(targetPos, checkFn, yOffset)
	local goal = Vector3.new(targetPos.X, targetPos.Y + (yOffset or 25), targetPos.Z)
	pcall(function() player:RequestStreamAroundAsync(targetPos) end)
	setNoclip(true)
	while checkFn() do
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then task.wait(0.2) continue end
		local dt = RunService.Heartbeat:Wait()
		local delta = goal - hrp.Position
		local dist = delta.Magnitude
		if dist <= 15 then
			hrp.CFrame = CFrame.new(goal)
			hrp.AssemblyLinearVelocity = Vector3.zero
			updateNoclipState()
			return true
		end
		hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(dist, MAX_FLIGHT_SPEED * dt))
		hrp.AssemblyLinearVelocity = Vector3.zero
	end
	updateNoclipState()
	return false
end

local function enterSubmergedIsland(checkFn)
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp and hrp.Position.Y < -500 then return true end
	local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
	local rf = net and net:FindFirstChild("RF/SubmarineWorkerSpeak")
	if not rf then return false end

	if hrp and (hrp.Position - SUBMARINE_WORKER_POS).Magnitude <= 30 then
		pcall(function() rf:InvokeServer("TravelToSubmergedIsland") end)
		task.wait(0.8)
		hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and hrp.Position.Y < -500 then return true end
	end

	showNotification(T("notifSubmarine"), T("notifSubFlying"))
	local arrived = flyToSync(SUBMARINE_WORKER_POS, checkFn or function() return true end, 3)
	if not arrived then return false end
	task.wait(0.3)
	pcall(function() rf:InvokeServer("TravelToSubmergedIsland") end)
	local t0 = tick()
	while (not checkFn or checkFn()) and tick() - t0 < 4 do
		hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and hrp.Position.Y < -500 then
			showNotification(T("notifSubmarine"), T("notifSubArrived"))
			return true
		end
		task.wait(0.2)
	end
	return false
end

local function freezePlayer()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local pos = hrp.CFrame
	if Connections.freeze then Connections.freeze:Disconnect() end
	Connections.freeze = RunService.RenderStepped:Connect(function() if hrp and hrp.Parent then hrp.CFrame = pos end end)
end
local function unfreezePlayer() if Connections.freeze then Connections.freeze:Disconnect() Connections.freeze = nil end end

-- === ПЛАВНЫЙ BRING MOBS ПОД НОГИ ===
local function registerBroughtMob(mob, hum)
	if broughtMobs[mob] then return end
	local parts = {}
	for _, pt in ipairs(mob:GetDescendants()) do
		if pt:IsA("BasePart") then
			parts[pt] = pt.CanCollide
			pt.CanCollide = false
		end
	end
	broughtMobs[mob] = { ws = hum.WalkSpeed, jp = hum.JumpPower, parts = parts }
end

local function restoreBroughtMob(mob)
	local info = broughtMobs[mob]
	if not info then return end
	if mob and mob.Parent then
		local hum = mob:FindFirstChild("Humanoid")
		if hum and info.ws then hum.WalkSpeed = info.ws end
		if hum and info.jp then hum.JumpPower = info.jp end
		for pt, wasCC in pairs(info.parts) do
			if pt and pt.Parent then pt.CanCollide = wasCC end
		end
	end
	broughtMobs[mob] = nil
end

local function restoreAllBroughtMobs()
	for mob, _ in pairs(broughtMobs) do
		restoreBroughtMob(mob)
	end
	table.clear(broughtMobs)
	anchorMob = nil
	anchorPos = nil
end

local function startBringMobs()
	if Connections.bringMobs then return end
	State.bringMobsEnabled = true
	Connections.bringMobs = RunService.Heartbeat:Connect(function(dt)
		if not State.bringMobsEnabled or PvpState.active or not isFarmingOrAttacking() then
			if next(broughtMobs) ~= nil or anchorMob ~= nil then
				restoreAllBroughtMobs()
			end
			return
		end
		if sethiddenproperty then
			pcall(function() sethiddenproperty(player, "SimulationRadius", math.huge) end)
		end

		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local enemies = Workspace:FindFirstChild("Enemies")
		if not (hrp and enemies) then return end

		local curHover = State.currentHoverMob
		local curHoverRoot = curHover and curHover.Parent and curHover:FindFirstChild("HumanoidRootPart")
		local curHoverHum = curHover and curHover.Parent and curHover:FindFirstChild("Humanoid")
		local hasValidAnchor = curHoverRoot and curHoverHum and curHoverHum.Health > 0

		local gatherPos
		if hasValidAnchor then
			if anchorMob ~= curHover then
				anchorMob = curHover
				anchorPos = curHoverRoot.Position
			end
			gatherPos = anchorPos
		else
			anchorMob = nil
			anchorPos = nil
			if State.mobFarmBelowActive then
				gatherPos = hrp.Position + Vector3.new(0, 15, 0)
			elseif State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding or State.mobFarmAboveActive or State.fruitFarmActive or State.masteryFarmActive or State.raidHoverActive then
				gatherPos = hrp.Position - Vector3.new(0, 15, 0)
			else
				gatherPos = hrp.Position - Vector3.new(0, 3, 0)
			end
		end

		local questFilter = (State.isQuestFarming and State.currentQuestTarget) or nil
		local seen = {}

		for _, mob in ipairs(enemies:GetChildren()) do
			local hum = mob:FindFirstChild("Humanoid")
			local mr = mob:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and mr then
				local match = (not questFilter) or (mob.Name == questFilter)
				local delta = gatherPos - mr.Position
				local dist = delta.Magnitude
				if match and dist <= BRING_RADIUS then
					seen[mob] = true
					registerBroughtMob(mob, hum)
					hum.WalkSpeed = 0
					hum.JumpPower = 0
					if mob == anchorMob then
						mr.CFrame = CFrame.new(anchorPos)
					elseif dist > 2 then
						local step = math.min(dist, BRING_SPEED * dt)
						mr.CFrame = CFrame.new(mr.Position + delta.Unit * step)
					else
						mr.CFrame = CFrame.new(gatherPos)
					end
					mr.AssemblyLinearVelocity = Vector3.zero
					mr.AssemblyAngularVelocity = Vector3.zero
				end
			end
		end

		for mob, _ in pairs(broughtMobs) do
			if not seen[mob] then
				restoreBroughtMob(mob)
			end
		end
	end)
end

local function stopBringMobs()
	State.bringMobsEnabled = false
	if Connections.bringMobs then
		Connections.bringMobs:Disconnect()
		Connections.bringMobs = nil
	end
	restoreAllBroughtMobs()
end

local function moveScriptMouseTo(x, y)
	scriptMoveSeq += 1
	local mySeq = scriptMoveSeq
	State.expectedMousePos = Vector2.new(x, y)
	State.ignoreMouseMoveUntil = tick() + 0.15
	State.isScriptMovingMouse = true
	pcall(function() VirtualInputManager:SendMouseMoveEvent(x, y, game) end)
	task.delay(0.12, function()
		if scriptMoveSeq == mySeq then State.isScriptMovingMouse = false end
	end)
end

local function enableShiftLockAndAim(targetRoot, forceMouseNow)
	if isMousePausedByUser() then
		pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end)
		return
	end
	pcall(function() UserGameSettings.RotationType = Enum.RotationType.CameraRelative end)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local head = char and char:FindFirstChild("Head")
	local cam = Workspace.CurrentCamera
	if not (hrp and targetRoot) then return end
	hrp.CFrame = CFrame.lookAt(hrp.Position, targetRoot.Position)
	if cam then
		local origin = (head and head.Position) or hrp.Position
		local delta = targetRoot.Position - origin
		if delta.Magnitude > 0.1 then
			cam.CFrame = CFrame.lookAt(origin - delta.Unit * 8 + Vector3.new(0, 1.5, 0), targetRoot.Position)
		end
		if forceMouseNow or (tick() - State.lastScriptAimMouse >= 0.15) then
			State.lastScriptAimMouse = tick()
			local vpPos, onScreen = cam:WorldToViewportPoint(targetRoot.Position)
			if onScreen then moveScriptMouseTo(vpPos.X, vpPos.Y) else moveScriptMouseTo(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5) end
		end
	end
end

local function disableShiftLockIfIdle()
	if not (State.fruitFarmActive or State.masteryFarmActive or State.mobFarmAboveActive or State.mobFarmBelowActive or State.isQuestFarming or State.isMaterialFarming or PvpState.active) then
		pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end)
	end
end

local function flyToTarget(target, yOffset, lookAtTarget)
	local rootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
	if not (rootPart and targetRoot) then return end
	local basePos = (target == anchorMob and anchorPos) or targetRoot.Position
	local flyPos = Vector3.new(basePos.X, basePos.Y + yOffset, basePos.Z)
	rootPart.CFrame = (lookAtTarget and not isMousePausedByUser()) and CFrame.lookAt(flyPos, basePos) or CFrame.new(flyPos)
	rootPart.AssemblyLinearVelocity = Vector3.zero
	rootPart.AssemblyAngularVelocity = Vector3.zero
end

local function getToolByCategory(category)
	local fruitWord = nil
	if category == "Blox Fruit" then
		local df = player:FindFirstChild("Data") and player.Data:FindFirstChild("DevilFruit")
		if df and type(df.Value) == "string" and df.Value ~= "" then
			fruitWord = string.match(df.Value, "^[^%-]+")
		end
	end
	local function matches(tool)
		if not tool:IsA("Tool") then return false end
		if tool.ToolTip == category then return true end
		local wt = tool:GetAttribute("WeaponType")
		if category == "Blox Fruit" then
			if wt == "Demon Fruit" or wt == "Blox Fruit" or wt == "Fruit" or tool.ToolTip == "Demon Fruit" then return true end
			if fruitWord and tool.Name:lower():find(fruitWord:lower(), 1, true) then return true end
		elseif wt == category then
			return true
		end
		return false
	end
	for _, item in ipairs((player.Character and player.Character:GetChildren()) or {}) do if matches(item) then return item, true end end
	for _, item in ipairs((player:FindFirstChild("Backpack") and player.Backpack:GetChildren()) or {}) do if matches(item) then return item, false end end
	return nil, false
end

local function equipCategory(category)
	local tool, eq = getToolByCategory(category)
	if not tool then return nil end
	if not eq then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:EquipTool(tool) end
		if State.lastEquippedTool ~= tool then
			State.lastEquippedTool = tool
			State.lastEquipTime = tick()
		end
	elseif State.lastEquippedTool ~= tool then
		State.lastEquippedTool = tool
		State.lastEquipTime = tick()
	end
	return tool
end

local function hasFruitM1(fruitTool)
	if not fruitTool then return false end
	if fruitTool:FindFirstChild("LeftClickRemote") or fruitTool:GetAttribute("CooldownTAP") ~= nil then return true end
	local eff = fruitTool:GetAttribute("EffectReferences")
	return type(eff) == "string" and eff:find("M1") ~= nil
end

local function toolHasSkill(tool, keyName)
	if not tool then return true end
	if tool:GetAttribute("Cooldown" .. keyName) ~= nil then return true end
	if tool.ToolTip == "Gun" or tool:GetAttribute("WeaponType") == "Gun" then
		if keyName == "V" or keyName == "F" then return false end
		local eff = tool:GetAttribute("EffectReferences")
		if type(eff) == "string" and eff ~= "" then
			if eff:find("%." .. keyName) or eff:find("_" .. keyName) then return true end
			if keyName == "C" then return false end
		end
		return (keyName == "Z" or keyName == "X")
	end
	return true
end

local function isSkillOnCooldown(tool, keyName)
	if not tool then return false end
	local onCd = false
	pcall(function()
		local btn = player.PlayerGui.Main.Skills[tool.Name][keyName]
		local cd = btn:FindFirstChild("Cooldown")
		if cd and cd:IsA("GuiObject") and cd.Visible and (cd.Size.Y.Scale > 0.02 or cd.Size.X.Scale > 0.02) then onCd = true end
	end)
	return onCd
end

local function getToken()
	local t = player.Character and player.Character:FindFirstChild("AttackToken")
	return t and t.Value or "10388e88"
end

local function attackTarget(target)
	if not (target and target.Parent) then return end
	local hum = target:FindFirstChild("Humanoid")
	local hitPart = target:FindFirstChild("RightFoot") or target:FindFirstChild("HumanoidRootPart")
	if not (hum and hum.Health > 0 and hitPart) then return end
	local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
	if not net then return end
	pcall(function()
		local ra, rh = net:FindFirstChild("RE/RegisterAttack"), net:FindFirstChild("RE/RegisterHit")
		if ra then ra:FireServer(0.25) end
		if rh then rh:FireServer(hitPart, {Damage=10, Knockback=0.5, HitEffect=true}, nil, getToken()) end
	end)
end

local function sendSkillKey(keyName)
	if State.inputMethod == "Keypress" and keypress and keyrelease and VK_CODES[keyName] then
		keypress(VK_CODES[keyName]) task.wait(0.18) keyrelease(VK_CODES[keyName]) return
	end
	local kc = Enum.KeyCode[keyName]
	if kc then
		VirtualInputManager:SendKeyEvent(true, kc, false, game)
		task.wait(0.18)
		VirtualInputManager:SendKeyEvent(false, kc, false, game)
	end
end

local function sendMouseClick()
	if isMousePausedByUser() then return end
	if State.inputMethod == "Keypress" and mouse1click then mouse1click() return end
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local cx, cy = cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5
	VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
	task.wait(0.05)
	VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
end

local function useNextSelectedSkill(tool, targetRoot)
	if not tool or State.isPressingSkill or (tick() - State.lastEquipTime < 0.25) or (tick() - State.lastSkillCast < 0.85) then return end
	local ready, fallback = {}, {}
	for _, k in ipairs(SKILL_ORDER) do
		if State.selectedSkills[k] and toolHasSkill(tool, k) then
			table.insert(fallback, k)
			if not isSkillOnCooldown(tool, k) then table.insert(ready, k) end
		end
	end
	local pool = (#ready > 0) and ready or fallback
	if #pool == 0 then return end
	if currentSkillIdx > #pool then currentSkillIdx = 1 end
	local keyName = pool[currentSkillIdx]
	currentSkillIdx = (currentSkillIdx % #pool) + 1
	State.lastSkillCast = tick()
	State.isPressingSkill = true
	if targetRoot then enableShiftLockAndAim(targetRoot, true) end
	task.spawn(function() pcall(sendSkillKey, keyName) State.isPressingSkill = false end)
end

local function attackWithGun(gunTool, target)
	local targetRoot = gunTool and target and target.Parent and target:FindFirstChild("HumanoidRootPart")
	if not targetRoot then return end
	enableShiftLockAndAim(targetRoot, false)
	useNextSelectedSkill(gunTool, targetRoot)
	if not isMousePausedByUser() and not State.isPressingSkill and (tick() - State.lastSkillCast >= 0.65) and (tick() - State.lastGunShot >= 0.35) and (tick() - State.lastEquipTime >= 0.25) then
		State.lastGunShot = tick()
		enableShiftLockAndAim(targetRoot, true)
		task.spawn(function() pcall(sendMouseClick) end)
	end
end

local function performCategoryAttack(category, target, useSkillsToo)
	local tool = equipCategory(category)
	local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
	if not targetRoot then return end
	if category == "Blox Fruit" then
		enableShiftLockAndAim(targetRoot, false)
		if tool and hasFruitM1(tool) and not State.isPressingSkill then attackTarget(target) end
		if useSkillsToo or not (tool and hasFruitM1(tool)) then useNextSelectedSkill(tool, targetRoot) end
	elseif category == "Gun" then
		attackWithGun(tool, target)
	else
		attackTarget(target)
	end
end

local function getNearestMob(maxRadius)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local enemies = Workspace:FindFirstChild("Enemies")
	if not (root and enemies) then return nil end
	local nearest, minDist = nil, math.huge
	for _, e in ipairs(enemies:GetChildren()) do
		local hum, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
		if hum and hum.Health > 0 and er then
			local d = (root.Position - er.Position).Magnitude
			if d <= (maxRadius or 1000) and d < minDist then minDist = d nearest = e end
		end
	end
	return nearest
end

local function findNearestMobByTable(tbl)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local enemies = Workspace:FindFirstChild("Enemies")
	if not (root and enemies) then return nil end
	local nearest, minDist = nil, math.huge
	for _, e in ipairs(enemies:GetChildren()) do
		if tbl[e.Name] and e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 and e:FindFirstChild("HumanoidRootPart") then
			local d = (root.Position - e.HumanoidRootPart.Position).Magnitude
			if d < minDist then minDist = d nearest = e end
		end
	end
	return nearest
end

local function getNearestTarget()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local nearest = getNearestMob(500)
	local minDist = nearest and (root.Position - nearest.HumanoidRootPart.Position).Magnitude or math.huge
	if State.playerAttackEnabled then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and not isFriendPlayer(plr) then
				local pc = plr.Character
				local pr = pc and pc:FindFirstChild("HumanoidRootPart")
				local ph = pc and pc:FindFirstChild("Humanoid")
				if pr and ph and ph.Health > 0 then
					local d = (root.Position - pr.Position).Magnitude
					if d <= 500 and d < minDist then minDist = d nearest = pc end
				end
			end
		end
	end
	return nearest
end

task.spawn(function()
	while true do
		if State.weaponAttackEnabled and not PvpState.active then
			local t = getNearestTarget()
			if t then attackTarget(t) end
		end
		task.wait(0.1)
	end
end)

local function stopAllMobHoverModes(exceptKey)
	local map = {
		mobFarmAbove = {"mobFarmAboveActive", "mobFarmAbove"},
		mobFarmBelow = {"mobFarmBelowActive", "mobFarmBelow"},
		fruitFarm = {"fruitFarmActive", "fruitFarm"},
		masteryFarm = {"masteryFarmActive", "masteryFarm"}
	}
	for k, info in pairs(map) do
		if k ~= exceptKey and State[info[1]] then
			State[info[1]] = false
			if Connections[info[2]] then Connections[info[2]]:Disconnect() Connections[info[2]] = nil end
			if UIRefs.toggleUpdaters[k] then UIRefs.toggleUpdaters[k](false) end
		end
	end
	State.currentHoverMob = nil
	updateNoclipState()
end

local function startMobFarmAbove()
	if State.mobFarmAboveActive then return end
	stopAllMobHoverModes("mobFarmAbove") resetMousePauseOnStart() State.mobFarmAboveActive = true setNoclip(true)
	local lastAtk = 0
	Connections.mobFarmAbove = RunService.Heartbeat:Connect(function()
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, 15, true)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, true) end
		end
	end)
end
local function stopMobFarmAbove() if Connections.mobFarmAbove then Connections.mobFarmAbove:Disconnect() Connections.mobFarmAbove=nil end State.mobFarmAboveActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() end

local function startMobFarmBelow()
	if State.mobFarmBelowActive then return end
	stopAllMobHoverModes("mobFarmBelow") resetMousePauseOnStart() State.mobFarmBelowActive = true setNoclip(true)
	local lastAtk = 0
	Connections.mobFarmBelow = RunService.Heartbeat:Connect(function()
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, -15, true)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, true) end
		end
	end)
end
local function stopMobFarmBelow() if Connections.mobFarmBelow then Connections.mobFarmBelow:Disconnect() Connections.mobFarmBelow=nil end State.mobFarmBelowActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() end

local function startFruitFarm()
	if State.fruitFarmActive then return end
	stopAllMobHoverModes("fruitFarm") resetMousePauseOnStart() State.fruitFarmActive = true setNoclip(true)
	local lastAtk = 0
	Connections.fruitFarm = RunService.Heartbeat:Connect(function()
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, 15, true)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack("Blox Fruit", mob, true) end
		end
	end)
end
local function stopFruitFarm() if Connections.fruitFarm then Connections.fruitFarm:Disconnect() Connections.fruitFarm=nil end State.fruitFarmActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() end

local function startMasteryFarm()
	if State.masteryFarmActive then return end
	stopAllMobHoverModes("masteryFarm") resetMousePauseOnStart() State.masteryFarmActive = true setNoclip(true)
	showNotification(T("notifSystem"), "Mastery Farm: " .. State.masteryTarget)
	local lastAtk = 0
	Connections.masteryFarm = RunService.Heartbeat:Connect(function()
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		local hum = mob and mob:FindFirstChild("Humanoid")
		local mobRoot = mob and mob:FindFirstChild("HumanoidRootPart")
		if not (hum and hum.Health > 0 and mobRoot) then return end
		flyToTarget(mob, 15, true)
		enableShiftLockAndAim(mobRoot, false)
		if tick() - lastAtk < 0.1 then return end
		lastAtk = tick()
		local keepRatio = (100 - State.hpDrainPercent) / 100
		local hpRatio = hum.Health / math.max(hum.MaxHealth, 1)
		local tc = State.masteryTarget
		if tc == "Melee" or tc == "Sword" then
			equipCategory(tc) attackTarget(mob)
		elseif tc == "Blox Fruit" then
			if hpRatio > keepRatio and State.mainWeapon ~= "Blox Fruit" then
				performCategoryAttack(State.mainWeapon, mob, false)
			else
				local eq = equipCategory("Blox Fruit")
				if not eq then
					showNotification(T("notifMastery"), T("notifNoFruit"))
					return
				end
				if hasFruitM1(eq) and not State.isPressingSkill then attackTarget(mob) end
				useNextSelectedSkill(eq, mobRoot)
			end
		elseif tc == "Gun" then
			if hpRatio > keepRatio and State.mainWeapon ~= "Gun" then
				performCategoryAttack(State.mainWeapon, mob, false)
			else
				local gt = equipCategory("Gun")
				if gt then attackWithGun(gt, mob) end
			end
		end
	end)
end
local function stopMasteryFarm() if Connections.masteryFarm then Connections.masteryFarm:Disconnect() Connections.masteryFarm=nil end State.masteryFarmActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() showNotification(T("notifSystem"), T("notifMasteryStop")) end

local function startRaidHover()
	if State.raidHoverActive then return end
	State.raidHoverActive = true
	setNoclip(true)
	local lastAtk = 0
	Connections.raidHover = RunService.Heartbeat:Connect(function()
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, 15, false)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() equipCategory(State.mainWeapon) attackTarget(mob) end
		end
	end)
end
local function stopRaidHover() if Connections.raidHover then Connections.raidHover:Disconnect() Connections.raidHover=nil end State.raidHoverActive=false State.currentHoverMob=nil updateNoclipState() end

local function getPlayerLevel()
	local data = player:FindFirstChild("Data")
	local lv = data and data:FindFirstChild("Level")
	if lv and (lv:IsA("IntValue") or lv:IsA("NumberValue")) then return lv.Value end
	local pGui = player:FindFirstChild("PlayerGui")
	local hud = pGui and pGui:FindFirstChild("HUDRoot")
	local lt = hud and hud:FindFirstChild("Level", true)
	if lt and lt:IsA("TextLabel") then
		local num = tonumber(string.match(lt.Text, "%d+"))
		if num then return num end
	end
	return nil
end

local function getQuestUI()
	local pGui = player:FindFirstChild("PlayerGui")
	if not pGui then return nil, nil end
	local hudRoot = pGui:FindFirstChild("HUDRoot")
	local core = hudRoot and hudRoot:FindFirstChild("Root") and hudRoot.Root:FindFirstChild("HUD") and hudRoot.Root.HUD:FindFirstChild("CoreSafeArea")
	local qw = core and core:FindFirstChild("QuestWindow")
	if qw then return qw, qw:FindFirstChild("Title_1") end
	local main = pGui:FindFirstChild("Main")
	local oldQ = main and main:FindFirstChild("Quest")
	if oldQ then return oldQ, oldQ:FindFirstChild("Title", true) end
	return nil, nil
end

local function startQuestFarm()
	if State.isQuestFarming then return end
	State.isQuestFarming = true
	setNoclip(true)
	resetMousePauseOnStart()
	showNotification(T("notifSystem"), T("notifQuestStart"))
	task.spawn(function()
		while State.isQuestFarming do
			local lvl = getPlayerLevel()
			if not lvl then showNotification(T("notifQuest"), T("notifNoLevel")) task.wait(2) continue end
			local q = nil
			for _, x in ipairs(QUESTList) do if lvl >= x.MinLevel and lvl <= x.MaxLevel then q = x break end end
			if not q then showNotification(T("notifQuest"), T("notifNoQuest") .. tostring(lvl)) task.wait(2) continue end

			State.currentQuestTarget = q.Target
			State.currentHoverMob = nil

			if q.SpawnLocation.Y < -500 then
				local hrpCheck = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not hrpCheck or hrpCheck.Position.Y > -500 then
					local okSub = enterSubmergedIsland(function() return State.isQuestFarming end)
					if not State.isQuestFarming then break end
					if not okSub then task.wait(1.5) continue end
				end
			end

			local questGui, titleObj = getQuestUI()
			local needTake = true
			if questGui and questGui.Visible then
				if titleObj and titleObj:IsA("TextLabel") and titleObj.Text:lower():find(q.Target:lower(), 1, true) then
					needTake = false
				else
					pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest") end)
					task.wait(0.4)
				end
			end

			if needTake then
				pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q.Name, q.Stage) end)
				local took = false
				for _ = 1, 10 do
					task.wait(0.15)
					if not State.isQuestFarming then break end
					questGui, titleObj = getQuestUI()
					if questGui and questGui.Visible then took = true break end
				end
				if not State.isQuestFarming then break end
				if questGui and not took then
					showNotification(T("notifQuest"), T("notifQuestRetry1") .. q.Name .. T("notifQuestRetry2"))
					task.wait(1.2) continue
				end
			end

			flyToSync(q.SpawnLocation, function() return State.isQuestFarming end)
			if not State.isQuestFarming then break end

			local targets = {[q.Target] = true}
			local count, tracked, counted, lastAtk = 0, {}, {}, 0

			while State.isQuestFarming do
				questGui = select(1, getQuestUI())
				if questGui then
					if not questGui.Visible then task.wait(0.5) break end
				elseif count >= q.Count then
					task.wait(0.5) break
				end

				local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if hrp and q.SpawnLocation.Y < -500 and hrp.Position.Y > -500 then
					State.currentHoverMob = nil
					enterSubmergedIsland(function() return State.isQuestFarming end)
					if State.isQuestFarming then flyToSync(q.SpawnLocation, function() return State.isQuestFarming end) end
					continue
				end

				local enemies = Workspace:FindFirstChild("Enemies")
				if enemies then
					for _, e in ipairs(enemies:GetChildren()) do
						if targets[e.Name] and e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 and not tracked[e] then
							tracked[e] = true
							e.Humanoid.Died:Connect(function()
								if not counted[e] then count += 1 counted[e] = true end
								tracked[e] = nil
							end)
						end
					end
				end

				local mob = findNearestMobByTable(targets)
				State.currentHoverMob = mob
				if mob and hrp and mob:FindFirstChild("HumanoidRootPart") then
					local mRoot = mob.HumanoidRootPart
					if (hrp.Position - mRoot.Position).Magnitude > 200 then
						local dt = RunService.Heartbeat:Wait()
						local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
						local d = goal - hrp.Position
						hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt))
						hrp.AssemblyLinearVelocity = Vector3.zero
					else
						flyToTarget(mob, 15, State.mainWeapon == "Blox Fruit" or State.mainWeapon == "Gun")
						if tick() - lastAtk >= 0.1 then
							lastAtk = tick()
							performCategoryAttack(State.mainWeapon, mob, true)
						end
						RunService.Heartbeat:Wait()
					end
				elseif hrp then
					State.currentHoverMob = nil
					if (hrp.Position - q.SpawnLocation).Magnitude > 120 then
						flyToSync(q.SpawnLocation, function() return State.isQuestFarming end)
					else
						hrp.CFrame = CFrame.new(q.SpawnLocation + Vector3.new(0, 25, 0))
						hrp.AssemblyLinearVelocity = Vector3.zero
						RunService.Heartbeat:Wait()
					end
				else
					task.wait(0.2)
				end
			end
		end
		State.isQuestFarming = false
		State.currentQuestTarget = nil
		State.currentHoverMob = nil
		updateNoclipState()
		disableShiftLockIfIdle()
	end)
end
local function stopQuestFarm()
	State.isQuestFarming = false
	State.currentQuestTarget = nil
	State.currentHoverMob = nil
	stopFlight()
	updateNoclipState()
	disableShiftLockIfIdle()
	showNotification(T("notifSystem"), T("notifQuestStop"))
end

local function startMaterialsFarm(matType)
	local md = MATERIALS[matType] if not md then return end
	State.isMaterialFarming = true
	setNoclip(true)
	showNotification(T("notifSystem"), T("notifMatStart"))
	task.spawn(function()
		while State.isMaterialFarming do
			State.currentHoverMob = nil
			flyToSync(md.spawnLocation, function() return State.isMaterialFarming end)
			if not State.isMaterialFarming then break end
			local lastAtk = 0
			while State.isMaterialFarming do
				local mob = findNearestMobByTable(md.mobs)
				State.currentHoverMob = mob
				local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if mob and hrp and mob:FindFirstChild("HumanoidRootPart") then
					local mRoot = mob.HumanoidRootPart
					if (hrp.Position - mRoot.Position).Magnitude > 200 then
						local dt = RunService.Heartbeat:Wait()
						local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
						local d = goal - hrp.Position
						hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt))
						hrp.AssemblyLinearVelocity = Vector3.zero
					else
						flyToTarget(mob, 15, State.mainWeapon == "Blox Fruit" or State.mainWeapon == "Gun")
						if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, true) end
						RunService.Heartbeat:Wait()
					end
				else task.wait(1) break end
			end
		end
		State.currentHoverMob = nil
		updateNoclipState()
	end)
end
local function stopMaterialsFarm() State.isMaterialFarming = false State.currentHoverMob=nil stopFlight() updateNoclipState() disableShiftLockIfIdle() showNotification(T("notifSystem"), T("notifMatStop")) end

local function getCurrentRaidIsland()
	local rm = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("RaidMap")
	if not rm then return nil, nil end
	local maxNum, center = 0, nil
	for _, c in ipairs(rm:GetChildren()) do
		local n = tonumber(string.match(c.Name, "RaidIsland(%d+)"))
		if n and n > maxNum then
			maxNum = n
			if c:FindFirstChild("Model") and c.Model:IsA("Model") and c.Model.PrimaryPart then center = c.Model.PrimaryPart.Position
			elseif c:IsA("Model") and c.PrimaryPart then center = c.PrimaryPart.Position
			else for _, o in ipairs(c:GetDescendants()) do if o:IsA("BasePart") then center = o.Position break end end end
		end
	end
	return maxNum, center
end

local function startAutoRaid()
	State.isAutoRaiding = true
	setNoclip(true)
	showNotification(T("notifSystem"), T("notifRaidStart"))
	task.spawn(function()
		while State.isAutoRaiding do
			pcall(function()
				local rm = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("RaidMap")
				if rm then for _, o in ipairs(rm:GetDescendants()) do if o:IsA("BasePart") and (o.Name:lower():find("lava") or o.Name:lower():find("magma")) then o:Destroy() end end end
			end)
			task.wait(10)
		end
	end)
	task.spawn(function()
		while State.isAutoRaiding do
			local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if not hrp then task.wait(1) continue end
			local curNum, curPos = getCurrentRaidIsland()
			if not curPos or curNum == 0 then
				local startPos = Vector3.new(-5005.37, 315.21, -2820.61)
				if (hrp.Position - startPos).Magnitude > 200 then
					local arrived = false
					flyTo(startPos, function() arrived = true end)
					local t = 0
					while not arrived and State.isAutoRaiding and t < 15 do
						task.wait(0.5) t += 0.5
						local _, cp = getCurrentRaidIsland()
						if cp and (hrp.Position - cp).Magnitude < 10000 then stopFlight() break end
					end
				end
				task.wait(1) continue
			end
			local function hasIslandMobs()
				if not Workspace:FindFirstChild("Enemies") then return false end
				for _, e in ipairs(Workspace.Enemies:GetChildren()) do
					if e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 and e:FindFirstChild("HumanoidRootPart") and (e.HumanoidRootPart.Position - curPos).Magnitude < 2000 then return true end
				end
				return false
			end
			if not hasIslandMobs() then
				task.wait(3)
				if not hasIslandMobs() then
					if curNum >= 5 then
						showNotification(T("notifRaid"), T("notifRaidDone"))
						State.isAutoRaiding = false
						stopRaidHover()
						updateNoclipState()
						if UIRefs.toggleUpdaters.autoRaid then UIRefs.toggleUpdaters.autoRaid(false) end
						saveConfig()
						break
					else
						showNotification(T("notifRaid"), curNum .. T("notifIslandCleared")) stopRaidHover()
						hrp.CFrame = CFrame.new(curPos.X, curPos.Y + 50, curPos.Z) task.wait(2)
						local nextNum, nextPos = getCurrentRaidIsland()
						if nextNum > curNum and nextPos then
							showNotification(T("notifRaid"), T("notifFlyingIsland") .. nextNum)
							local arrived = false
							flyTo(Vector3.new(nextPos.X, nextPos.Y + 50, nextPos.Z), function() arrived = true end)
							repeat task.wait() until arrived or not State.isAutoRaiding
							if not State.isAutoRaiding then break end
							task.wait(1.5) startRaidHover()
						end
					end
				else if not State.raidHoverActive and State.isAutoRaiding then startRaidHover() end task.wait(1) end
			else if not State.raidHoverActive and State.isAutoRaiding then startRaidHover() end task.wait(1) end
		end
		updateNoclipState()
	end)
end
local function stopAutoRaid() State.isAutoRaiding = false stopFlight() stopRaidHover() updateNoclipState() showNotification(T("notifSystem"), T("notifRaidStop")) end

local function getNearestPlayer(maxRadius)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil, math.huge end
	local nearest, minDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and not isFriendPlayer(plr) then
			local pc = plr.Character
			if pc and pc:FindFirstChild("HumanoidRootPart") and pc:FindFirstChild("Humanoid") and pc.Humanoid.Health > 0 then
				local d = (root.Position - pc.HumanoidRootPart.Position).Magnitude
				if d <= (maxRadius or 1000) and d < minDist then minDist = d nearest = pc end
			end
		end
	end
	return nearest, minDist
end

local function getNearestEnemyPlayerObj(maxRadius)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil, math.huge end
	local nearestPlr, minDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and not isFriendPlayer(plr) then
			local pc = plr.Character
			local pr = pc and pc:FindFirstChild("HumanoidRootPart")
			local ph = pc and pc:FindFirstChild("Humanoid")
			if pr and ph and ph.Health > 0 then
				local d = (root.Position - pr.Position).Magnitude
				if d <= (maxRadius or 200) and d < minDist then minDist = d nearestPlr = plr end
			end
		end
	end
	return nearestPlr, minDist
end

local function startAimbot()
	if State.aimbotActive then return end
	State.aimbotActive = true
	Connections.aimbot = RunService.Heartbeat:Connect(function()
		local p, cam, head = getNearestPlayer(), Workspace.CurrentCamera, player.Character and player.Character:FindFirstChild("Head")
		if p and p:FindFirstChild("HumanoidRootPart") and cam and head then cam.CFrame = CFrame.lookAt(head.Position, p.HumanoidRootPart.Position) end
	end)
end
local function stopAimbot() if Connections.aimbot then Connections.aimbot:Disconnect() Connections.aimbot=nil end State.aimbotActive=false end

local function startStickToPlayer()
	if State.stickToPlayerActive then return end
	State.stickToPlayerActive = true
	Connections.stick = RunService.Heartbeat:Connect(function()
		local p, root = getNearestPlayer(), player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if p and p:FindFirstChild("HumanoidRootPart") and root then
			root.CFrame = CFrame.new(p.HumanoidRootPart.Position) root.AssemblyLinearVelocity = Vector3.zero root.AssemblyAngularVelocity = Vector3.zero
		end
	end)
end
local function stopStickToPlayer() if Connections.stick then Connections.stick:Disconnect() Connections.stick=nil end State.stickToPlayerActive=false end

-- === АВТО-ПВП (ЗАЩИТА) ===
local function exitPvpDefense()
	if not PvpState.active then return end
	PvpState.active = false
	PvpState.target = nil
	if Connections.pvpLoop then Connections.pvpLoop:Disconnect() Connections.pvpLoop = nil end

	suppressSave = true
	local snap = PvpState.saved
	PvpState.saved = nil
	State.playerAttackEnabled = snap and snap.playerAttackEnabled or false
	State.weaponAttackEnabled = snap and snap.weaponAttackEnabled or false
	if not (snap and snap.aimbotActive) then stopAimbot() end
	if not (snap and snap.stickToPlayerActive) then stopStickToPlayer() end
	pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end)
	updateNoclipState()
	disableShiftLockIfIdle()

	if snap then
		if snap.isFrozen then State.isFrozen = true freezePlayer() end
		if snap.isQuestFarming then startQuestFarm() end
		if snap.isMaterialFarming and State.selectedMaterialType then startMaterialsFarm(State.selectedMaterialType) end
		if snap.isAutoRaiding then startAutoRaid() end
		if snap.masteryFarmActive then startMasteryFarm()
		elseif snap.mobFarmAboveActive then startMobFarmAbove()
		elseif snap.mobFarmBelowActive then startMobFarmBelow()
		elseif snap.fruitFarmActive then startFruitFarm() end
	end
	suppressSave = false
	showNotification(T("notifPvp"), T("notifPvpEnd"))
end

local function enterPvpDefense(attackerPlayer)
	if not attackerPlayer or PvpState.active then
		if PvpState.active and attackerPlayer then
			PvpState.target = attackerPlayer
			PvpState.lastHitTime = tick()
		end
		return
	end
	suppressSave = true
	PvpState.saved = {
		isFrozen = State.isFrozen,
		isQuestFarming = State.isQuestFarming,
		isMaterialFarming = State.isMaterialFarming,
		isAutoRaiding = State.isAutoRaiding,
		mobFarmAboveActive = State.mobFarmAboveActive,
		mobFarmBelowActive = State.mobFarmBelowActive,
		fruitFarmActive = State.fruitFarmActive,
		masteryFarmActive = State.masteryFarmActive,
		playerAttackEnabled = State.playerAttackEnabled,
		weaponAttackEnabled = State.weaponAttackEnabled,
		aimbotActive = State.aimbotActive,
		stickToPlayerActive = State.stickToPlayerActive
	}

	if State.isQuestFarming then stopQuestFarm() end
	if State.isMaterialFarming then stopMaterialsFarm() end
	if State.isAutoRaiding then stopAutoRaid() end
	stopAllMobHoverModes(nil)
	if State.isFrozen then State.isFrozen = false unfreezePlayer() end
	stopStickToPlayer()
	stopAimbot()
	suppressSave = false

	PvpState.active = true
	PvpState.target = attackerPlayer
	PvpState.lastHitTime = tick()
	setNoclip(true)
	State.playerAttackEnabled = true
	showNotification(T("notifPvp"), T("notifPvpAtk") .. attackerPlayer.DisplayName)

	local lastM1 = 0
	Connections.pvpLoop = RunService.Heartbeat:Connect(function()
		if not State.autoPvpEnabled then exitPvpDefense() return end
		local att = PvpState.target
		local attChar = att and att.Parent and att.Character
		local attRoot = attChar and attChar:FindFirstChild("HumanoidRootPart")
		local attHum = attChar and attChar:FindFirstChild("Humanoid")
		local myChar = player.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		local myHead = myChar and myChar:FindFirstChild("Head")
		local myHum = myChar and myChar:FindFirstChild("Humanoid")
		if not (attRoot and attHum and attHum.Health > 0 and myRoot and myHum and myHum.Health > 0) then
			exitPvpDefense()
			return
		end
		local dist = (myRoot.Position - attRoot.Position).Magnitude
		if dist > 450 and (tick() - PvpState.lastHitTime) > 3 then
			exitPvpDefense()
			return
		end

		local stickPos = (attRoot.CFrame * CFrame.new(0, 0, 3)).Position
		myRoot.CFrame = CFrame.lookAt(stickPos, attRoot.Position)
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero

		pcall(function() UserGameSettings.RotationType = Enum.RotationType.CameraRelative end)
		local cam = Workspace.CurrentCamera
		if cam and myHead then
			cam.CFrame = CFrame.lookAt(myHead.Position - (attRoot.Position - myHead.Position).Unit * 6 + Vector3.new(0, 1.5, 0), attRoot.Position)
			local vpPos, onScreen = cam:WorldToViewportPoint(attRoot.Position)
			if onScreen and tick() - State.lastScriptAimMouse >= 0.12 then
				State.lastScriptAimMouse = tick()
				moveScriptMouseTo(vpPos.X, vpPos.Y)
			end
		end

		local sword = equipCategory("Sword")
		if tick() - lastM1 >= 0.1 then
			lastM1 = tick()
			attackTarget(attChar)
		end

		if sword and not State.isPressingSkill and (tick() - State.lastEquipTime >= 0.2) and (tick() - State.lastSkillCast >= 0.55) then
			local nextKey = (PvpState.lastSkillKey == "Z") and "X" or "Z"
			if isSkillOnCooldown(sword, nextKey) and not isSkillOnCooldown(sword, PvpState.lastSkillKey) then
				nextKey = PvpState.lastSkillKey
			end
			PvpState.lastSkillKey = nextKey
			State.lastSkillCast = tick()
			State.isPressingSkill = true
			task.spawn(function() pcall(sendSkillKey, nextKey) State.isPressingSkill = false end)
		end
	end)
end

local function hookCharacterForPvp(char)
	if not char then return end
	local hum = char:WaitForChild("Humanoid", 10)
	if not hum then return end
	local lastHp = hum.Health
	hum.HealthChanged:Connect(function(newHp)
		if newHp < lastHp and State.autoPvpEnabled then
			local attacker = nil
			local creator = hum:FindFirstChild("creator")
			if creator and creator:IsA("ObjectValue") and creator.Value and creator.Value:IsA("Player") and creator.Value ~= player and not isFriendPlayer(creator.Value) then
				attacker = creator.Value
			end
			if not attacker then
				local nearPlr = getNearestEnemyPlayerObj(200)
				attacker = nearPlr
			end
			if attacker then
				enterPvpDefense(attacker)
			end
		end
		lastHp = newHp
	end)
end
if player.Character then task.spawn(hookCharacterForPvp, player.Character) end
player.CharacterAdded:Connect(hookCharacterForPvp)

-- === UI ===
local function createToggleSwitch(parent, label, initialEnabled, onToggle)
	local sw = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,0), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, parent)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, sw)
	mk("TextLabel", {Text=label, Size=UDim2.new(1,-90,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21, TextXAlignment=Enum.TextXAlignment.Left}, sw)
	local bg = mk("Frame", {Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-67.5,0.5,-15), BackgroundColor3=Color3.fromRGB(80,80,90), BorderSizePixel=0}, sw)
	mk("UICorner", {CornerRadius=UDim.new(0,15)}, bg)
	local knob = mk("Frame", {Size=UDim2.new(0,24,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, bg)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, knob)
	local isEnabled = initialEnabled
	local function upd()
		bg.BackgroundColor3 = isEnabled and Color3.fromRGB(50,100,255) or Color3.fromRGB(80,80,90)
		knob.BackgroundColor3 = isEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
		knob.Position = isEnabled and UDim2.new(1,-27,0.5,-12) or UDim2.new(0,3,0.5,-12)
	end
	upd()
	sw.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			isEnabled = not isEnabled upd()
			onToggle(isEnabled, function(fs) isEnabled = fs upd() end)
			saveConfig()
		end
	end)
	return sw, function(s) isEnabled = s upd() end
end

local function createCategorySelector(parent, titleText, initialCat, yPos, onSelect)
	mk("TextLabel", {Text=titleText, Size=UDim2.new(1,-15,0,30), Position=UDim2.new(0,7.5,0,yPos), BackgroundTransparency=1, TextColor3=Color3.fromRGB(190,190,240), Font=Enum.Font.GothamBold, TextSize=18, TextXAlignment=Enum.TextXAlignment.Left}, parent)
	local row = mk("Frame", {Size=UDim2.new(1,-15,0,42), Position=UDim2.new(0,7.5,0,yPos+33), BackgroundTransparency=1}, parent)
	mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,7.5)}, row)
	local btns = {}
	local function ref(sel)
		for c, b in pairs(btns) do
			b.BackgroundColor3 = (c==sel) and Color3.fromRGB(50,100,255) or Color3.fromRGB(55,55,72)
			b.TextColor3 = (c==sel) and Color3.fromRGB(255,255,255) or Color3.fromRGB(210,210,230)
		end
	end
	for _, cat in ipairs(WEAPON_CATEGORIES) do
		local b = mk("TextButton", {Text=cat, Size=UDim2.new(0.25,-6,1,0), Font=Enum.Font.GothamSemibold, TextSize=18}, row)
		mk("UICorner", {CornerRadius=UDim.new(0,7.5)}, b)
		btns[cat] = b
		b.MouseButton1Click:Connect(function() ref(cat) onSelect(cat) saveConfig() end)
	end
	ref(initialCat)
	return yPos + 82.5
end

local function createPercentSlider(parent, titleText, minV, maxV, initV, yPos, onChanged)
	local c = mk("Frame", {Size=UDim2.new(1,-15,0,78), Position=UDim2.new(0,7.5,0,yPos), BackgroundColor3=Color3.fromRGB(48,48,64), BorderSizePixel=0}, parent)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, c)
	local lbl = mk("TextLabel", {Text=string.format("%s %d%%", titleText, initV), Size=UDim2.new(1,-24,0,30), Position=UDim2.new(0,12,0,4.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(235,235,255), Font=Enum.Font.GothamSemibold, TextSize=19.5, TextXAlignment=Enum.TextXAlignment.Left}, c)
	local mBtn = mk("TextButton", {Text="-", Size=UDim2.new(0,39,0,33), Position=UDim2.new(0,12,0,37.5), BackgroundColor3=Color3.fromRGB(70,70,95), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=21}, c)
	mk("UICorner", {CornerRadius=UDim.new(0,6)}, mBtn)
	local pBtn = mk("TextButton", {Text="+", Size=UDim2.new(0,39,0,33), Position=UDim2.new(1,-51,0,37.5), BackgroundColor3=Color3.fromRGB(70,70,95), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=21}, c)
	mk("UICorner", {CornerRadius=UDim.new(0,6)}, pBtn)
	local track = mk("Frame", {Size=UDim2.new(1,-117,0,15), Position=UDim2.new(0,58.5,0,46.5), BackgroundColor3=Color3.fromRGB(80,80,100), BorderSizePixel=0}, c)
	mk("UICorner", {CornerRadius=UDim.new(0,7.5)}, track)
	local fill = mk("Frame", {Size=UDim2.new(0.5,0,1,0), BackgroundColor3=Color3.fromRGB(50,100,255), BorderSizePixel=0}, track)
	mk("UICorner", {CornerRadius=UDim.new(0,7.5)}, fill)
	local knob = mk("Frame", {Size=UDim2.new(0,21,0,27), AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, track)
	mk("UICorner", {CornerRadius=UDim.new(0,10.5)}, knob)
	local val = initV
	local function setV(nv, silent)
		val = math.clamp(math.floor(nv+0.5), minV, maxV)
		local r = (val-minV)/(maxV-minV)
		fill.Size = UDim2.new(r,0,1,0) knob.Position = UDim2.new(r,0,0.5,0)
		lbl.Text = string.format("%s %d%%", titleText, val)
		if not silent then onChanged(val) saveConfig() end
	end
	setV(initV, true)
	mBtn.MouseButton1Click:Connect(function() setV(val-5, false) end)
	pBtn.MouseButton1Click:Connect(function() setV(val+5, false) end)
	local drag = false
	local function updX(px) setV(minV + math.clamp((px - track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)*(maxV-minV), false) end
	track.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true updX(i.Position.X) end end)
	local c1 = UserInputService.InputChanged:Connect(function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then updX(i.Position.X) end end)
	local c2 = UserInputService.InputEnded:Connect(function(i) if drag and i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
	c.Destroying:Connect(function() c1:Disconnect() c2:Disconnect() end)
	return yPos + 85.5
end

local function formatSkillsText()
	local t = {}
	for _, k in ipairs(SKILL_ORDER) do if State.selectedSkills[k] then table.insert(t, k) end end
	return T("selectSkillsBtn") .. ": " .. (#t>0 and table.concat(t, ", ") or T("skillsNone"))
end

local function createSkillWindow()
	if UIRefs.skillWindow then UIRefs.skillWindow:Destroy() UIRefs.skillWindow = nil return end
	local gui = mk("ScreenGui", {Name="SkillSelector", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, player:WaitForChild("PlayerGui"))
	UIRefs.skillWindow = gui
	local f = mk("Frame", {Size=UDim2.new(0,330,0,405), Position=UDim2.new(0.5,-165,0.5,-202.5), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Active=true, Draggable=true}, gui)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, f)
	mk("TextLabel", {Text=T("skillWindowTitle"), Size=UDim2.new(1,-52.5,0,45), Position=UDim2.new(0,15,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamBold, TextSize=19.5, TextXAlignment=Enum.TextXAlignment.Left}, f)
	local xBtn = mk("TextButton", {Text="X", Size=UDim2.new(0,36,0,36), Position=UDim2.new(1,-42,0,4.5), BackgroundColor3=Color3.fromRGB(160,50,60), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=18}, f)
	mk("UICorner", {CornerRadius=UDim.new(0,7.5)}, xBtn)
	xBtn.MouseButton1Click:Connect(function() gui:Destroy() UIRefs.skillWindow=nil end)
	local y = 52.5
	for _, kn in ipairs(SKILL_ORDER) do
		local sw = createToggleSwitch(f, string.format(T("skillToggleFmt"), kn), State.selectedSkills[kn], function(en)
			State.selectedSkills[kn] = en
			if UIRefs.skillBtn and UIRefs.skillBtn.Parent then UIRefs.skillBtn.Text = formatSkillsText() end
		end)
		sw.Position = UDim2.new(0,7.5,0,y) y += 52.5
	end
	local dBtn = mk("TextButton", {Text=T("doneBtn"), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,1,-52.5), BackgroundColor3=Color3.fromRGB(50,100,255), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=19.5}, f)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, dBtn)
	dBtn.MouseButton1Click:Connect(function() gui:Destroy() UIRefs.skillWindow=nil end)
end

local function createMaterialWindow()
	if UIRefs.materialWindow then UIRefs.materialWindow:Destroy() UIRefs.materialWindow = nil return end
	local mw = mk("ScreenGui", {Name="MaterialSelector", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, player:WaitForChild("PlayerGui"))
	UIRefs.materialWindow = mw
	local f = mk("Frame", {Size=UDim2.new(0,300,0,399), Position=UDim2.new(0.5,-150,0.5,-199.5), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Active=true, Draggable=true}, mw)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, f)
	mk("TextLabel", {Text=T("materialWindowTitle"), Size=UDim2.new(1,0,0,45), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamBold, TextSize=19.5}, f)
	local scr = mk("ScrollingFrame", {Size=UDim2.new(1,-15,1,-52.5), Position=UDim2.new(0,7.5,0,45), CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=6, BackgroundTransparency=1}, f)
	local y = 0
	for mn, _ in pairs(MATERIALS) do
		local b = mk("TextButton", {Text=mn, Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(60,60,80), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=19.5}, scr)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
		b.MouseButton1Click:Connect(function()
			State.selectedMaterialType = mn
			saveConfig()
			if UIRefs.materialBtn and UIRefs.materialBtn.Parent then
				UIRefs.materialBtn.Text = mn
			end
			mw:Destroy()
			UIRefs.materialWindow = nil
		end)
		y += 52.5
	end
	scr.CanvasSize = UDim2.new(0,0,0,y)
end

local function initRadar()
	if _G.PidromaniaRadarConn then _G.PidromaniaRadarConn:Disconnect() _G.PidromaniaRadarConn = nil end
	local pGui = player:WaitForChild("PlayerGui")
	for _, v in ipairs(pGui:GetChildren()) do if v.Name == "PidromaniaRadar" then v:Destroy() end end
	local rGui = mk("ScreenGui", {Name="PidromaniaRadar", ResetOnSpawn=false, IgnoreGuiInset=true, Enabled=false}, pGui)
	local clearPill = mk("Frame", {Size=UDim2.new(0,220,0,28), Position=UDim2.new(0.5,-110,0,44), BackgroundColor3=Color3.fromRGB(20,24,28), BackgroundTransparency=0.25, BorderSizePixel=0}, rGui)
	mk("UICorner", {CornerRadius=UDim.new(1,0)}, clearPill)
	mk("UIStroke", {Thickness=1.5, Color=Color3.fromRGB(70,190,110)}, clearPill)
	UIRefs.radarClearLbl = mk("TextLabel", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Font=Enum.Font.GothamSemibold, TextSize=13, TextColor3=Color3.fromRGB(160,255,180), Text=T("radarClear")}, clearPill)

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.IgnoreWater = true
	local function hasLOS(origin, tPos, tChar)
		local ign = {}
		if player.Character then table.insert(ign, player.Character) end
		for _ = 1, 5 do
			rayParams.FilterDescendantsInstances = ign
			local res = Workspace:Raycast(origin, tPos - origin, rayParams)
			if not res then return true end
			local h = res.Instance
			if h:IsDescendantOf(tChar) then return true end
			if h.Transparency >= 0.85 or not h.CanCollide then table.insert(ign, h) else return false end
		end
		return false
	end

	local inds = {}
	local function getInd(plr)
		if inds[plr] then return inds[plr] end
		local holder = mk("Frame", {Name="Ind_"..plr.Name, Size=UDim2.new(0,54,0,54), AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=Color3.fromRGB(25,25,32), BorderSizePixel=0, Visible=false}, rGui)
		mk("UICorner", {CornerRadius=UDim.new(1,0)}, holder)
		local stroke = mk("UIStroke", {Thickness=2.5, Color=Color3.fromRGB(240,65,65)}, holder)
		local avatar = mk("ImageLabel", {Size=UDim2.new(1,-4,1,-4), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundTransparency=1, Image=string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", plr.UserId)}, holder)
		mk("UICorner", {CornerRadius=UDim.new(1,0)}, avatar)
		local spin = mk("Frame", {Size=UDim2.new(0,92,0,92), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundTransparency=1}, holder)
		local arrow = mk("TextLabel", {Text="▲", Size=UDim2.new(0,28,0,28), Position=UDim2.new(0.5,0,0,2), AnchorPoint=Vector2.new(0.5,0.5), BackgroundTransparency=1, Font=Enum.Font.GothamBold, TextSize=24, TextColor3=Color3.fromRGB(255,70,70), TextStrokeTransparency=0.2}, spin)
		local infoBg = mk("Frame", {Size=UDim2.new(0,112,0,18), Position=UDim2.new(0.5,0,1,15), AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=Color3.fromRGB(15,15,22), BackgroundTransparency=0.25, BorderSizePixel=0}, holder)
		mk("UICorner", {CornerRadius=UDim.new(1,0)}, infoBg)
		local infoLbl = mk("TextLabel", {Size=UDim2.new(1,-8,1,0), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundTransparency=1, Font=Enum.Font.GothamBold, TextSize=11, TextColor3=Color3.fromRGB(255,215,215), TextTruncate=Enum.TextTruncate.AtEnd}, infoBg)
		inds[plr] = {holder=holder, stroke=stroke, avatar=avatar, spin=spin, arrow=arrow, infoBg=infoBg, info=infoLbl}
		return inds[plr]
	end
	Players.PlayerRemoving:Connect(function(plr) if inds[plr] then inds[plr].holder:Destroy() inds[plr]=nil end end)

	local function setAlpha(ind, a)
		ind.holder.BackgroundTransparency = a ind.stroke.Transparency = a ind.avatar.ImageTransparency = a
		ind.arrow.TextTransparency = a ind.arrow.TextStrokeTransparency = math.clamp(a+0.2,0,1)
		ind.infoBg.BackgroundTransparency = math.clamp(a+0.25,0,1) ind.info.TextTransparency = a
	end

	_G.PidromaniaRadarConn = RunService.RenderStepped:Connect(function()
		if not rGui.Parent then if _G.PidromaniaRadarConn then _G.PidromaniaRadarConn:Disconnect() _G.PidromaniaRadarConn=nil end return end
		local farming = isAnyFarmActive()
		rGui.Enabled = farming
		if not farming then return end

		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local cam = Workspace.CurrentCamera
		if not (hrp and cam) then for _, i in pairs(inds) do i.holder.Visible=false end clearPill.Visible=true return end
		local vp = cam.ViewportSize
		local cx, cy = vp.X*0.5, vp.Y*0.5
		local padX, padY = 52, 72
		local halfW, halfH = math.max(cx-padX, 80), math.max(cy-padY, 80)
		local anyVis = false

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player then
				local pc = plr.Character
				local pr = pc and pc:FindFirstChild("HumanoidRootPart")
				local ph = pc and pc:FindFirstChild("Head")
				local phum = pc and pc:FindFirstChild("Humanoid")
				local dist = pr and (hrp.Position - pr.Position).Magnitude or math.huge
				if pr and phum and phum.Health > 0 and dist <= 1000 then
					anyVis = true
					local ind = getInd(plr)
					ind.holder.Visible = true
					local fr = isFriendPlayer(plr)
					ind.stroke.Color = fr and Color3.fromRGB(65,220,115) or Color3.fromRGB(240,65,65)
					ind.arrow.TextColor3 = fr and Color3.fromRGB(80,240,130) or Color3.fromRGB(255,70,70)
					ind.info.TextColor3 = fr and Color3.fromRGB(185,255,205) or Color3.fromRGB(255,215,215)
					ind.info.Text = string.format("%s [%d]", plr.DisplayName, math.floor(dist))

					local rSP = cam:WorldToViewportPoint(pr.Position)
					local hSP = cam:WorldToViewportPoint((ph and ph.Position) or (pr.Position + Vector3.new(0,2,0)))
					if rSP.Z > 0 and rSP.X >= padX and rSP.X <= vp.X-padX and rSP.Y >= padY and rSP.Y <= vp.Y-padY then
						local px = math.clamp(hSP.X, padX, vp.X-padX)
						local py = math.clamp(hSP.Y-48, 48, vp.Y-padY)
						ind.holder.Position = UDim2.fromOffset(px, py)
						local av = Vector2.new(rSP.X-px, rSP.Y-py)
						if av.Magnitude < 1 then av = Vector2.new(0,1) end
						ind.spin.Rotation = math.deg(math.atan2(av.Y, av.X)) + 90
						setAlpha(ind, hasLOS(cam.CFrame.Position, pr.Position, pc) and 0.7 or 0)
					else
						setAlpha(ind, 0)
						local dx, dy
						if rSP.Z > 0 then dx, dy = rSP.X-cx, rSP.Y-cy
						else local lv = cam.CFrame:VectorToObjectSpace(pr.Position - cam.CFrame.Position) dx, dy = lv.X, math.max(lv.Z, 0.001) end
						if math.abs(dx) < 0.001 and math.abs(dy) < 0.001 then dy = 1 end
						local sc = math.min(halfW/math.max(math.abs(dx),0.0001), halfH/math.max(math.abs(dy),0.0001))
						ind.holder.Position = UDim2.fromOffset(cx+dx*sc, cy+dy*sc)
						ind.spin.Rotation = math.deg(math.atan2(dy, dx)) + 90
					end
				elseif inds[plr] then inds[plr].holder.Visible = false end
			end
		end
		clearPill.Visible = not anyVis
	end)
end

local function applyPendingToggles()
	if pendingToggles.isFrozen then State.isFrozen = true freezePlayer() end
	if pendingToggles.bringMobsEnabled then startBringMobs() end
	if pendingToggles.aimbotActive then startAimbot() end
	if pendingToggles.stickToPlayerActive then startStickToPlayer() end
	if pendingToggles.isQuestFarming then startQuestFarm() end
	if pendingToggles.isMaterialFarming and State.selectedMaterialType then startMaterialsFarm(State.selectedMaterialType) end
	if pendingToggles.isAutoRaiding then startAutoRaid() end
	if pendingToggles.masteryFarmActive then startMasteryFarm()
	elseif pendingToggles.mobFarmAboveActive then startMobFarmAbove()
	elseif pendingToggles.mobFarmBelowActive then startMobFarmBelow()
	elseif pendingToggles.fruitFarmActive then startFruitFarm() end
	table.clear(pendingToggles)
end

local function rebuildGUI(initialTab)
	if UIRefs.screenGuiMain then UIRefs.screenGuiMain:Destroy() end
	local pGui = player:WaitForChild("PlayerGui")
	for _, v in ipairs(pGui:GetChildren()) do if v.Name == "PidromaniaHub" then v:Destroy() end end

	local sg = mk("ScreenGui", {Name="PidromaniaHub", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, pGui)
	UIRefs.screenGuiMain = sg
	local mf = mk("Frame", {Size=UDim2.new(0,1200,0,750), Position=UDim2.new(0.5,-600,0.5,-375), BackgroundColor3=Color3.fromRGB(20,20,25), BorderSizePixel=0, Active=true}, sg)
	UIRefs.mainFrame = mf
	mk("UICorner", {CornerRadius=UDim.new(0,15)}, mf)

	local minF = mk("Frame", {Size=UDim2.new(0,150,0,45), Position=UDim2.new(0,10,0,10), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Visible=false, Active=true, Draggable=true}, sg)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, minF)
	mk("TextLabel", {Text=T("minimizedTitle"), Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamBold, TextSize=18}, minF)
	minF.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then mf.Visible=true minF.Visible=false end end)

	local hdr = mk("Frame", {Size=UDim2.new(1,0,0,52.5), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Active=true}, mf)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, hdr)
	local ts = TextService:GetTextSize(T("hubTitle"), 21, Enum.Font.GothamBold, Vector2.new(math.huge,math.huge))
	local ttl = mk("TextLabel", {Text=T("hubTitle"), Font=Enum.Font.GothamBold, TextSize=21, BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Size=UDim2.new(0,ts.X*1.1,0,30), Position=UDim2.new(0,5,0,10.5)}, hdr)
	local ats = TextService:GetTextSize(T("byAuthor"), 18, Enum.Font.GothamSemibold, Vector2.new(math.huge,math.huge))
	mk("TextLabel", {Text=T("byAuthor"), Font=Enum.Font.GothamSemibold, TextSize=18, BackgroundTransparency=1, TextColor3=Color3.fromRGB(150,150,180), Size=UDim2.new(0,ats.X*1.1,0,30), Position=UDim2.new(0,ttl.Position.X.Offset+ttl.Size.X.Offset-15,0,10.5)}, hdr)
	local minBtn = mk("TextButton", {Text="--", Size=UDim2.new(0,37.5,0,37.5), Position=UDim2.new(1,-45,0,7.5), BackgroundColor3=Color3.fromRGB(60,60,70), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=21}, hdr)

	local draggingHub, dragStart, startPos = false, nil, nil
	hdr.InputBegan:Connect(function(inp)
		if (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) and inp.Position.X < minBtn.AbsolutePosition.X then
			draggingHub = true
			dragStart = inp.Position
			startPos = mf.Position
		end
	end)
	local dConn1 = UserInputService.InputChanged:Connect(function(inp)
		if draggingHub and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local delta = inp.Position - dragStart
			mf.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	local dConn2 = UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			draggingHub = false
		end
	end)
	sg.Destroying:Connect(function() dConn1:Disconnect() dConn2:Disconnect() end)
	minBtn.MouseButton1Click:Connect(function() draggingHub=false mf.Visible=false minF.Visible=true end)

	local lp = mk("Frame", {Size=UDim2.new(0,300,1,-52.5), Position=UDim2.new(0,0,0,52.5), BackgroundColor3=Color3.fromRGB(25,25,30), BorderSizePixel=0}, mf)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, lp)
	local rp = mk("Frame", {Size=UDim2.new(1,-315,1,-52.5), Position=UDim2.new(0,315,0,52.5), BackgroundColor3=Color3.fromRGB(30,30,35), BorderSizePixel=0}, mf)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, rp)
	local cc = mk("ScrollingFrame", {Size=UDim2.new(1,-15,1,-15), Position=UDim2.new(0,7.5,0,7.5), CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=6, BackgroundTransparency=1}, rp)

	local menuItems = {}
	local function addMenu(name, icon)
		local b = mk("TextButton", {Name=name, Text="  "..icon.."  "..name, Size=UDim2.new(1,-15,0,52.5), Position=UDim2.new(0,7.5,0,(#menuItems*57)+7.5), BackgroundColor3=Color3.fromRGB(50,50,60), TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamSemibold, TextSize=21}, lp)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
		table.insert(menuItems, b)
		return b
	end
	local function clr()
		for _, c in ipairs(cc:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
		cc.CanvasSize=UDim2.new(0,0,0,0)
		UIRefs.skillBtn=nil
		UIRefs.materialBtn=nil
		UIRefs.toggleUpdaters={}
	end

	local function showFloors()
		clr()
		mk("TextLabel", {Text=T("selectFloor"), Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		for i, d in ipairs(FLOORS) do
			local fn, seaKey, pid = unpack(d)
			local b = mk("TextButton", {Text=string.format(T("floorFmt"), fn, T(seaKey)), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,45+(i-1)*52.5), BackgroundColor3=Color3.fromRGB(60,60,80), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
			mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
			b.MouseButton1Click:Connect(function() flyTo(Vector3.new(0,100,0), function() pcall(function() TeleportService:Teleport(pid, player) end) end) end)
		end
		cc.CanvasSize = UDim2.new(0,0,0,#FLOORS*52.5+60)
	end

	local function showFarm()
		clr()
		local y = 0
		mk("TextLabel", {Text=T("farm")..":", Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc) y+=45

		local mRow = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, mRow)
		mk("TextLabel", {Text=T("materialFarmToggle"), Size=UDim2.new(0,210,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21, TextXAlignment=Enum.TextXAlignment.Left}, mRow)
		local mb = mk("TextButton", {Text=State.selectedMaterialType or T("selectMaterialBtn"), Size=UDim2.new(1,-310,0,34), Position=UDim2.new(0,230,0.5,-17), BackgroundColor3=Color3.fromRGB(78,84,112), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=18, TextTruncate=Enum.TextTruncate.AtEnd}, mRow)
		mk("UICorner", {CornerRadius=UDim.new(0,7)}, mb)
		UIRefs.materialBtn = mb
		mb.MouseButton1Click:Connect(createMaterialWindow)

		local mBg = mk("Frame", {Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-67.5,0.5,-15), BackgroundColor3=Color3.fromRGB(80,80,90), BorderSizePixel=0}, mRow)
		mk("UICorner", {CornerRadius=UDim.new(0,15)}, mBg)
		local mKnob = mk("Frame", {Size=UDim2.new(0,24,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, mBg)
		mk("UICorner", {CornerRadius=UDim.new(0,12)}, mKnob)
		local mEn = State.isMaterialFarming
		local function mUpd()
			mBg.BackgroundColor3 = mEn and Color3.fromRGB(50,100,255) or Color3.fromRGB(80,80,90)
			mKnob.BackgroundColor3 = mEn and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
			mKnob.Position = mEn and UDim2.new(1,-27,0.5,-12) or UDim2.new(0,3,0.5,-12)
		end
		mUpd()
		mRow.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 then
				local mx = inp.Position.X
				if mx >= mb.AbsolutePosition.X and mx <= mb.AbsolutePosition.X + mb.AbsoluteSize.X then
					return
				end
				mEn = not mEn mUpd()
				if mEn then
					if not State.selectedMaterialType then
						showNotification(T("notifError"), T("noMaterialSelected"))
						mEn = false mUpd()
					else
						startMaterialsFarm(State.selectedMaterialType)
					end
				else
					stopMaterialsFarm()
				end
				saveConfig()
			end
		end)
		y+=52.5

		local qSw = createToggleSwitch(cc, T("questFarmToggle"), State.isQuestFarming, function(en) if en then startQuestFarm() else stopQuestFarm() end end) qSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local rSw, rUpd = createToggleSwitch(cc, T("autoRaidToggle"), State.isAutoRaiding, function(en) if en then startAutoRaid() else stopAutoRaid() end end) rSw.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.autoRaid=rUpd y+=52.5
		local bmSw = createToggleSwitch(cc, T("bringMobsToggle"), State.bringMobsEnabled, function(en) if en then startBringMobs() else stopBringMobs() end end) bmSw.Position=UDim2.new(0,7.5,0,y) y+=60

		y = createCategorySelector(cc, T("masteryTargetTitle"), State.masteryTarget, y, function(c) State.masteryTarget=c end)
		y = createPercentSlider(cc, T("hpDrainTitle"), 50, 90, State.hpDrainPercent, y, function(v) State.hpDrainPercent=v end)
		local s4, u4 = createToggleSwitch(cc, T("masteryFarmToggle"), State.masteryFarmActive, function(en) if en then startMasteryFarm() else stopMasteryFarm() end end) s4.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.masteryFarm=u4 y+=52.5
		cc.CanvasSize = UDim2.new(0,0,0,y+15)
	end

	local function showLocations()
		clr()
		mk("TextLabel", {Text=T("selectLocation"), Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		local subBtn = mk("TextButton", {Text=T("submergeBtn"), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,45), BackgroundColor3=Color3.fromRGB(45,110,165), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, subBtn)
		subBtn.MouseButton1Click:Connect(function()
			task.spawn(function() enterSubmergedIsland() end)
		end)
		cc.CanvasSize = UDim2.new(0,0,0,105)
	end

	local function showConvenience()
		clr()
		local y = 7.5
		y = createCategorySelector(cc, T("mainWeaponTitle"), State.mainWeapon, y, function(c) State.mainWeapon = c end)
		local sb = mk("TextButton", {Text=formatSkillsText(), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(70,70,95), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, sb) sb.MouseButton1Click:Connect(createSkillWindow) UIRefs.skillBtn=sb y+=52.5
		local ib = mk("TextButton", {Text=string.format(T("inputMethodFmt"), State.inputMethod), Size=UDim2.new(1,-15,0,42), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(58,66,88), TextColor3=Color3.fromRGB(220,235,255), Font=Enum.Font.GothamSemibold, TextSize=19.5}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, ib) ib.MouseButton1Click:Connect(function() State.inputMethod=(State.inputMethod=="Keypress") and "VIM" or "Keypress" ib.Text=string.format(T("inputMethodFmt"), State.inputMethod) saveConfig() end) y+=51
		local wSw = createToggleSwitch(cc, T("weaponAttackToggle"), State.weaponAttackEnabled, function(en) State.weaponAttackEnabled=en end) wSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local s1, u1 = createToggleSwitch(cc, T("mobFarmAboveToggle"), State.mobFarmAboveActive, function(en) if en then startMobFarmAbove() else stopMobFarmAbove() end end) s1.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.mobFarmAbove=u1 y+=52.5
		local s2, u2 = createToggleSwitch(cc, T("mobFarmBelowToggle"), State.mobFarmBelowActive, function(en) if en then startMobFarmBelow() else stopMobFarmBelow() end end) s2.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.mobFarmBelow=u2 y+=52.5
		local s3, u3 = createToggleSwitch(cc, T("fruitFarmToggle"), State.fruitFarmActive, function(en) if en then startFruitFarm() else stopFruitFarm() end end) s3.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.fruitFarm=u3 y+=60
		local pvpSw = createToggleSwitch(cc, T("autoPvpToggle"), State.autoPvpEnabled, function(en) State.autoPvpEnabled=en if not en and PvpState.active then exitPvpDefense() end end) pvpSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local fSw = createToggleSwitch(cc, T("freezeToggle"), State.isFrozen, function(en) State.isFrozen=en if en then freezePlayer() else unfreezePlayer() end end) fSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local pSw = createToggleSwitch(cc, T("pAtkToggle"), State.playerAttackEnabled, function(en) State.playerAttackEnabled=en end) pSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local aSw = createToggleSwitch(cc, T("aimToggle"), State.aimbotActive, function(en) if en then startAimbot() else stopAimbot() end end) aSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local stSw = createToggleSwitch(cc, T("stickToggle"), State.stickToPlayerActive, function(en) if en then startStickToPlayer() else stopStickToPlayer() end end) stSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		cc.CanvasSize = UDim2.new(0,0,0,y+22.5)
	end

	local function showSettings()
		clr()
		local y = 0
		mk("TextLabel", {Text=T("settingsTitle"), Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		y += 45
		mk("TextLabel", {Text=T("languageTitle"), Size=UDim2.new(1,-15,0,30), Position=UDim2.new(0,7.5,0,y), BackgroundTransparency=1, TextColor3=Color3.fromRGB(190,190,240), Font=Enum.Font.GothamBold, TextSize=18, TextXAlignment=Enum.TextXAlignment.Left}, cc)
		y += 35

		local langRow = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundTransparency=1}, cc)
		mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,7.5)}, langRow)
		for _, langInfo in ipairs(LANGUAGES) do
			local isSel = (State.language == langInfo.code)
			local lb = mk("TextButton", {
				Text = langInfo.name,
				Size = UDim2.new(1/#LANGUAGES, -5, 1, 0),
				BackgroundColor3 = isSel and Color3.fromRGB(50,100,255) or Color3.fromRGB(55,55,72),
				TextColor3 = isSel and Color3.fromRGB(255,255,255) or Color3.fromRGB(210,210,230),
				Font = Enum.Font.GothamSemibold,
				TextSize = 19.5
			}, langRow)
			mk("UICorner", {CornerRadius=UDim.new(0,8)}, lb)
			lb.MouseButton1Click:Connect(function()
				if State.language == langInfo.code then return end
				State.language = langInfo.code
				saveConfig()
				if UIRefs.radarClearLbl and UIRefs.radarClearLbl.Parent then
					UIRefs.radarClearLbl.Text = T("radarClear")
				end
				if UIRefs.skillWindow then UIRefs.skillWindow:Destroy() UIRefs.skillWindow = nil end
				if UIRefs.materialWindow then UIRefs.materialWindow:Destroy() UIRefs.materialWindow = nil end
				rebuildGUI("settings")
			end)
		end
		y += 55
		cc.CanvasSize = UDim2.new(0,0,0,y+15)
	end

	local b1 = addMenu(T("floor"), "🌍")
	local b2 = addMenu(T("farm"), "⚔️")
	local b3 = addMenu(T("locations"), "📍")
	local b4 = addMenu(T("tools"), "🛠️")
	local b5 = addMenu(T("settings"), "⚙️")

	local function sel(b) for _, x in ipairs(menuItems) do x.BackgroundColor3=Color3.fromRGB(50,50,60) end b.BackgroundColor3=Color3.fromRGB(70,70,90) end
	b1.MouseButton1Click:Connect(function() sel(b1) showFloors() end)
	b2.MouseButton1Click:Connect(function() sel(b2) showFarm() end)
	b3.MouseButton1Click:Connect(function() sel(b3) showLocations() end)
	b4.MouseButton1Click:Connect(function() sel(b4) showConvenience() end)
	b5.MouseButton1Click:Connect(function() sel(b5) showSettings() end)

	if initialTab == "settings" then
		sel(b5) showSettings()
	else
		sel(b1) showFloors()
	end

	if Connections.guiToggle then Connections.guiToggle:Disconnect() end
	Connections.guiToggle = UserInputService.InputBegan:Connect(function(i, gp)
		if not gp and i.KeyCode == Enum.KeyCode.G then mf.Visible = not mf.Visible minF.Visible = not mf.Visible end
	end)
end

loadConfig()
applyPendingToggles()
initRadar()
rebuildGUI()

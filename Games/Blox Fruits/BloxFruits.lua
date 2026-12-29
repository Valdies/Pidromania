local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TextService = game:GetService("TextService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local player = Players.LocalPlayer

if _G.PidromaniaAntiAfkConn then _G.PidromaniaAntiAfkConn:Disconnect() end
_G.PidromaniaAntiAfkConn = player.Idled:Connect(function()
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end)

function mk(cls, props, parent)
	local o = Instance.new(cls)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local translations = {
	ru = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Море", farm = "Фарм", locations = "Локации", tools = "Инструменты", shop = "Магазин", settings = "Настройки",
		selectFloor = "Выберите море:", floorFmt = "Море %d — %s",
		sea1 = "Первое море", sea2 = "Второе море", sea3 = "Третье море",
		selectLocation = "Выберите локацию:", noLocations = "Нет локаций",
		submergeBtn = "Погрузиться в Подводный мир (Submarine)",
		submergeFlyingBtn = "Летим к Submarine... (нажмите для отмены)",
		mysteriousForceBtn = "Great Tree — Mysterious Force (Триал)",
		mysteriousForceFlyingBtn = "Летим к Mysterious Force... (отмена)",
		locFlyingFmt = "Летим: %s (отмена)",
		flightCancelled = "Полёт отменён",
		freezeToggle = "Фриз игрока на месте", questFarmToggle = "Фарм квестов", secondSeaQuestToggle = "Выполнить квест для перехода во второе море по достижении 700 лвл", materialFarmToggle = "Фарм предметов",
		autoRaidToggle = "Авто Рейды", selectRaidBtn = "Выбрать рейд...", noRaidSelected = "Сначала выберите рейд!",
		raidWindowTitle = "Выберите тему рейда",
		raidFruitToggle = "Брать обычный фрукт из инвентаря (рейд)",
		bonesFarmToggle = "Фарм костей", cakeFarmToggle = "Фарм Cake Prince",
		shopTitle = "Магазин:", fruitRollToggle = "Автокрутка фруктов (Zioles)", bonesRollToggle = "Автокрутка костей", christmasGiftFarmToggle = "CHRISTMAS GIFT FARM", fruitPullToggle = "Притягивание фруктов",
		cakeRemainFmt = "Осталось: %d", cakePortalOpen = "Портал открыт!", cakeBossActive = "Босс на арене!", cakeUnknown = "Осталось: ?",
		bringMobsToggle = "Притягивать мобов (под ноги)",
		selectMaterialBtn = "Выбрать материал...", noMaterialSelected = "Сначала выберите материал!",
		materialWindowTitle = "Выберите материал для фарма", mainWeaponTitle = "Основное оружие:",
		selectSkillsBtn = "Выбрать скиллы", skillsNone = "(нет)", skillWindowTitle = "Скиллы для атаки",
		skillToggleFmt = "Скилл [%s]", doneBtn = "Готово", inputMethodFmt = "Метод стрельбы Gun: %s",
		farmSkillsToggle = "Скилловать при фарме",
		weaponAttackToggle = "Атака M1 (Melee/Sword/Fruit)", mobFarmAboveToggle = "Фарм мобов (+15Y)",
		mobFarmBelowToggle = "Фарм мобов (-15Y)", fruitFarmToggle = "Фарм фруктом (+15Y)",
		masteryTargetTitle = "Mastery Farm — что качать:", hpDrainTitle = "Снос ХП осн. оружием:",
		masteryFarmToggle = "Mastery Farm",
		fishFarmToggle = "Авто Рыбалка",
		fishWait = "Ожидание", fishApproachWater = "Подойдите к воде", fishNoRod = "Удочка не найдена!",
		fishCasting = "Заброс...", fishWaitingBite = "Жду клёв...", fishHooking = "Подсечка!",
		fishReeling = "Вытаскивание...", fishClosing = "Закрытие улова...",
		fishStart = "Авто рыбалка запущена", fishStop = "Авто рыбалка остановлена",
		autoPvpToggle = "Авто PvP (защита при атаке)",
		pAtkToggle = "Атака игроков", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Настройки:", languageTitle = "Язык интерфейса:",
		alwaysRadarToggle = "Всегда показывать радар",
		autoHakiToggle = "Всегда включать Haki",
		radarClearFmt = "Радар %d st: чисто",
		notifSystem = "Система", notifError = "Ошибка", notifSubmarine = "Submarine",
		notifSubFlying = "Летим к Submarine Worker...", notifSubArrived = "Вы в Подводном мире!",
		notifMastery = "Mastery", notifNoFruit = "Фрукт не найден!", notifMasteryStop = "Mastery Farm остановлен",
		notifQuest = "Квест", notifQuestStart = "Фарм квестов начат", notifQuestStop = "Фарм квестов остановлен",
		notifNoLevel = "Уровень не найден, ждём...", notifNoQuest = "Нет квеста для ур. ",
		notifQuestRetry1 = "Не взят ", notifQuestRetry2 = " — повтор...",
		notifMatStart = "Фарм материалов начат", notifMatStop = "Фарм материалов остановлен",
		notifBonesStart = "Фарм костей запущен", notifBonesStop = "Фарм Bones остановлен",
		notifBonesRoll = "Death King: Random Surprise!", notifEssence = "Hallow Essence! Спавн Soul Reaper...",
		notifCakeStart = "Фарм Cake Prince / Dough King начат", notifCakeStop = "Фарм Cake Prince остановлен",
		notifCakePortal = "Портал открыт! Летим к боссу...",
		notifRaidStart = "Авто Рейды запущены", notifRaidStop = "Авто Рейды остановлены",
		notifRaid = "Рейд", notifRaidDone = "Рейд закончился!",
		notifRaidBuy = "Покупка чипа: ", notifRaidNoChip = "Не удалось получить чип (кд/нет фруктов)!",
		notifRaidLaunch = "Запускаем рейд...", notifRaidWaitTp = "Рейд запущен, ждём телепорт...",
		notifIslandCleared = " остров очищен", notifFlyingIsland = "Летим на остров ",
		notifPvp = "PvP Защита", notifPvpEnd = "Бой окончен, возврат к задачам", notifPvpAtk = "Атакован игроком: "
	},
	en = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Sea", farm = "Farm", locations = "Locations", tools = "Tools", shop = "Shop", settings = "Settings",
		selectFloor = "Select sea:", floorFmt = "Sea %d — %s",
		sea1 = "First Sea", sea2 = "Second Sea", sea3 = "Third Sea",
		selectLocation = "Select location:", noLocations = "No locations",
		submergeBtn = "Dive to Submerged Island (Submarine)",
		submergeFlyingBtn = "Flying to Submarine... (click to cancel)",
		mysteriousForceBtn = "Great Tree — Mysterious Force (Trial)",
		mysteriousForceFlyingBtn = "Flying to Mysterious Force... (cancel)",
		locFlyingFmt = "Flying: %s (cancel)",
		flightCancelled = "Flight cancelled",
		freezeToggle = "Freeze player in place", questFarmToggle = "Quest Farm", secondSeaQuestToggle = "Complete the Second Sea quest at level 700", materialFarmToggle = "Material Farm",
		autoRaidToggle = "Auto Raid", selectRaidBtn = "Select raid...", noRaidSelected = "Select a raid first!",
		raidWindowTitle = "Select raid theme",
		raidFruitToggle = "Take common fruit from inventory (raid)",
		bonesFarmToggle = "Bones Farm", cakeFarmToggle = "Cake Prince Farm",
		shopTitle = "Shop:", fruitRollToggle = "Auto Fruit Roll (Zioles)", bonesRollToggle = "Auto Bones Roll", christmasGiftFarmToggle = "CHRISTMAS GIFT FARM", fruitPullToggle = "Fruit Attraction",
		cakeRemainFmt = "Left: %d", cakePortalOpen = "Portal open!", cakeBossActive = "Boss spawned!", cakeUnknown = "Left: ?",
		bringMobsToggle = "Bring Mobs (under feet)",
		selectMaterialBtn = "Select material...", noMaterialSelected = "Select a material first!",
		materialWindowTitle = "Select material to farm", mainWeaponTitle = "Main weapon:",
		selectSkillsBtn = "Select skills", skillsNone = "(none)", skillWindowTitle = "Attack skills",
		skillToggleFmt = "Skill [%s]", doneBtn = "Done", inputMethodFmt = "Gun input method: %s",
		farmSkillsToggle = "Use skills when farming",
		weaponAttackToggle = "M1 Attack (Melee/Sword/Fruit)", mobFarmAboveToggle = "Mob Farm (+15Y)",
		mobFarmBelowToggle = "Mob Farm (-15Y)", fruitFarmToggle = "Fruit Farm (+15Y)",
		masteryTargetTitle = "Mastery Farm — target:", hpDrainTitle = "HP drain (main weapon):",
		masteryFarmToggle = "Mastery Farm",
		fishFarmToggle = "Auto Fish",
		fishWait = "Idle", fishApproachWater = "Approach the water", fishNoRod = "Fishing rod not found!",
		fishCasting = "Casting...", fishWaitingBite = "Waiting for bite...", fishHooking = "Hooking!",
		fishReeling = "Reeling...", fishClosing = "Closing catch UI...",
		fishStart = "Auto Fish started", fishStop = "Auto Fish stopped",
		autoPvpToggle = "Auto PvP (defense on attack)",
		pAtkToggle = "Attack players", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Settings:", languageTitle = "Interface language:",
		alwaysRadarToggle = "Always show radar",
		autoHakiToggle = "Always enable Haki",
		radarClearFmt = "Radar %d st: clear",
		notifSystem = "System", notifError = "Error", notifSubmarine = "Submarine",
		notifSubFlying = "Flying to Submarine Worker...", notifSubArrived = "You are in Submerged Island!",
		notifMastery = "Mastery", notifNoFruit = "Fruit not found!", notifMasteryStop = "Mastery Farm stopped",
		notifQuest = "Quest", notifQuestStart = "Quest farm started", notifQuestStop = "Quest farm stopped",
		notifNoLevel = "Level not found, waiting...", notifNoQuest = "No quest for lvl ",
		notifQuestRetry1 = "Failed to take ", notifQuestRetry2 = " — retrying...",
		notifMatStart = "Material farm started", notifMatStop = "Material farm stopped",
		notifBonesStart = "Bones farm started", notifBonesStop = "Bones farm stopped",
		notifBonesRoll = "Death King: Random Surprise!", notifEssence = "Hallow Essence! Spawning Soul Reaper...",
		notifCakeStart = "Cake Prince / Dough King farm started", notifCakeStop = "Cake Prince farm stopped",
		notifCakePortal = "Portal open! Entering boss room...",
		notifRaidStart = "Auto Raid started", notifRaidStop = "Auto Raid stopped",
		notifRaid = "Raid", notifRaidDone = "Raid finished!",
		notifRaidBuy = "Buying chip: ", notifRaidNoChip = "Failed to get raid chip (cooldown/no fruits)!",
		notifRaidLaunch = "Starting raid...", notifRaidWaitTp = "Raid started, waiting for teleport...",
		notifIslandCleared = " island cleared", notifFlyingIsland = "Flying to island ",
		notifPvp = "PvP Defense", notifPvpEnd = "Fight ended, returning to tasks", notifPvpAtk = "Attacked by player: "
	},
	uk = {
		hubTitle = "Pidromania Hub: Blox Fruits", minimizedTitle = "Pidromania Hub", byAuthor = "by @Pidromania",
		floor = "Море", farm = "Фарм", locations = "Локації", tools = "Інструменти", shop = "Shop", settings = "Налаштування",
		selectFloor = "Оберіть море:", floorFmt = "Море %d — %s",
		sea1 = "Перше море", sea2 = "Друге море", sea3 = "Третє море",
		selectLocation = "Оберіть локацію:", noLocations = "Немає локацій",
		submergeBtn = "Зануритися у Підводний світ (Submarine)",
		submergeFlyingBtn = "Летимо до Submarine... (натисніть для скасування)",
		mysteriousForceBtn = "Great Tree — Mysterious Force (Тріал)",
		mysteriousForceFlyingBtn = "Летимо до Mysterious Force... (скасування)",
		locFlyingFmt = "Летимо: %s (скасування)",
		flightCancelled = "Політ скасовано",
		freezeToggle = "Фриз гравця на місці", questFarmToggle = "Фарм квестів", secondSeaQuestToggle = "Виконати квест для переходу до другого моря після 700 рівня", materialFarmToggle = "Фарм предметів",
		autoRaidToggle = "Авто Рейди", selectRaidBtn = "Обрати рейд...", noRaidSelected = "Спочатку оберіть рейд!",
		raidWindowTitle = "Оберіть тему рейду",
		raidFruitToggle = "Брати звичайний фрукт з інвентарю (рейд)",
		bonesFarmToggle = "Фарм костей", cakeFarmToggle = "Фарм Cake Prince",
		shopTitle = "Магазин:", fruitRollToggle = "Автопрокрутка фруктів (Zioles)", bonesRollToggle = "Автопрокрутка кісток", christmasGiftFarmToggle = "CHRISTMAS GIFT FARM", fruitPullToggle = "Притягування фруктів",
		cakeRemainFmt = "Залилось: %d", cakePortalOpen = "Портал відкрито!", cakeBossActive = "Бос на арені!", cakeUnknown = "Залишилось: ?",
		bringMobsToggle = "Притягувати мобів (під ноги)",
		selectMaterialBtn = "Обрати матеріал...", noMaterialSelected = "Спочатку оберіть матеріал!",
		materialWindowTitle = "Оберіть матеріал для фарму", mainWeaponTitle = "Основна зброя:",
		selectSkillsBtn = "Обрати скіли", skillsNone = "(немає)", skillWindowTitle = "Скіли для атаки",
		skillToggleFmt = "Скіл [%s]", doneBtn = "Готово", inputMethodFmt = "Метод стрільби Gun: %s",
		farmSkillsToggle = "Скілувати при фармі",
		weaponAttackToggle = "Атака M1 (Melee/Sword/Fruit)", mobFarmAboveToggle = "Фарм мобів (+15Y)",
		mobFarmBelowToggle = "Фарм мобів (-15Y)", fruitFarmToggle = "Фарм фруктом (+15Y)",
		masteryTargetTitle = "Mastery Farm — що качати:", hpDrainTitle = "Знесення ХП осн. зброєю:",
		masteryFarmToggle = "Mastery Farm",
		fishFarmToggle = "Авто Риболовля",
		fishWait = "Очікування", fishApproachWater = "Підійдіть до води", fishNoRod = "Вудку не знайдено!",
		fishCasting = "Закидання...", fishWaitingBite = "Чекаю клювання...", fishHooking = "Підсікання!",
		fishReeling = "Витягування...", fishClosing = "Закриття улову...",
		fishStart = "Авто риболовлю запущено", fishStop = "Авто риболовлю зупинено",
		autoPvpToggle = "Авто PvP (захист при атаці)",
		pAtkToggle = "Атака гравців", aimToggle = "Aim", stickToggle = "Stick",
		settingsTitle = "Налаштування:", languageTitle = "Мова інтерфейсу:",
		alwaysRadarToggle = "Завжди показувати радар",
		autoHakiToggle = "Завжди вмикати Haki",
		radarClearFmt = "Радар %d st: чисто",
		notifSystem = "Система", notifError = "Помилка", notifSubmarine = "Submarine",
		notifSubFlying = "Летимо до Submarine Worker...", notifSubArrived = "Ви у Підводному світі!",
		notifMastery = "Mastery", notifNoFruit = "Фрукт не знайдено!", notifMasteryStop = "Mastery Farm зупинено",
		notifQuest = "Квест", notifQuestStart = "Фарм квестів розпочато", notifQuestStop = "Фарм квестів зупинено",
		notifNoLevel = "Рівень не знайдено, чекаємо...", notifNoQuest = "Немає квесту для рів. ",
		notifQuestRetry1 = "Не взято ", notifQuestRetry2 = " — повтор...",
		notifMatStart = "Фарм матеріалів розпочато", notifMatStop = "Фарм матеріалів зупинено",
		notifBonesStart = "Фарм кісток запущено", notifBonesStop = "Фарм Bones зупинено",
		notifBonesRoll = "Death King: Random Surprise!", notifEssence = "Hallow Essence! Спавн Soul Reaper...",
		notifCakeStart = "Фарм Cake Prince / Dough King розпочато", notifCakeStop = "Фарм Cake Prince зупинено",
		notifCakePortal = "Портал відкрито! Летимо до боса...",
		notifRaidStart = "Авто Рейди запущено", notifRaidStop = "Авто Рейди зупинено",
		notifRaid = "Рейд", notifRaidDone = "Рейд закінчився!",
		notifRaidBuy = "Купівля чіпа: ", notifRaidNoChip = "Не вдалося отримати чіп (кд/немає фруктів)!",
		notifRaidLaunch = "Запускаємо рейд...", notifRaidWaitTp = "Рейд запущено, чекаємо телепорт...",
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
local RAID_THEMES = {"Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Magma", "Buddha", "Sand"}
local COMMON_FRUITS = {"Rocket-Rocket", "Spin-Spin", "Blade-Blade", "Chop-Chop", "Spring-Spring", "Bomb-Bomb", "Smoke-Smoke", "Spike-Spike"}
local FRIEND_IDS = {8171079849}
local FRIEND_NAMES = {"SaLatik_Hunter"}

local POS = {
	SUBMARINE_WORKER = Vector3.new(-16267.81, 25.59, 1374.85),
	MYSTERIOUS_FORCE = Vector3.new(3034.62, 2281.53, -7325.69),
	HAUNTED_CASTLE = Vector3.new(-9514.86, 164.37, 5786.57),
	HALLOW_ALTAR = Vector3.new(-8933.21, 144.50, 6059.65),
	SOUL_REAPER = Vector3.new(-9518.01, 349.45, 6766.85),
	CAKE_ISLAND = Vector3.new(-1978.75, 38.19, -12025.55),
	CAKE_PORTAL = Vector3.new(-2127.21, 70.38, -12400.53),
	SCIENTIST = Vector3.new(-5008.51, 313.85, -2817.10),
	BOAT_CASTLE = Vector3.new(-5054.56, 332.12, -3178.88)
}

local CUSTOM_LOCATIONS = {
	{ key = "seaCastle",      name = "Sea Castle",      pos = Vector3.new(-5033.79, 314.91, -3133.23) },
	{ key = "tikiOutpost",    name = "Tiki Outpost",    pos = Vector3.new(-16828.00, 58.65, 343.36) },
	{ key = "hauntedCastle",  name = "Haunted Castle",  pos = Vector3.new(-9515.22, 164.37, 5786.65) },
	{ key = "hydraTown",      name = "Hydra Island",    pos = Vector3.new(5169.51, 797.95, 1705.72) },
	{ key = "turtleMansion",  name = "Turtle Mansion",  pos = Vector3.new(-12550.10, 459.88, -7467.50) },
	{ key = "turtleMountain", name = "Turtle Mountain", pos = Vector3.new(-12881.77, 844.76, -10752.95) },
	{ key = "port",           name = "Port",            pos = Vector3.new(-446.12, 108.97, 5934.08) },
	{ key = "peanutLand",     name = "Peanut Land",     pos = Vector3.new(-2010.05, 51.29, -9977.01) },
	{ key = "iceCreamLand",   name = "Ice Cream Land",  pos = Vector3.new(-697.72, 665.66, -11098.71) },
	{ key = "cakeLand",       name = "Cake Land",       pos = Vector3.new(-2204.12, 70.16, -12313.60) },
	{ key = "chocolateLand",  name = "Chocolate Land",  pos = Vector3.new(287.47, 28.70, -12728.77) }
}

local CONFIG_DIR = "@Pidromania"
local CONFIG_FILE = "@Pidromania/BloxFruits_Config.json"
local BRING_RADIUS = 300
local BRING_SPEED = 160

local State = {
	language = "ru",
	autoSecondSeaEnabled = false, secondSeaTransitionActive = false, secondSeaResumeQuestFarm = false, secondSeaTransitionAttempted = false,
	autoHakiEnabled = true,
	alwaysShowRadar = false,
	radarDistance = 1000,
	useSkillsWhenFarming = true,
	mainWeapon = "Melee", masteryTarget = "Blox Fruit", hpDrainPercent = 70, inputMethod = "VIM",
	selectedSkills = { Z = true, X = true, C = true, V = true, F = false },
	isFrozen = false, isQuestFarming = false, isMaterialFarming = false, isAutoRaiding = false,
	useInventoryFruitForRaid = false,
	isBonesFarming = false, isBonesRolling = false, isFruitPulling = false, isCakeFarming = false, isChristmasGiftFarming = false,
	isFishing = false, fishStatusText = nil, isFruitRolling = false,
	cakeStatusText = nil, cakeRemaining = nil,
	activeLocationFlight = nil,
	selectedMaterialType = nil, selectedRaidTheme = nil,
	bringMobsEnabled = false, currentQuestTarget = nil, currentHoverMob = nil,
	weaponAttackEnabled = false, mobFarmAboveActive = false, mobFarmBelowActive = false,
	fruitFarmActive = false, masteryFarmActive = false, raidHoverActive = false,
	autoPvpEnabled = false, aimbotActive = false, playerAttackEnabled = false, stickToPlayerActive = false,
	lastUserMouseMove = 0, isScriptMovingMouse = false, ignoreMouseMoveUntil = 0,
	expectedMousePos = Vector2.new(0, 0), lastScriptAimMouse = 0,
	isPressingSkill = false, lastSkillCast = 0, lastGunShot = 0, lastEquippedTool = nil, lastEquipTime = 0
}
function T(k)
	local tbl = translations[State.language] or translations.ru
	return tbl[k] or translations.ru[k] or k
end

local SessionIds = { quest = 0, material = 0, bones = 0, bonesShop = 0, fruitPull = 0, cake = 0, raid = 0, fish = 0, christmasGift = 0, fruitRoll = 0 }
local Connections = {}
local UIRefs = { toggleUpdaters = {}, locBtns = {} }
local MAX_FLIGHT_SPEED = 204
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
function checkAndCacheFriend(plr)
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

function isFriendPlayer(plr)
	if friendCache[plr.UserId] ~= nil then return friendCache[plr.UserId] end
	for _, id in ipairs(FRIEND_IDS) do if plr.UserId == id then return true end end
	for _, name in ipairs(FRIEND_NAMES) do if plr.Name == name then return true end end
	return false
end

function isAnyFarmActive()
	return State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding
		or State.isBonesFarming or State.isCakeFarming or State.isChristmasGiftFarming or State.isFishing or State.isFruitRolling or State.activeLocationFlight ~= nil
		or State.mobFarmAboveActive or State.mobFarmBelowActive or State.fruitFarmActive or State.masteryFarmActive
		or State.raidHoverActive or PvpState.active
end

function isFarmingOrAttacking()
	return State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding
		or State.isBonesFarming or State.isCakeFarming or State.isChristmasGiftFarming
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
function isMousePausedByUser() return (tick() - State.lastUserMouseMove) < 2 end
function resetMousePauseOnStart() State.lastUserMouseMove = 0 State.ignoreMouseMoveUntil = tick() + 0.4 end

function showNotification(titleText, msgText)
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


function isHakiEnabled()
	local char = player.Character
	if not char then return false end
	if char:FindFirstChild("HasBuso") then return true end
	if char:GetAttribute("HasBuso") == true or char:GetAttribute("Buso") == true then return true end
	return false
end

function ensureHakiEnabled()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (char and hum and hum.Health > 0 and hrp) then return false end
	if isHakiEnabled() then return true end

	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local commF = remotes and remotes:FindFirstChild("CommF_")
		if commF then commF:InvokeServer("Buso") end
	end)
	task.wait(0.45)
	if isHakiEnabled() then return true end

	pcall(function()
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.J, false, game)
		task.wait(0.1)
		VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.J, false, game)
	end)
	task.wait(0.45)
	return isHakiEnabled()
end


local FLOORS = {
	{1, "sea1", {85211729168715, 2753915549}},
	{2, "sea2", {79091703265657, 4442272183}},
	{3, "sea3", {100117331123089, 7449423635}},
}

function getCurrentSea()
	local placeId = game.PlaceId
	for _, floorData in ipairs(FLOORS) do
		if table.find(floorData[3], placeId) then return floorData[1] end
	end
	return 0
end
local QUESTList = {
	{Name="BanditQuest1",Stage=1,MinLevel=0,MaxLevel=9,Target="Bandit",Count=5,SpawnLocation=Vector3.new(1145.0,17.0,1634.0)},
	{Name="JungleQuest",Stage=1,MinLevel=10,MaxLevel=14,Target="Monkey",Count=6,SpawnLocation=Vector3.new(-1612.6,37.2,141.5)},
	{Name="JungleQuest",Stage=2,MinLevel=15,MaxLevel=29,Target="Gorilla",Count=8,SpawnLocation=Vector3.new(-1307.2,19.0,-479.4)},
	{Name="BuggyQuest1",Stage=1,MinLevel=30,MaxLevel=39,Target="Pirate",Count=8,SpawnLocation=Vector3.new(-1214.9,5.1,3910.1)},
	{Name="BuggyQuest1",Stage=2,MinLevel=40,MaxLevel=59,Target="Brute",Count=8,SpawnLocation=Vector3.new(-1098.0,15.2,4317.9)},
	{Name="DesertQuest",Stage=1,MinLevel=60,MaxLevel=74,Target="Desert Bandit",Count=8,SpawnLocation=Vector3.new(920.2,6.8,4485.6)},
	{Name="DesertQuest",Stage=2,MinLevel=75,MaxLevel=89,Target="Desert Officer",Count=6,SpawnLocation=Vector3.new(1609.4,2.0,4349.6)},
	{Name="SnowQuest",Stage=1,MinLevel=90,MaxLevel=100,Target="Snow Bandit",Count=7,SpawnLocation=Vector3.new(1271.5,87.7,-1365.3)},
	{Name="SnowQuest",Stage=2,MinLevel=100,MaxLevel=119,Target="Snowman",Count=8,SpawnLocation=Vector3.new(1190.2,106.2,-1441.8)},
	{Name="MarineQuest2",Stage=1,MinLevel=120,MaxLevel=149,Target="Chief Petty Officer",Count=8,SpawnLocation=Vector3.new(-4651.6,21.0,4463.8)},
	{Name="SkyQuest",Stage=1,MinLevel=150,MaxLevel=174,Target="Sky Bandit",Count=7,SpawnLocation=Vector3.new(-5112.45,278.5,-978.48)},
	{Name="SkyQuest",Stage=2,MinLevel=175,MaxLevel=189,Target="Dark Master",Count=8,SpawnLocation=Vector3.new(-5225.9,389.0,-382.27)},
	{Name="PrisonerQuest",Stage=1,MinLevel=190,MaxLevel=209,Target="Prisoner",Count=8,SpawnLocation=Vector3.new(5320.4,2.0,403.0)},
	{Name="PrisonerQuest",Stage=2,MinLevel=210,MaxLevel=249,Target="Dangerous Prisoner",Count=8,SpawnLocation=Vector3.new(5619.6,2.0,683.6)},
	{Name="ColosseumQuest",Stage=1,MinLevel=250,MaxLevel=274,Target="Toga Warrior",Count=7,SpawnLocation=Vector3.new(-1829.4,7.7,-2761.9)},
	{Name="ColosseumQuest",Stage=2,MinLevel=275,MaxLevel=299,Target="Gladiator",Count=8,SpawnLocation=Vector3.new(-1358.7,7.8,-3210.9)},
	{Name="MagmaQuest",Stage=1,MinLevel=300,MaxLevel=324,Target="Military Soldier",Count=7,SpawnLocation=Vector3.new(-5318.0,9.3,8614.6)},
	{Name="MagmaQuest",Stage=2,MinLevel=325,MaxLevel=374,Target="Military Spy",Count=8,SpawnLocation=Vector3.new(-5852.9,77.6,8821.4)},
	{Name="FishmanQuest",Stage=1,MinLevel=375,MaxLevel=399,Target="Fishman Warrior",Count=8,SpawnLocation=Vector3.new(60886.9,18.9,1590.9)},
	{Name="FishmanQuest",Stage=2,MinLevel=400,MaxLevel=449,Target="Fishman Commando",Count=7,SpawnLocation=Vector3.new(61924.1,18.9,1480.8)},
	{Name="SkyExp1Quest",Stage=1,MinLevel=450,MaxLevel=474,Target="God's Guard",Count=7,SpawnLocation=Vector3.new(-4287.15, 1105.02, -416.29)},
	{Name="SkyExp1Quest",Stage=2,MinLevel=475,MaxLevel=524,Target="Shanda",Count=9,SpawnLocation=Vector3.new(-5962.79, 5485.57, 1814.57)},
	{Name="SkyExp2Quest",Stage=1,MinLevel=525,MaxLevel=549,Target="Royal Squad",Count=8,SpawnLocation=Vector3.new(-6761.00, 5565.89, 1252.92)},
	{Name="SkyExp2Quest",Stage=2,MinLevel=550,MaxLevel=624,Target="Royal Soldier",Count=8,SpawnLocation=Vector3.new(-7045.55, 5555.00, 938.48)},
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

function getQuestForCurrentSea(level)
    local sea = getCurrentSea()
    if sea == 0 or type(level) ~= "number" then return nil end

    local seaMin, seaMax
    if sea == 1 then
        seaMin, seaMax = 0, 699
    elseif sea == 2 then
        seaMin, seaMax = 700, 1499
    else
        seaMin, seaMax = 1500, math.huge
    end

    local firstInSea, lastInSea, matching = nil, nil, nil
    for _, entry in ipairs(QUESTList) do
        if entry.MinLevel >= seaMin and entry.MinLevel <= seaMax then
            firstInSea = firstInSea or entry
            lastInSea = entry
            if level >= entry.MinLevel and level <= entry.MaxLevel then
                matching = entry
                break
            end
        end
    end

    if matching then return matching end
    if not firstInSea then return nil end
    if level < firstInSea.MinLevel then return firstInSea end
    if level > lastInSea.MaxLevel then return lastInSea end
    return nil
end

local MATERIALS = {
	["BONES"] = {mobs={["Reborn Skeleton"]=true,["Living Zombie"]=true,["Demonic Soul"]=true,["Posessed Mummy"]=true}, spawnLocation=Vector3.new(-9475.51,172.48,6143.71)},
	["DEMONIC_FLAME"] = {mobs={["Demonic Soul"]=true}, spawnLocation=Vector3.new(-9502.15,175.90,6157.83)},
	["PLASMA"] = {mobs={["Ship Deckhand"]=true,["Ship Engineer"]=true,["Ship Steward"]=true,["Ship Officer"]=true}, spawnLocation=Vector3.new(1174.38,129.52,32986.25)},
	["MYSTIC_DROP"] = {mobs={["Sea Soldier"]=true,["Water Fighter"]=true}, spawnLocation=Vector3.new(-3374.31,30.55,-9767.11)},
	["DRAGON_SCALES"] = {mobs={["Dragon Crew Warrior"]=true,["Dragon Crew Archer"]=true}, spawnLocation=Vector3.new(6862.10,56.10,-809.83)},
	["ENCHANTED_COCOA"] = {mobs={["Cocoa Warrior"]=true,["Chocolate Bar Battler"]=true,["Sweet Thief"]=true,["Candy Rebel"]=true}, spawnLocation=Vector3.new(287.47,28.70,-12728.77)},
	["MINI_TUSK"] = {mobs={["Mythological Pirate"]=true}, spawnLocation=Vector3.new(-13554.56,469.96,-6820.59)},
	["GUNPOWDER"] = {mobs={["Pistol Billionaire"]=true}, spawnLocation=Vector3.new(-124.92,85.06,6223.58)},
	["RADIOACTIVE_MATERIAL"] = {mobs={["Factory Staff"]=true}, spawnLocation=Vector3.new(-71.25,76.75,-408.97)},
	["VAMPIRE_FANG"] = {mobs={["Vampire"]=true}, spawnLocation=Vector3.new(-6063.41,10.20,-1346.91)},
	["FISH_TAIL"] = {mobs={["Fishman Raider"]=true,["Fishman Captain"]=true}, spawnLocation=Vector3.new(-10408.46,332.14,-8377.39)},
	["FISH_TAIL_SEA1"] = {mobs={["Fishman Warrior"]=true,["Fishman Commando"]=true}, spawnLocation=Vector3.new(60886.9,18.9,1590.9)},
	["ANGEL_WINGS"] = {mobs={["God's Guard"]=true,["Shanda"]=true,["Royal Squad"]=true,["Royal Soldier"]=true}, spawnLocation=Vector3.new(-7691.4,5545.9,-513.9)},
	["MAGMA_ORE_SEA1"] = {mobs={["Military Soldier"]=true,["Military Spy"]=true}, spawnLocation=Vector3.new(-5318.0,9.3,8614.6)},
	["MAGMA_ORE_SEA2"] = {mobs={["Magma Ninja"]=true,["Lava Pirate"]=true}, spawnLocation=Vector3.new(-5188.06,19.75,-6088.37)},
	["SCRAP_METAL_SEA2"] = {mobs={["Mercenary"]=true,["Swan Pirate"]=true}, spawnLocation=Vector3.new(-1029.28,73.03,1413.74)},
	["SCRAP_METAL_SEA3"] = {mobs={["Forest Pirate"]=true,["Pirate Millionaire"]=true}, spawnLocation=Vector3.new(-13347.04,332.75,-7782.38)}
}

function saveConfig()
	if isLoadingConfig or suppressSave or not writefile then return end
	pcall(function()
		if isfolder and makefolder and not isfolder(CONFIG_DIR) then makefolder(CONFIG_DIR) end
		local data = {
			language = State.language, autoSecondSeaEnabled = State.autoSecondSeaEnabled, autoHakiEnabled = State.autoHakiEnabled,
			alwaysShowRadar = State.alwaysShowRadar, radarDistance = State.radarDistance,
			useSkillsWhenFarming = State.useSkillsWhenFarming, mainWeapon = State.mainWeapon,
			masteryTarget = State.masteryTarget, hpDrainPercent = State.hpDrainPercent, inputMethod = State.inputMethod,
			selectedSkills = State.selectedSkills, selectedMaterialType = State.selectedMaterialType, selectedRaidTheme = State.selectedRaidTheme,
			useInventoryFruitForRaid = State.useInventoryFruitForRaid, isFrozen = State.isFrozen, isQuestFarming = State.isQuestFarming,
			isMaterialFarming = State.isMaterialFarming, isAutoRaiding = State.isAutoRaiding, isBonesFarming = State.isBonesFarming,
			isBonesRolling = State.isBonesRolling,
			isCakeFarming = State.isCakeFarming, isFishing = State.isFishing, bringMobsEnabled = State.bringMobsEnabled,
			weaponAttackEnabled = State.weaponAttackEnabled, mobFarmAboveActive = State.mobFarmAboveActive, mobFarmBelowActive = State.mobFarmBelowActive,
			fruitFarmActive = State.fruitFarmActive, masteryFarmActive = State.masteryFarmActive, autoPvpEnabled = State.autoPvpEnabled,
			aimbotActive = State.aimbotActive, playerAttackEnabled = State.playerAttackEnabled, stickToPlayerActive = State.stickToPlayerActive
		}
		writefile(CONFIG_FILE, HttpService:JSONEncode(data))
	end)
end

function loadConfig()
	if not (readfile and isfile) then return end
	local ok, raw = pcall(function() if isfile(CONFIG_FILE) then return readfile(CONFIG_FILE) end return nil end)
	if not ok or type(raw) ~= "string" or raw == "" then return end
	local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if not okDec or type(data) ~= "table" then return end

	isLoadingConfig = true
	if type(data.language) == "string" and translations[data.language] then State.language = data.language end
	if type(data.autoHakiEnabled) == "boolean" then State.autoHakiEnabled = data.autoHakiEnabled end
	if type(data.autoSecondSeaEnabled) == "boolean" then State.autoSecondSeaEnabled = data.autoSecondSeaEnabled end
	if type(data.alwaysShowRadar) == "boolean" then State.alwaysShowRadar = data.alwaysShowRadar end
	if type(data.radarDistance) == "number" then State.radarDistance = math.clamp(math.floor(data.radarDistance + 0.5), 100, 10000) end
	if type(data.useSkillsWhenFarming) == "boolean" then State.useSkillsWhenFarming = data.useSkillsWhenFarming end
	if type(data.mainWeapon) == "string" then State.mainWeapon = data.mainWeapon end
	if type(data.masteryTarget) == "string" then State.masteryTarget = data.masteryTarget end
	if type(data.hpDrainPercent) == "number" then State.hpDrainPercent = math.clamp(data.hpDrainPercent, 50, 90) end
	if type(data.inputMethod) == "string" then State.inputMethod = data.inputMethod end
	if type(data.selectedSkills) == "table" then
		for _, k in ipairs(SKILL_ORDER) do
			if type(data.selectedSkills[k]) == "boolean" then State.selectedSkills[k] = data.selectedSkills[k] end
		end
	end
	if type(data.selectedMaterialType) == "string" and MATERIALS[data.selectedMaterialType] then State.selectedMaterialType = data.selectedMaterialType end
	if type(data.selectedRaidTheme) == "string" and table.find(RAID_THEMES, data.selectedRaidTheme) then State.selectedRaidTheme = data.selectedRaidTheme end
	if type(data.useInventoryFruitForRaid) == "boolean" then State.useInventoryFruitForRaid = data.useInventoryFruitForRaid end
	if type(data.weaponAttackEnabled) == "boolean" then State.weaponAttackEnabled = data.weaponAttackEnabled end
	if type(data.playerAttackEnabled) == "boolean" then State.playerAttackEnabled = data.playerAttackEnabled end
	if type(data.autoPvpEnabled) == "boolean" then State.autoPvpEnabled = data.autoPvpEnabled end

	local startKeys = {
		"isFrozen", "isQuestFarming", "isMaterialFarming", "isAutoRaiding", "isBonesFarming", "isCakeFarming", "isFishing",
		"bringMobsEnabled", "mobFarmAboveActive", "mobFarmBelowActive", "fruitFarmActive", "masteryFarmActive",
		"aimbotActive", "stickToPlayerActive"
	}
	for _, k in ipairs(startKeys) do
		if data[k] == true then pendingToggles[k] = true end
	end
	isLoadingConfig = false
end

function clearKnockbackState(char)
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		if hum.Sit then hum.Sit = false end
		if hum.PlatformStand then hum.PlatformStand = false end
	end
end

function setNoclip(enabled)
	if enabled then
		if Connections.noclip then return end
		Connections.noclip = RunService.Stepped:Connect(function()
			local char = player.Character
			if not char then return end
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					if savedCollide[part] == nil then savedCollide[part] = part.CanCollide end
					part.CanCollide = false
				end
			end
			clearKnockbackState(char)
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hrp then hrp.AssemblyLinearVelocity = Vector3.zero hrp.AssemblyAngularVelocity = Vector3.zero end
		end)
	else
		if Connections.noclip then Connections.noclip:Disconnect() Connections.noclip = nil end
		for part, wasCollide in pairs(savedCollide) do
			if part and part.Parent then part.CanCollide = wasCollide end
		end
		table.clear(savedCollide)
	end
end

function updateNoclipState()
	if not isAnyFarmActive() and not Connections.flight then setNoclip(false) end
end

function refreshLocationButtons()
	if UIRefs.subBtn and UIRefs.subBtn.Parent then
		UIRefs.subBtn.Text = (State.activeLocationFlight == "submarine") and T("submergeFlyingBtn") or T("submergeBtn")
	end
	if UIRefs.mfBtn and UIRefs.mfBtn.Parent then
		UIRefs.mfBtn.Text = (State.activeLocationFlight == "mysteriousForce") and T("mysteriousForceFlyingBtn") or T("mysteriousForceBtn")
	end
	for _, loc in ipairs(CUSTOM_LOCATIONS) do
		local btn = UIRefs.locBtns[loc.key]
		if btn and btn.Parent then
			btn.Text = (State.activeLocationFlight == loc.key) and string.format(T("locFlyingFmt"), loc.name) or loc.name
		end
	end
end

function stopFlight()
	if Connections.flight then Connections.flight:Disconnect() Connections.flight = nil end
	if State.activeLocationFlight then State.activeLocationFlight = nil refreshLocationButtons() end
	updateNoclipState()
end

function flyTo(targetPos, onComplete)
	stopFlight()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hrp and hum and hum.Health > 0) then return end
	setNoclip(true)
	local lastPos, goalPos = hrp.Position, Vector3.new(targetPos.X, targetPos.Y + 20, targetPos.Z)
	Connections.flight = RunService.Heartbeat:Connect(function(dt)
		local c = player.Character
		local root = c and c:FindFirstChild("HumanoidRootPart")
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if not (root and h and h.Health > 0) then stopFlight() return end
		clearKnockbackState(c)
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

function flyToSync(targetPos, checkFn, yOffset)
	local goal = Vector3.new(targetPos.X, targetPos.Y + (yOffset or 25), targetPos.Z)
	task.spawn(function() pcall(function() player:RequestStreamAroundAsync(targetPos) end) end)
	setNoclip(true)

	local startCharacter = player.Character
	local startRoot = startCharacter and startCharacter:FindFirstChild("HumanoidRootPart")
	if not startRoot then updateNoclipState() return false end
	local startPosition = startRoot.Position
	local useCruiseAltitude = Vector2.new(goal.X - startPosition.X, goal.Z - startPosition.Z).Magnitude > 250
	local cruiseY = math.max(startPosition.Y, goal.Y, 30)

	local function stillAllowed()
		return not checkFn or checkFn()
	end

	while stillAllowed() do
		local c = player.Character
		local hrp = c and c:FindFirstChild("HumanoidRootPart")
		local hum = c and c:FindFirstChildOfClass("Humanoid")
		if not (hrp and hum and hum.Health > 0) then
			updateNoclipState()
			task.wait(0.2)
			return false
		end

		clearKnockbackState(c)

		local current = hrp.Position
		local horizontalDistance = Vector2.new(goal.X - current.X, goal.Z - current.Z).Magnitude


		local waypoint

		if useCruiseAltitude and horizontalDistance > 100 and current.Y < cruiseY - 2 then
			waypoint = Vector3.new(current.X, cruiseY, current.Z)
		elseif useCruiseAltitude and horizontalDistance > 100 then
			waypoint = Vector3.new(goal.X, cruiseY, goal.Z)
		else
			waypoint = goal
		end

		local delta = waypoint - current
		local dist = delta.Magnitude
		local dt = RunService.Heartbeat:Wait()

		if dist <= math.max(1, MAX_FLIGHT_SPEED * dt) then
			hrp.CFrame = CFrame.new(waypoint)
		elseif dist > 0.001 then
			local nextPosition = current + delta.Unit * (MAX_FLIGHT_SPEED * dt)
			hrp.CFrame = CFrame.new(nextPosition)
		end


		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero

		if (goal - hrp.Position).Magnitude <= 15 then
			hrp.CFrame = CFrame.new(goal)
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
			updateNoclipState()
			return true
		end
	end

	updateNoclipState()
	return false
end

function enterSubmergedIsland(checkFn)
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp and hrp.Position.Y < -500 then return true end
	local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
	local rf = net and net:FindFirstChild("RF/SubmarineWorkerSpeak")
	if not rf then return false end

	if hrp and (hrp.Position - POS.SUBMARINE_WORKER).Magnitude <= 30 then
		pcall(function() rf:InvokeServer("TravelToSubmergedIsland") end)
		task.wait(0.8)
		hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and hrp.Position.Y < -500 then return true end
	end

	showNotification(T("notifSubmarine"), T("notifSubFlying"))
	local arrived = flyToSync(POS.SUBMARINE_WORKER, checkFn or function() return true end, 3)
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

function getMysteriousForcePos()
	local npcs = Workspace:FindFirstChild("NPCs")
	if npcs then
		for _, n in ipairs(npcs:GetChildren()) do
			if n.Name:lower():find("mysterious force") then return n:GetPivot().Position end
		end
	end
	return POS.MYSTERIOUS_FORCE
end

function toggleLocationFlight(locKey, customPos)
	if State.activeLocationFlight == locKey then
		stopFlight()
		showNotification(T("notifSystem"), T("flightCancelled"))
		return
	end
	stopFlight()

	if locKey == "submarine" then
		State.activeLocationFlight = "submarine"
		refreshLocationButtons()
		task.spawn(function()
			enterSubmergedIsland(function() return State.activeLocationFlight == "submarine" end)
			if State.activeLocationFlight == "submarine" then State.activeLocationFlight = nil refreshLocationButtons() updateNoclipState() end
		end)
	elseif locKey == "mysteriousForce" then
		local targetPos = getMysteriousForcePos()
		State.activeLocationFlight = "mysteriousForce"
		refreshLocationButtons()
		task.spawn(function()
			flyToSync(targetPos, function() return State.activeLocationFlight == "mysteriousForce" end, 3)
			if State.activeLocationFlight == "mysteriousForce" then State.activeLocationFlight = nil refreshLocationButtons() updateNoclipState() end
		end)
	elseif customPos then
		State.activeLocationFlight = locKey
		refreshLocationButtons()
		task.spawn(function()
			flyToSync(customPos, function() return State.activeLocationFlight == locKey end, 20)
			if State.activeLocationFlight == locKey then State.activeLocationFlight = nil refreshLocationButtons() updateNoclipState() end
		end)
	end
end

function freezePlayer()
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local pos = hrp.CFrame
	if Connections.freeze then Connections.freeze:Disconnect() end
	Connections.freeze = RunService.RenderStepped:Connect(function()
		local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if r and r.Parent then r.CFrame = pos end
	end)
end
function unfreezePlayer() if Connections.freeze then Connections.freeze:Disconnect() Connections.freeze = nil end end


function registerBroughtMob(mob, hum)
    if not mob or not mob.Parent or not hum or not hum.Parent then return end
    if broughtMobs[mob] then return end

    local root = mob:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then return end

    broughtMobs[mob] = {
        root = root,
        wasAnchored = root.Anchored,
    }


end

function applyBroughtMobLock(mob)
    local info = broughtMobs[mob]
    if not info or not mob or not mob.Parent then return end

    local root = info.root
    if root and root.Parent then
        root.Anchored = true
    end
end

function restoreBroughtMob(mob)
    local info = broughtMobs[mob]
    if not info then return end

    local root = info.root
    if root and root.Parent then
        root.Anchored = info.wasAnchored
    end

    broughtMobs[mob] = nil
end

function restoreAllBroughtMobs()
    for mob in pairs(broughtMobs) do
        restoreBroughtMob(mob)
    end
    table.clear(broughtMobs)
    anchorMob = nil
    anchorPos = nil
end

function startBringMobs()
    if Connections.bringMobs then return end
    State.bringMobsEnabled = true
    Connections.bringMobs = RunService.Heartbeat:Connect(function(dt)
        if not State.bringMobsEnabled or PvpState.active or not isFarmingOrAttacking() then
            if next(broughtMobs) ~= nil or anchorMob ~= nil then restoreAllBroughtMobs() end
            return
        end
        if sethiddenproperty then
            pcall(function() sethiddenproperty(player, "SimulationRadius", math.huge) end)
        end

        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local myHum = char and char:FindFirstChildOfClass("Humanoid")
        local enemies = Workspace:FindFirstChild("Enemies")
        if not (hrp and myHum and myHum.Health > 0 and enemies) then return end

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
            anchorMob, anchorPos = nil, nil
            if State.mobFarmBelowActive then
                gatherPos = hrp.Position + Vector3.new(0, 15, 0)
            elseif State.isQuestFarming or State.isMaterialFarming or State.isAutoRaiding or State.isBonesFarming or State.isCakeFarming or State.mobFarmAboveActive or State.fruitFarmActive or State.masteryFarmActive or State.raidHoverActive then
                gatherPos = hrp.Position - Vector3.new(0, 15, 0)
            else
                gatherPos = hrp.Position - Vector3.new(0, 3, 0)
            end
        end

        local questFilter = (State.isQuestFarming and State.currentQuestTarget) or nil
        local seen = {}
        for _, mob in ipairs(enemies:GetChildren()) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local root = mob:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and root and root:IsA("BasePart") then
                local matches = not questFilter or mob.Name == questFilter
                local delta = gatherPos - root.Position
                local dist = delta.Magnitude
                if matches and (dist <= BRING_RADIUS or broughtMobs[mob]) then
                    seen[mob] = true
                    registerBroughtMob(mob, hum)

                    local targetPos = (mob == anchorMob) and anchorPos or gatherPos
                    local remaining = (targetPos - root.Position).Magnitude
                    local info = broughtMobs[mob]

                    if remaining > 2 then


                        if info and not info.wasAnchored then
                            root.Anchored = false
                        end
                        local moveDelta = targetPos - root.Position
                        root.CFrame = CFrame.new(root.Position + moveDelta.Unit * math.min(remaining, BRING_SPEED * dt))
                    else
                        root.CFrame = CFrame.new(targetPos)
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.AssemblyAngularVelocity = Vector3.zero

                        applyBroughtMobLock(mob)
                    end
                end
            end
        end

        for mob in pairs(broughtMobs) do
            if not seen[mob] then restoreBroughtMob(mob) end
        end
    end)
end

function stopBringMobs()
    State.bringMobsEnabled = false
    if Connections.bringMobs then
        Connections.bringMobs:Disconnect()
        Connections.bringMobs = nil
    end
    restoreAllBroughtMobs()
end

function moveScriptMouseTo(x, y)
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

function enableShiftLockAndAim(targetRoot, forceMouseNow)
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

function disableShiftLockIfIdle()
	if not (State.fruitFarmActive or State.masteryFarmActive or State.mobFarmAboveActive or State.mobFarmBelowActive or State.isQuestFarming or State.isMaterialFarming or State.isBonesFarming or State.isCakeFarming or State.isAutoRaiding or State.raidHoverActive or PvpState.active) then
		pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end)
	end
end

function flyToTarget(target, yOffset, lookAtTarget)
	local char = player.Character
	local rootPart = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
	if not (rootPart and hum and hum.Health > 0 and targetRoot) then return end
	clearKnockbackState(char)
	local basePos = (target == anchorMob and anchorPos) or targetRoot.Position
	local flyPos = Vector3.new(basePos.X, basePos.Y + yOffset, basePos.Z)
	rootPart.CFrame = (lookAtTarget and not isMousePausedByUser()) and CFrame.lookAt(flyPos, basePos) or CFrame.new(flyPos)
	rootPart.AssemblyLinearVelocity = Vector3.zero
	rootPart.AssemblyAngularVelocity = Vector3.zero
end

function getToolByCategory(category)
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

function equipCategory(category)
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hum and hum.Health > 0) then return nil end
	local tool, eq = getToolByCategory(category)
	if not tool then return nil end
	if not eq then
		hum:EquipTool(tool)
		if State.lastEquippedTool ~= tool then State.lastEquippedTool = tool State.lastEquipTime = tick() end
	elseif State.lastEquippedTool ~= tool then
		State.lastEquippedTool = tool State.lastEquipTime = tick()
	end
	return tool
end

function hasFruitM1(fruitTool)
	if not fruitTool then return false end
	local lcr = fruitTool:FindFirstChild("LeftClickRemote", true)
	if (lcr and lcr:IsA("RemoteEvent")) or fruitTool:GetAttribute("CooldownTAP") ~= nil then return true end
	local eff = fruitTool:GetAttribute("EffectReferences")
	return type(eff) == "string" and eff:find("M1") ~= nil
end

function toolHasSkill(tool, keyName)
	if not tool then return true end
	local hasInUI = nil
	pcall(function()
		local skillsFolder = player.PlayerGui.Main.Skills:FindFirstChild(tool.Name)
		if skillsFolder then hasInUI = (skillsFolder:FindFirstChild(keyName) ~= nil) end
	end)
	if hasInUI ~= nil then return hasInUI end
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
	if tool.ToolTip == "Sword" or tool:GetAttribute("WeaponType") == "Sword" then
		return (keyName == "Z" or keyName == "X")
	end
	return true
end

function isSkillOnCooldown(tool, keyName)
	if not tool then return false end
	local onCd = false
	pcall(function()
		local btn = player.PlayerGui.Main.Skills[tool.Name][keyName]
		local cd = btn:FindFirstChild("Cooldown")
		if cd and cd:IsA("GuiObject") and cd.Visible and (cd.Size.Y.Scale > 0.02 or cd.Size.X.Scale > 0.02) then onCd = true end
	end)
	return onCd
end

function getToken()
	local t = player.Character and player.Character:FindFirstChild("AttackToken")
	return t and t.Value or "10388e88"
end

local lastFruitM1 = 0

function attackTarget(target)
	if not (target and target.Parent) then return end
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local myHum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hrp and myHum and myHum.Health > 0) then return end
	local hum = target:FindFirstChild("Humanoid")
	local targetRoot = target:FindFirstChild("HumanoidRootPart")
	local hitPart = target:FindFirstChild("RightFoot") or targetRoot
	if not (hum and hum.Health > 0 and targetRoot and hitPart) then return end

	local equippedTool = char:FindFirstChildOfClass("Tool")
	local leftClickRemote = equippedTool and equippedTool:FindFirstChild("LeftClickRemote", true)
	if leftClickRemote and leftClickRemote:IsA("RemoteEvent") then
		if tick() - lastFruitM1 < 0.3 then return end
		lastFruitM1 = tick()
		local delta = targetRoot.Position - hrp.Position
		local dir = (delta.Magnitude > 0.001) and delta.Unit or hrp.CFrame.LookVector
		pcall(function()
			leftClickRemote:FireServer(dir, 1)
		end)
		return
	end

	local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
	if not net then return end
	pcall(function()
		local ra, rh = net:FindFirstChild("RE/RegisterAttack"), net:FindFirstChild("RE/RegisterHit")
		if ra then ra:FireServer(0.25) end
		if rh then rh:FireServer(hitPart, {Damage=10, Knockback=0.5, HitEffect=true}, nil, getToken()) end
	end)
end

local skillKeyBusy = false

function sendSkillKey(keyName, tool, targetRoot)


	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (char and hum and keyName and table.find(SKILL_ORDER, keyName)) then return false end
	if skillKeyBusy then return false end
	if not VirtualInputManager then

		return false
	end

	local keyCode = Enum.KeyCode[keyName]
	if not keyCode then

		return false
	end

	skillKeyBusy = true
	local pressed = false
	local ok, err = pcall(function()
		VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
		pressed = true
		task.wait(0.08)
		VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
		pressed = false
	end)


	if pressed then
		pcall(function() VirtualInputManager:SendKeyEvent(false, keyCode, false, game) end)
	end
	skillKeyBusy = false
	if not ok then

		return false
	end
	return true
end

function sendMouseClick()
	if isMousePausedByUser() then return end
	if State.inputMethod == "Keypress" and mouse1click then mouse1click() return end
	if not VirtualInputManager then return end


	local clickX, clickY = 1, 1
	VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, true, game, 0)
	task.wait(0.05)
	VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, false, game, 0)
end

function useNextSelectedSkill(tool, targetRoot, allSkills)
	if not tool or State.isPressingSkill or (tick() - State.lastEquipTime < 0.25) or (tick() - State.lastSkillCast < 0.85) then return end
	local ready, fallback = {}, {}
	for _, k in ipairs(SKILL_ORDER) do
		if (allSkills or State.selectedSkills[k]) and toolHasSkill(tool, k) then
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
	task.spawn(function() pcall(sendSkillKey, keyName, tool, targetRoot) State.isPressingSkill = false end)
end

function attackWithGun(gunTool, target, useSkillsToo, suppressAimWithoutSkills, allSkills)
	local targetRoot = gunTool and target and target.Parent and target:FindFirstChild("HumanoidRootPart")
	if not targetRoot then return end
	if useSkillsToo ~= false or not suppressAimWithoutSkills then enableShiftLockAndAim(targetRoot, false) end
	if useSkillsToo ~= false then useNextSelectedSkill(gunTool, targetRoot, allSkills) end
	if not isMousePausedByUser() and not State.isPressingSkill and (tick() - State.lastSkillCast >= 0.65) and (tick() - State.lastGunShot >= 0.35) and (tick() - State.lastEquipTime >= 0.25) then
		State.lastGunShot = tick()
		if not suppressAimWithoutSkills or useSkillsToo ~= false then enableShiftLockAndAim(targetRoot, true) end
		task.spawn(function() pcall(sendMouseClick) end)
	end
end

function performCategoryAttack(category, target, useSkillsToo, suppressAimWithoutSkills, allSkills)
	local myHum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if not (myHum and myHum.Health > 0) then return end
	local tool = equipCategory(category)
	local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
	if not targetRoot then return end
	if category == "Blox Fruit" then
		if tool and hasFruitM1(tool) and not State.isPressingSkill then attackTarget(target) end
		if useSkillsToo then
			enableShiftLockAndAim(targetRoot, false)
			useNextSelectedSkill(tool, targetRoot, allSkills)
		end
	elseif category == "Gun" then
		attackWithGun(tool, target, useSkillsToo, suppressAimWithoutSkills, allSkills)
	else
		if not State.isPressingSkill then attackTarget(target) end
		if useSkillsToo then
			enableShiftLockAndAim(targetRoot, false)
			useNextSelectedSkill(tool, targetRoot, allSkills)
		end
	end
end

function getNearestMob(maxRadius)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local enemies = Workspace:FindFirstChild("Enemies")
	if not (root and enemies) then return nil end
	local nearest, minDist = nil, math.huge
	for _, e in ipairs(enemies:GetChildren()) do
		local hum, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
		if hum and hum:IsA("Humanoid") and hum.Health > 0 and er then
			local d = (root.Position - er.Position).Magnitude
			if d <= (maxRadius or 1000) and d < minDist then minDist = d nearest = e end
		end
	end
	return nearest
end

function findNearestMobByTable(tbl)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local enemies = Workspace:FindFirstChild("Enemies")
	if not (root and enemies) then return nil end
	local nearest, minDist = nil, math.huge
	for _, e in ipairs(enemies:GetChildren()) do
		local hum = e:FindFirstChild("Humanoid")
		if tbl[e.Name] and hum and hum:IsA("Humanoid") and hum.Health > 0 and e:FindFirstChild("HumanoidRootPart") then
			local d = (root.Position - e.HumanoidRootPart.Position).Magnitude
			if d < minDist then minDist = d nearest = e end
		end
	end
	return nearest
end

function findMobBySubstring(subList)
	local enemies = Workspace:FindFirstChild("Enemies")
	if not enemies then return nil end
	for _, e in ipairs(enemies:GetChildren()) do
		local hum = e:FindFirstChild("Humanoid")
		local er = e:FindFirstChild("HumanoidRootPart")
		if hum and hum:IsA("Humanoid") and hum.Health > 0 and er then
			local ln = e.Name:lower()
			for _, sub in ipairs(subList) do
				if ln:find(sub, 1, true) then return e end
			end
		end
	end
	return nil
end

function getNearestTarget()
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

function stopAllMobHoverModes(exceptKey)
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

function isMyCharAlive()
	local c = player.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")
	return (r and h and h.Health > 0), c, r, h
end

function startMobFarmAbove()
	if State.mobFarmAboveActive then return end
	stopAllMobHoverModes("mobFarmAbove") resetMousePauseOnStart() State.mobFarmAboveActive = true setNoclip(true)
	local lastAtk = 0
	local lockedMob = nil
	local frozenCFrame = nil
	Connections.mobFarmAbove = RunService.Heartbeat:Connect(function()
		local alive, c, hrp = isMyCharAlive()
		if not alive then
			if lockedMob then restoreBroughtMob(lockedMob) end
			if anchorMob == lockedMob then anchorMob = nil anchorPos = nil end
			lockedMob, frozenCFrame, State.currentHoverMob = nil, nil, nil
			return
		end
		clearKnockbackState(c)
		if lockedMob and not (lockedMob.Parent and lockedMob:FindFirstChild("Humanoid") and lockedMob.Humanoid.Health > 0 and lockedMob:FindFirstChild("HumanoidRootPart")) then
			restoreBroughtMob(lockedMob)
			if anchorMob == lockedMob then anchorMob = nil anchorPos = nil end
			lockedMob, frozenCFrame = nil, nil
			State.currentHoverMob = nil
			return
		end
		if not lockedMob then
			local nextMob = getNearestMob(1000)
			if nextMob then
				local nextRoot = nextMob:FindFirstChild("HumanoidRootPart")
				if nextRoot then

					hrp.CFrame = CFrame.new(nextRoot.Position + Vector3.new(0, 15, 0))
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero
					lockedMob = nextMob
					frozenCFrame = hrp.CFrame
					anchorMob = lockedMob


					anchorPos = (hrp.Position - Vector3.new(0, 15, 0))
					registerBroughtMob(lockedMob, lockedMob:FindFirstChildOfClass("Humanoid"))
					State.currentHoverMob = lockedMob
					lastAtk = 0
				end
			end
		end
		if lockedMob and lockedMob.Parent then
			local mobHum = lockedMob:FindFirstChildOfClass("Humanoid")
			local mobRoot = lockedMob:FindFirstChild("HumanoidRootPart")
			if mobHum and mobHum.Health > 0 and mobRoot then

				hrp.CFrame = CFrame.new(frozenCFrame.Position) * (hrp.CFrame - hrp.Position)
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
				applyBroughtMobLock(lockedMob)
				mobRoot.CFrame = CFrame.new(anchorPos)
				mobRoot.AssemblyLinearVelocity = Vector3.zero
				mobRoot.AssemblyAngularVelocity = Vector3.zero
				if tick() - lastAtk >= 0.3 then
					lastAtk = tick()
					performCategoryAttack(State.mainWeapon, lockedMob, State.useSkillsWhenFarming, true)
				end
			end
		end
	end)
end
function stopMobFarmAbove()
	if Connections.mobFarmAbove then Connections.mobFarmAbove:Disconnect() Connections.mobFarmAbove=nil end
	if State.currentHoverMob then restoreBroughtMob(State.currentHoverMob) end
	if anchorMob == State.currentHoverMob then anchorMob = nil anchorPos = nil end
	State.mobFarmAboveActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle()
end

function startMobFarmBelow()
	if State.mobFarmBelowActive then return end
	stopAllMobHoverModes("mobFarmBelow") resetMousePauseOnStart() State.mobFarmBelowActive = true setNoclip(true)
	local lastAtk = 0
	local lockedMob = nil
	local frozenCFrame = nil
	Connections.mobFarmBelow = RunService.Heartbeat:Connect(function()
		local alive, c, hrp = isMyCharAlive()
		if not alive then
			if lockedMob then restoreBroughtMob(lockedMob) end
			if anchorMob == lockedMob then anchorMob = nil anchorPos = nil end
			lockedMob, frozenCFrame, State.currentHoverMob = nil, nil, nil
			return
		end
		clearKnockbackState(c)
		if lockedMob and not (lockedMob.Parent and lockedMob:FindFirstChild("Humanoid") and lockedMob.Humanoid.Health > 0 and lockedMob:FindFirstChild("HumanoidRootPart")) then
			restoreBroughtMob(lockedMob)
			if anchorMob == lockedMob then anchorMob = nil anchorPos = nil end
			lockedMob, frozenCFrame = nil, nil
			State.currentHoverMob = nil
			return
		end
		if not lockedMob then
			local nextMob = getNearestMob(1000)
			if nextMob then
				local nextRoot = nextMob:FindFirstChild("HumanoidRootPart")
				if nextRoot then

					hrp.CFrame = CFrame.new(nextRoot.Position + Vector3.new(0, -15, 0))
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero
					lockedMob = nextMob
					frozenCFrame = hrp.CFrame
					anchorMob = lockedMob


					anchorPos = (hrp.Position + Vector3.new(0, 15, 0))
					registerBroughtMob(lockedMob, lockedMob:FindFirstChildOfClass("Humanoid"))
					State.currentHoverMob = lockedMob
					lastAtk = 0
				end
			end
		end
		if lockedMob and lockedMob.Parent then
			local mobHum = lockedMob:FindFirstChildOfClass("Humanoid")
			local mobRoot = lockedMob:FindFirstChild("HumanoidRootPart")
			if mobHum and mobHum.Health > 0 and mobRoot then

				hrp.CFrame = CFrame.new(frozenCFrame.Position) * (hrp.CFrame - hrp.Position)
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
				applyBroughtMobLock(lockedMob)
				mobRoot.CFrame = CFrame.new(anchorPos)
				mobRoot.AssemblyLinearVelocity = Vector3.zero
				mobRoot.AssemblyAngularVelocity = Vector3.zero
				if tick() - lastAtk >= 0.3 then
					lastAtk = tick()
					performCategoryAttack(State.mainWeapon, lockedMob, State.useSkillsWhenFarming, true)
				end
			end
		end
	end)
end
function stopMobFarmBelow()
	if Connections.mobFarmBelow then Connections.mobFarmBelow:Disconnect() Connections.mobFarmBelow=nil end
	if State.currentHoverMob then restoreBroughtMob(State.currentHoverMob) end
	if anchorMob == State.currentHoverMob then anchorMob = nil anchorPos = nil end
	State.mobFarmBelowActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle()
end

function startFruitFarm()
	if State.fruitFarmActive then return end
	stopAllMobHoverModes("fruitFarm") resetMousePauseOnStart() State.fruitFarmActive = true setNoclip(true)
	local lastAtk = 0
	Connections.fruitFarm = RunService.Heartbeat:Connect(function()
		local alive, c = isMyCharAlive()
		if not alive then State.currentHoverMob = nil return end
		clearKnockbackState(c)
		local mob = getNearestMob(1000)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, 15, true)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack("Blox Fruit", mob, State.useSkillsWhenFarming) end
		end
	end)
end
function stopFruitFarm() if Connections.fruitFarm then Connections.fruitFarm:Disconnect() Connections.fruitFarm=nil end State.fruitFarmActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() end

local masteryRunToken = 0

function getMasteryQuestUI()
	local pGui = player:FindFirstChild("PlayerGui")
	if not pGui then return nil, nil end
	local hudRoot = pGui:FindFirstChild("HUDRoot")
	local core = hudRoot and hudRoot:FindFirstChild("Root") and hudRoot.Root:FindFirstChild("HUD") and hudRoot.Root:FindFirstChild("CoreSafeArea")
	local qw = core and core:FindFirstChild("QuestWindow")
	if qw then return qw, qw:FindFirstChild("Title_1") end
	local main = pGui:FindFirstChild("Main")
	local oldQ = main and main:FindFirstChild("Quest")
	if oldQ then return oldQ, oldQ:FindFirstChild("Title", true) end
	return nil, nil
end

function startMasteryFarm()
	if State.masteryFarmActive then return end
	stopAllMobHoverModes("masteryFarm")
	resetMousePauseOnStart()
	masteryRunToken += 1
	local myToken = masteryRunToken
	local function aliveRun()
		return State.masteryFarmActive and masteryRunToken == myToken
	end

	State.masteryFarmActive = true
	State.currentQuestTarget = nil
	State.currentHoverMob = nil
	setNoclip(true)
	showNotification(T("notifSystem"), "Mastery Farm: " .. State.masteryTarget)

	task.spawn(function()
		local fishmanTravelActive = false
		local fishmanApproach = Vector3.new(4051.26, -4.01, -1818.87)
		local fishmanEntrance = Vector3.new(61163.85, 11.68, 1819.78)
		local lastQuestKey = nil

		while aliveRun() do
			local charAlive, char = isMyCharAlive()
			if not charAlive then
				State.currentHoverMob = nil
				task.wait(0.2)
				continue
			end
			clearKnockbackState(char)

			local sea = getCurrentSea()

			local dataFolder = player:FindFirstChild("Data")
			local levelValue = dataFolder and dataFolder:FindFirstChild("Level")
			local lvl = levelValue and ((levelValue:IsA("IntValue") or levelValue:IsA("NumberValue")) and levelValue.Value or nil)
			if not lvl then
				local pGui = player:FindFirstChild("PlayerGui")
				local hud = pGui and pGui:FindFirstChild("HUDRoot")
				local levelLabel = hud and hud:FindFirstChild("Level", true)
				if levelLabel and levelLabel:IsA("TextLabel") then lvl = tonumber(string.match(levelLabel.Text, "%d+")) end
			end
			if sea == 0 then
				State.currentHoverMob = nil
				showNotification(T("notifMastery"), "Не удалось определить море (PlaceId)")
				task.wait(2)
				continue
			end
			if not lvl then task.wait(1) continue end


			local seaMin, seaMax
			if sea == 1 then seaMin, seaMax = 0, 699
			elseif sea == 2 then seaMin, seaMax = 700, 1499
			else seaMin, seaMax = 1500, math.huge end
			local q
			for _, entry in ipairs(QUESTList) do
				if entry.MinLevel >= seaMin and entry.MinLevel <= seaMax and lvl >= entry.MinLevel and lvl <= entry.MaxLevel then
					q = entry
					break
				end
			end
			if not q then
				State.currentHoverMob = nil
				showNotification(T("notifMastery"), "Квест для этого моря и уровня не найден: " .. tostring(lvl))
				task.wait(2)
				continue
			end


			local hrp = char:FindFirstChild("HumanoidRootPart")
			if q.Name == "FishmanQuest" then
				if not hrp or hrp.Position.X < 50000 then
					State.currentHoverMob = nil
					if not flyToSync(fishmanApproach, aliveRun) then
						if not aliveRun() then break end
						task.wait(0.4)
						continue
					end
					if not aliveRun() then break end
					pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", fishmanEntrance) end)
					local deadline = tick() + 8
					repeat
						task.wait(0.2)
						hrp = nil
						local cc = player.Character
						hrp = cc and cc:FindFirstChild("HumanoidRootPart")
					until not aliveRun() or (hrp and hrp.Position.X > 50000) or tick() >= deadline
					if not aliveRun() then break end
					if not hrp or hrp.Position.X < 50000 then task.wait(0.8) continue end
				end
				fishmanTravelActive = true
			elseif fishmanTravelActive then
				fishmanTravelActive = false
				local resetHum = char:FindFirstChildOfClass("Humanoid")
				if resetHum then pcall(function() resetHum.Health = 0 end) end
				local deadline = tick() + 12
				repeat task.wait(0.2) until not aliveRun() or (player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChildOfClass("Humanoid") and player.Character:FindFirstChildOfClass("Humanoid").Health > 0) or tick() >= deadline
				if not aliveRun() then break end
				continue
			end


			if q.SpawnLocation.Y < -500 then
				local current = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not current or current.Position.Y > -500 then
					State.currentHoverMob = nil
					if not enterSubmergedIsland(aliveRun) then
						if not aliveRun() then break end
						task.wait(1)
						continue
					end
				end
			end

			State.currentQuestTarget = q.Target
			State.currentHoverMob = nil
			local questGui, titleObj = getMasteryQuestUI()
			local questMatches = questGui and questGui.Visible and titleObj and titleObj:IsA("TextLabel") and titleObj.Text:lower():find(q.Target:lower(), 1, true)
			if not questMatches then
				if questGui and questGui.Visible then
					pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest") end)
					task.wait(0.25)
				end

				if not flyToSync(q.SpawnLocation, aliveRun) then
					if not aliveRun() then break end
					task.wait(0.4)
					continue
				end
				if not aliveRun() then break end
				pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q.Name, q.Stage) end)
				local took = false
				for _ = 1, 15 do
					task.wait(0.15)
					if not aliveRun() then break end
					questGui, titleObj = getMasteryQuestUI()
					if questGui and questGui.Visible and titleObj and titleObj:IsA("TextLabel") and titleObj.Text:lower():find(q.Target:lower(), 1, true) then
						took = true
						break
					end
				end
				if not aliveRun() then break end
				if not took then
					showNotification(T("notifMastery"), "Не удалось взять " .. q.Name .. " — повторяю")
					task.wait(0.8)
					continue
				end
			end

			lastQuestKey = tostring(sea) .. ":" .. q.Name .. ":" .. tostring(q.Stage)
			local targetSet = {[q.Target] = true}
			local tracked, counted = {}, {}
			local killedCount = 0
			local lastAtk = 0
			local questFinished = false

			while aliveRun() and not questFinished do
				local okChar, cAlive, root = isMyCharAlive()
				if not okChar then
					State.currentHoverMob = nil
					task.wait(0.2)
					break
				end
				clearKnockbackState(cAlive)

				questGui = select(1, getMasteryQuestUI())
				if (questGui and not questGui.Visible) or killedCount >= q.Count then
					questFinished = true
					break
				end

				if q.SpawnLocation.Y < -500 and root.Position.Y > -500 then
					State.currentHoverMob = nil
					if enterSubmergedIsland(aliveRun) and aliveRun() then
						flyToSync(q.SpawnLocation, aliveRun)
					end
					continue
				end

				local enemies = Workspace:FindFirstChild("Enemies")
				if enemies then
					for _, enemy in ipairs(enemies:GetChildren()) do
						local enemyHum = enemy:FindFirstChildOfClass("Humanoid")
						if targetSet[enemy.Name] and enemyHum and enemyHum.Health > 0 and not tracked[enemy] then
							tracked[enemy] = true
							enemyHum.Died:Connect(function()
								if not counted[enemy] then killedCount += 1 counted[enemy] = true end
								tracked[enemy] = nil
							end)
						end
					end
				end

				local mob = findNearestMobByTable(targetSet)
				local mobHum = mob and mob:FindFirstChildOfClass("Humanoid")
				local mobRoot = mob and mob:FindFirstChild("HumanoidRootPart")
				if mobHum and mobHum.Health > 0 and mobRoot then
					State.currentHoverMob = mob
					local distance = (root.Position - mobRoot.Position).Magnitude
					if distance > 200 then

						flyToSync(mobRoot.Position, function()
							return aliveRun() and mob.Parent ~= nil and mobHum.Health > 0
						end, 15)
					else
						flyToTarget(mob, 15, State.masteryTarget == "Blox Fruit" or State.masteryTarget == "Gun")
						if tick() - lastAtk >= 0.1 then
							lastAtk = tick()
							local keepRatio = (100 - State.hpDrainPercent) / 100
						local hpRatio = mobHum.Health / math.max(mobHum.MaxHealth, 1)
						local tc = State.masteryTarget
						if tc == "Melee" or tc == "Sword" then
							equipCategory(tc)
							attackTarget(mob)
						elseif tc == "Blox Fruit" then
							if hpRatio > keepRatio and State.mainWeapon ~= "Blox Fruit" then
								performCategoryAttack(State.mainWeapon, mob, false)
							else
								local eq = equipCategory("Blox Fruit")
								if eq then
									if hasFruitM1(eq) and not State.isPressingSkill then attackTarget(mob) end
									useNextSelectedSkill(eq, mobRoot)
								else
									showNotification(T("notifMastery"), T("notifNoFruit"))
									task.wait(1)
								end
							end
						elseif tc == "Gun" then
							if hpRatio > keepRatio and State.mainWeapon ~= "Gun" then
								performCategoryAttack(State.mainWeapon, mob, false)
							else
								local gt = equipCategory("Gun")
								if gt then attackWithGun(gt, mob, true) end
							end
						end
						RunService.Heartbeat:Wait()
					end
					end
				else
					State.currentHoverMob = nil

					local goal = q.SpawnLocation + Vector3.new(0, 25, 0)
					local delta = goal - root.Position
					if delta.Magnitude > 120 then
						flyToSync(q.SpawnLocation, aliveRun)
					else
						local dt = RunService.Heartbeat:Wait()
						if delta.Magnitude > 0.01 then root.CFrame = CFrame.new(root.Position + delta.Unit * math.min(delta.Magnitude, MAX_FLIGHT_SPEED * dt)) end
						root.AssemblyLinearVelocity = Vector3.zero
					end
				end
			end
			task.wait(0.1)
		end

		if masteryRunToken == myToken then
			State.masteryFarmActive = false
			State.currentQuestTarget = nil
			State.currentHoverMob = nil
			updateNoclipState()
			disableShiftLockIfIdle()
		end
	end)
end
function stopMasteryFarm() masteryRunToken += 1 if Connections.masteryFarm then Connections.masteryFarm:Disconnect() Connections.masteryFarm=nil end State.masteryFarmActive=false State.currentQuestTarget=nil State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() showNotification(T("notifSystem"), T("notifMasteryStop")) end

function startRaidHover()
	if State.raidHoverActive then return end
	State.raidHoverActive = true
	resetMousePauseOnStart()
	setNoclip(true)
	local lastAtk = 0
	Connections.raidHover = RunService.Heartbeat:Connect(function()
		local alive, c = isMyCharAlive()
		if not alive then State.currentHoverMob = nil return end
		clearKnockbackState(c)
		local mob = getNearestMob(1100)
		State.currentHoverMob = mob
		if mob and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
			flyToTarget(mob, 15, true)
			if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming) end
		end
	end)
end
function stopRaidHover() if Connections.raidHover then Connections.raidHover:Disconnect() Connections.raidHover=nil end State.raidHoverActive=false State.currentHoverMob=nil updateNoclipState() disableShiftLockIfIdle() end

function getPlayerLevel()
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

function getQuestUI()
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

function startQuestFarm()
	if State.isQuestFarming then return end
	SessionIds.quest += 1
	local myId = SessionIds.quest
	local function aliveRun() return State.isQuestFarming and SessionIds.quest == myId end

	State.isQuestFarming = true
	setNoclip(true)
	resetMousePauseOnStart()
	showNotification(T("notifSystem"), T("notifQuestStart"))
	task.spawn(function()
		local fishmanTravelActive = false
		local fishmanApproach = Vector3.new(4051.26, -4.01, -1818.87)
		local fishmanEntrance = Vector3.new(61163.85, 11.68, 1819.78)
		while aliveRun() do
			local alive = isMyCharAlive()
			if not alive then State.currentHoverMob = nil task.wait(0.2) continue end

			local lvl = getPlayerLevel()
			if not lvl then showNotification(T("notifQuest"), T("notifNoLevel")) task.wait(2) continue end
			local currentSea = getCurrentSea()
			local q = getQuestForCurrentSea(lvl)
			if not q then
				State.currentHoverMob = nil
				showNotification(T("notifQuest"), "Квест для текущего моря не найден: Sea " .. tostring(currentSea) .. ", Level " .. tostring(lvl))
				task.wait(2)
				continue
			end


			local currentChar = player.Character
			local submergedHrp = currentChar and currentChar:FindFirstChild("HumanoidRootPart")
			local currentPos = submergedHrp and submergedHrp.Position


			local function isSubmergedPosition(pos)
				if not pos then return false end
				local dx = pos.X - 61163.67
				local dz = pos.Z - 1819.42
				return (dx * dx + dz * dz) <= (6000 * 6000)
			end
			local isInSubmergedWorld = isSubmergedPosition(currentPos)
			local isSubmergedQuest = string.sub(q.Name or "", 1, 14) == "SubmergedQuest"
			local questNeedsOtherIsland = not isSubmergedQuest
			if isInSubmergedWorld and questNeedsOtherIsland then
				State.currentHoverMob = nil
				local exitHumanoid = currentChar and currentChar:FindFirstChildOfClass("Humanoid")
				if exitHumanoid then
					pcall(function() exitHumanoid:ChangeState(Enum.HumanoidStateType.Dead) end)
					pcall(function() exitHumanoid.Health = 0 end)
				end
				pcall(function() currentChar:BreakJoints() end)
				local exitDeadline = tick() + 20
				local surfaced = false
				repeat
					task.wait(0.2)
					if not aliveRun() then break end
					local newChar = player.Character
					local newHrp = newChar and newChar:FindFirstChild("HumanoidRootPart")
					local newHum = newChar and newChar:FindFirstChildOfClass("Humanoid")
					if newChar ~= currentChar and newHrp and newHum and newHum.Health > 0 then
						local stillSubmerged = isSubmergedPosition(newHrp.Position)
						if not stillSubmerged then surfaced = true end
					end
				until surfaced or not aliveRun() or tick() >= exitDeadline
				if not aliveRun() then break end
				if not surfaced then
					showNotification(T("notifQuest"), "Ожидаю респавн на поверхности после выхода из Submerged Island")
					task.wait(1)
					continue
				end
				continue
			end


			if q.Name == "SkyExp1Quest" and q.Stage == 2 then
				local skyHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not skyHrp or skyHrp.Position.Y < 4000 then
					local lightApproach = Vector3.new(-4199.92, 1092.88, -370.29)
					if not flyToSync(lightApproach, aliveRun, 0) then
						if not aliveRun() then break end
						task.wait(0.5)
						continue
					end
					if not aliveRun() then break end

					local lightTool
					local function findLightTool()
						for _, container in ipairs({player.Character, player:FindFirstChild("Backpack")}) do
							if container then
								for _, item in ipairs(container:GetChildren()) do
									if item:IsA("Tool") and item.Name:lower():find("light", 1, true) then
										return item
									end
								end
							end
						end
						return nil
					end

					lightTool = findLightTool()
					local skyHum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
					if not lightTool or not skyHum then
						showNotification(T("notifQuest"), "Для перехода на Sky 2 нужен фрукт Light")
						task.wait(2)
						continue
					end

					if lightTool.Parent ~= player.Character then
						local equipped = pcall(function() skyHum:EquipTool(lightTool) end)
						if not equipped then task.wait(0.5) continue end
					end
					task.wait(0.35)
					if not aliveRun() then break end

					pcall(function()
						VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
						task.wait(0.12)
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
					end)

					local skyDeadline = tick() + 10
					repeat
						task.wait(0.2)
						skyHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
					until not aliveRun() or (skyHrp and skyHrp.Position.Y > 4000) or tick() >= skyDeadline
					if not aliveRun() then break end
					if not skyHrp or skyHrp.Position.Y < 4000 then
						showNotification(T("notifQuest"), "Light Z не перенёс на Sky 2 — повторяем")
						task.wait(1)
						continue
					end
				end
			end


			if q.Name == "FishmanQuest" then
				local fishmanHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not fishmanHrp or fishmanHrp.Position.X < 50000 then
					if not flyToSync(fishmanApproach, aliveRun) then
						if not aliveRun() then break end
						task.wait(0.5)
						continue
					end
					if not aliveRun() then break end
					pcall(function()
						ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", fishmanEntrance)
					end)
					local entranceDeadline = tick() + 8
					repeat
						task.wait(0.2)
						fishmanHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
					until not aliveRun() or (fishmanHrp and fishmanHrp.Position.X > 50000) or tick() >= entranceDeadline
					if not aliveRun() then break end
					if not fishmanHrp or fishmanHrp.Position.X < 50000 then
						showNotification(T("notifQuest"), "Не удалось попасть на остров Рыболюдей")
						task.wait(1)
						continue
					end
				end
				fishmanTravelActive = true
			elseif fishmanTravelActive then

				fishmanTravelActive = false
				local resetHumanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
				if resetHumanoid then resetHumanoid.Health = 0 end
				local respawnDeadline = tick() + 12
				repeat task.wait(0.2) until not aliveRun() or (player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChildOfClass("Humanoid") and player.Character:FindFirstChildOfClass("Humanoid").Health > 0) or tick() >= respawnDeadline
				if not aliveRun() then break end
			end

			State.currentQuestTarget = q.Target
			State.currentHoverMob = nil

			if q.SpawnLocation.Y < -500 then
				local hrpCheck = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not hrpCheck or hrpCheck.Position.Y > -500 then
					local okSub = enterSubmergedIsland(aliveRun)
					if not aliveRun() then break end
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
					if not aliveRun() then break end
					questGui, titleObj = getQuestUI()
					if questGui and questGui.Visible then took = true break end
				end
				if not aliveRun() then break end
				if questGui and not took then
					showNotification(T("notifQuest"), T("notifQuestRetry1") .. q.Name .. T("notifQuestRetry2"))
					task.wait(1.2) continue
				end
			end

			if not flyToSync(q.SpawnLocation, aliveRun) then
				if not aliveRun() then break end
				task.wait(0.2) continue
			end

			local targets = {[q.Target] = true}
			local count, tracked, counted, lastAtk = 0, {}, {}, 0

			while aliveRun() do
				local okChar, cAlive, hrp = isMyCharAlive()
				if not okChar then State.currentHoverMob = nil task.wait(0.2) break end

				questGui = select(1, getQuestUI())
				if questGui then
					if not questGui.Visible then task.wait(0.5) break end
				elseif count >= q.Count then
					task.wait(0.5) break
				end

				if q.SpawnLocation.Y < -500 and hrp.Position.Y > -500 then
					State.currentHoverMob = nil
					enterSubmergedIsland(aliveRun)
					if aliveRun() then flyToSync(q.SpawnLocation, aliveRun) end
					continue
				end

				local enemies = Workspace:FindFirstChild("Enemies")
				if enemies then
					for _, e in ipairs(enemies:GetChildren()) do
						local enemyHumanoid = e:FindFirstChild("Humanoid")
						if targets[e.Name] and enemyHumanoid and enemyHumanoid:IsA("Humanoid") and enemyHumanoid.Health > 0 and not tracked[e] then
							tracked[e] = true
							enemyHumanoid.Died:Connect(function()
								if not counted[e] then count += 1 counted[e] = true end
								tracked[e] = nil
							end)
						end
					end
				end

				local mob = findNearestMobByTable(targets)
				State.currentHoverMob = mob
				if mob and mob:FindFirstChild("HumanoidRootPart") then
					local mRoot = mob.HumanoidRootPart
					if (hrp.Position - mRoot.Position).Magnitude > 200 then
						clearKnockbackState(cAlive)
						local dt = RunService.Heartbeat:Wait()
						local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
						local d = goal - hrp.Position
						if d.Magnitude > 0.01 then hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt)) end
						hrp.AssemblyLinearVelocity = Vector3.zero
					else
						flyToTarget(mob, 15, State.mainWeapon == "Blox Fruit" or State.mainWeapon == "Gun")
						if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming) end
						RunService.Heartbeat:Wait()
					end
				else
					State.currentHoverMob = nil
					if (hrp.Position - q.SpawnLocation).Magnitude > 120 then
						flyToSync(q.SpawnLocation, aliveRun)
					else
						clearKnockbackState(cAlive)
						hrp.CFrame = CFrame.new(q.SpawnLocation + Vector3.new(0, 25, 0))
						hrp.AssemblyLinearVelocity = Vector3.zero
						RunService.Heartbeat:Wait()
					end
				end
			end
		end
		if SessionIds.quest == myId then
			State.isQuestFarming = false State.currentQuestTarget = nil State.currentHoverMob = nil updateNoclipState() disableShiftLockIfIdle()
		end
	end)
end
function stopQuestFarm()
	SessionIds.quest += 1
	State.isQuestFarming = false State.currentQuestTarget = nil State.currentHoverMob = nil stopFlight() updateNoclipState() disableShiftLockIfIdle()
	showNotification(T("notifSystem"), T("notifQuestStop"))
end

local SECOND_SEA_NPC = Vector3.new(4875.629, 9.224, 715.182)
local SECOND_SEA_DOOR = Vector3.new(1293.21, 24.00, -1361.13)

function clickScreenTopLeft()
	if not VirtualInputManager then return false end
	local ok = pcall(function()
		VirtualInputManager:SendMouseButtonEvent(1, 1, 0, true, game, 0)
		task.wait(0.05)
		VirtualInputManager:SendMouseButtonEvent(1, 1, 0, false, game, 0)
	end)
	return ok
end

function openMilitaryDetectiveDialogue()
	local npcFolder = Workspace:FindFirstChild("NPCs")
	local npc = npcFolder and npcFolder:FindFirstChild("Military Detective", true)
	local prompt = npc and npc:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt and fireproximityprompt then
		pcall(function() fireproximityprompt(prompt) end)
	else
		pcall(function()
			VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
			task.wait(0.08)
			VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
		end)
	end
	task.wait(0.35)
end

function fireMilitaryDetectiveTalk()
	local deadline = tick() + 8
	local button
	repeat
		local pg = player:FindFirstChild("PlayerGui")
		local dialogue = pg and pg:FindFirstChild("DialogueGui")
		local window = dialogue and dialogue:FindFirstChild("DialogueWindow")
		local options = window and window:FindFirstChild("OptionsList")
		local scroller = options and options:FindFirstChild("Scroller")
		local option = scroller and scroller:FindFirstChild("Option1")
		button = option and option:FindFirstChild("Button")
		if button and button:IsA("GuiButton") and button.Visible and button.Interactable then break end
		task.wait(0.15)
	until tick() >= deadline
	if not (button and button:IsA("GuiButton") and button.Visible and button.Interactable) then return false end

	local activated = pcall(function() button:Activate() end)
	if activated then
		task.wait(0.35)
		return true
	end

	local signalFired = false
	if type(firesignal) == "function" then
		local ok = pcall(firesignal, button.Activated)
		if ok then signalFired = true end
		if not signalFired then
			ok = pcall(firesignal, button.MouseButton1Click)
			if ok then signalFired = true end
		end
	end
	if signalFired then
		task.wait(0.35)
		return true
	end

	if type(getconnections) == "function" then
		local ok, connections = pcall(getconnections, button.Activated)
		if ok and type(connections) == "table" then
			for _, connection in ipairs(connections) do
				local fireMethod
				local functionValue
				pcall(function() fireMethod = connection.Fire end)
				pcall(function() functionValue = connection.Function end)
				if type(fireMethod) == "function" then
					local fired = pcall(fireMethod, connection)
					if fired then
						task.wait(0.35)
						return true
					end
				elseif type(functionValue) == "function" then
					local fired = pcall(functionValue)
					if fired then
						task.wait(0.35)
						return true
					end
				end
			end
		end
	end

	local clicked = pcall(function()
		local pos = button.AbsolutePosition
		local size = button.AbsoluteSize
		local x = math.floor(pos.X + size.X / 2)
		local y = math.floor(pos.Y + size.Y / 2)
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(0.06)
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end)
	if clicked then
		task.wait(0.35)
		return true
	end
	return false
end

function equipSecondSeaKey()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local backpack = player:FindFirstChild("Backpack")
	if not (hum and backpack) then return false end
	local keyTool
	for _, container in ipairs({char, backpack}) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") and item.Name:lower():find("key", 1, true) then keyTool = item break end
			end
		end
		if keyTool then break end
	end
	if not keyTool then return false end
	if keyTool.Parent ~= char then
		local ok = pcall(function() hum:EquipTool(keyTool) end)
		if not ok then return false end
	end
	return true
end

function findIceAdmiral()
	local enemies = Workspace:FindFirstChild("Enemies")
	if not enemies then return nil end
	for _, mob in ipairs(enemies:GetChildren()) do
		if mob.Name:lower():find("ice admiral", 1, true) then
			local hum = mob:FindFirstChildOfClass("Humanoid")
			local root = mob:FindFirstChild("HumanoidRootPart")
			if hum and root and hum.Health > 0 then return mob end
		end
	end
	return nil
end

function fightIceAdmiral(checkFn)
	local boss = findIceAdmiral()
	while checkFn() and not boss do
		task.wait(0.5)
		boss = findIceAdmiral()
	end
	if not boss or not checkFn() then return false end

	local nextAttackAt = 0
	while checkFn() and boss.Parent do
		local hum = boss:FindFirstChildOfClass("Humanoid")
		local root = boss:FindFirstChild("HumanoidRootPart")
		if not hum or hum.Health <= 0 then return true end
		if not root then task.wait(0.2) continue end

		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then task.wait(0.2) continue end
		flyToTarget(boss, 15, true)

		-- Используем только выбранное основное оружие; навыки не запускаем,
		-- чтобы не переключаться на другие категории и не цеплять игроков.
		if tick() >= nextAttackAt then
			performCategoryAttack(State.mainWeapon, boss, false, true, false)
			nextAttackAt = tick() + 0.18
		end
		task.wait(0.05)
	end
	return checkFn() and (not boss.Parent or (boss:FindFirstChildOfClass("Humanoid") and boss.Humanoid.Health <= 0))
end

function clickExactlyDialogueOption()
	local pg = player:FindFirstChild("PlayerGui")
	if not pg then return false end
	for _, obj in ipairs(pg:GetDescendants()) do
		if obj:IsA("GuiButton") and obj.Visible and obj.Interactable then
			local label = obj:IsA("TextButton") and obj.Text or ""
			if label == "" then
				local textObj = obj:FindFirstChildWhichIsA("TextLabel", true)
				label = textObj and textObj.Text or ""
			end
			if label:lower():find("exactly", 1, true) then
				return pcall(function() obj:Activate() end)
			end
		end
	end
	return false
end

function completeIceAdmiralDialogue(checkFn)
	if not checkFn() then return false end
	if not clickExactlyDialogueOption() then
		showNotification(T("notifError"), "Не удалось найти кнопку Exactly у Ice Admiral.")
		return false
	end
	task.wait(2)
	for i = 1, 17 do
		if not checkFn() then return false end
		clickScreenTopLeft()
		if i < 17 then task.wait(2) end
	end
	return checkFn()
end

function clickSea2Button(checkFn)
	local deadline = tick() + 20
	while (not checkFn or checkFn()) and tick() < deadline do
		local pg = player:FindFirstChild("PlayerGui")
		if pg then
			for _, obj in ipairs(pg:GetDescendants()) do
				if obj:IsA("GuiButton") and obj.Visible and obj.Interactable then
					local label = obj:IsA("TextButton") and obj.Text or ""
					if label == "" then
						local textObj = obj:FindFirstChildWhichIsA("TextLabel", true)
						label = textObj and textObj.Text or ""
					end
					if label:lower():gsub("%s+", "") == "sea2" then
						local ok = pcall(function() obj:Activate() end)
						if ok then return true end
					end
				end
			end
		end
		task.wait(0.25)
	end
	return false
end

function runSecondSeaStep(step)
	if State.secondSeaTransitionActive or getCurrentSea() ~= 1 then return end
	if step ~= "npc" and step ~= "door" and (getPlayerLevel() or 0) < 700 then
		showNotification(T("notifError"), "Для перехода во Второе море нужен 700 уровень.")
		return
	end
	State.secondSeaTransitionActive = true
	State.secondSeaResumeQuestFarm = State.isQuestFarming or State.secondSeaResumeQuestFarm
	if State.isQuestFarming then stopQuestFarm() end
	task.spawn(function()
		local function active() return State.secondSeaTransitionActive and getCurrentSea() == 1 end
		local function finish()
			State.secondSeaTransitionActive = false
			updateNoclipState()
			if State.secondSeaResumeQuestFarm and getCurrentSea() == 1 then
				State.secondSeaResumeQuestFarm = false
				task.wait(1)
				startQuestFarm()
			end
		end
		local ok = false

		if step == "npc" then
			ok = flyToSync(SECOND_SEA_NPC, active, 0)
			if ok then showNotification(T("notifQuest"), "Вы вернулись к Military Detective.") end
		elseif step == "door" then
			showNotification(T("notifQuest"), "Разговор с капитаном и ключ больше не нужны. Для перехода используйте этап «Убить босса» или «Начать с начала».")
			ok = true
		elseif step == "start" or step == "boss" then
			if flyToSync(SECOND_SEA_DOOR, active, 0) then
				showNotification(T("notifQuest"), "Ищу Ice Admiral. Атакую только основным оружием.")
				if fightIceAdmiral(active) and active() then
					showNotification(T("notifQuest"), "Ice Admiral побеждён. Завершаю диалог.")
					if completeIceAdmiralDialogue(active) and active() then
						showNotification(T("notifQuest"), "Ищу кнопку Sea 2 в игровом меню...")
						ok = clickSea2Button(active)
						if ok then
							showNotification(T("notifQuest"), "Нажал Sea 2. Ожидаю телепортацию...")
							local deadline = tick() + 30
							while State.secondSeaTransitionActive and tick() < deadline and getCurrentSea() == 1 do
								task.wait(0.25)
							end
							ok = getCurrentSea() == 2
						else
							showNotification(T("notifError"), "Не нашёл активную кнопку Sea 2. Открой Server Browser и повтори этап.")
						end
					end
				end
			end
		end

		if not ok and active() then
			showNotification(T("notifError"), "Этап не удалось завершить. Можно запустить его повторно.")
		elseif ok and getCurrentSea() == 2 then
			showNotification(T("notifQuest"), "Успешно перешли во Второе море!")
		end
		finish()
	end)
end

function runSecondSeaTransition()
	if State.secondSeaTransitionActive or State.secondSeaTransitionAttempted or not State.autoSecondSeaEnabled or getCurrentSea() ~= 1 then return end
	local level = getPlayerLevel()
	if not level or level < 700 then return end
	State.secondSeaTransitionAttempted = true
	runSecondSeaStep("start")
end

function startMaterialsFarm(matType)
	local md = MATERIALS[matType] if not md then return end
	SessionIds.material += 1
	local myId = SessionIds.material
	local function aliveRun() return State.isMaterialFarming and SessionIds.material == myId end

	State.isMaterialFarming = true setNoclip(true) resetMousePauseOnStart()
	showNotification(T("notifSystem"), T("notifMatStart"))
	task.spawn(function()
		while aliveRun() do
			if not isMyCharAlive() then State.currentHoverMob = nil task.wait(0.2) continue end
			State.currentHoverMob = nil
			if not flyToSync(md.spawnLocation, aliveRun) then
				if not aliveRun() then break end
				task.wait(0.2) continue
			end
			local lastAtk = 0
			while aliveRun() do
				local okChar, c, hrp = isMyCharAlive()
				if not okChar then State.currentHoverMob = nil task.wait(0.2) break end
				local mob = findNearestMobByTable(md.mobs)
				State.currentHoverMob = mob
				if mob and mob:FindFirstChild("HumanoidRootPart") then
					local mRoot = mob.HumanoidRootPart
					if (hrp.Position - mRoot.Position).Magnitude > 200 then
						clearKnockbackState(c)
						local dt = RunService.Heartbeat:Wait()
						local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
						local d = goal - hrp.Position
						if d.Magnitude > 0.01 then hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt)) end
						hrp.AssemblyLinearVelocity = Vector3.zero
					else
						flyToTarget(mob, 15, State.mainWeapon == "Blox Fruit" or State.mainWeapon == "Gun")
						if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming) end
						RunService.Heartbeat:Wait()
					end
				else task.wait(1) break end
			end
		end
		if SessionIds.material == myId then
			State.currentHoverMob = nil updateNoclipState() disableShiftLockIfIdle()
		end
	end)
end
function stopMaterialsFarm() SessionIds.material += 1 State.isMaterialFarming = false State.currentHoverMob=nil stopFlight() updateNoclipState() disableShiftLockIfIdle() showNotification(T("notifSystem"), T("notifMatStop")) end


function findHallowEssence()
	for _, container in ipairs({player.Character, player:FindFirstChild("Backpack")}) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") then
					local ln = item.Name:lower()
					if (ln:find("hallow") and ln:find("essence")) or (ln:find("hollow") and ln:find("essence")) then return item end
				end
			end
		end
	end
	return nil
end

function startBonesFarm()
	if State.isBonesFarming then return end
	SessionIds.bones += 1
	local myId = SessionIds.bones
	local function aliveRun() return State.isBonesFarming and SessionIds.bones == myId end

	State.isBonesFarming = true setNoclip(true) resetMousePauseOnStart()
	showNotification(T("notifSystem"), T("notifBonesStart"))

	local boneMobs = {["Reborn Skeleton"]=true, ["Living Zombie"]=true, ["Demonic Soul"]=true, ["Posessed Mummy"]=true}
	task.spawn(function()
		local lastAtk = 0

		while aliveRun() do
			local okChar, char, hrp, hum = isMyCharAlive()
			if not okChar then State.currentHoverMob = nil task.wait(0.2) continue end

			local boss = findMobBySubstring({"soul reaper"})
			if boss and boss:FindFirstChild("HumanoidRootPart") then
				State.currentHoverMob = boss
				local bRoot = boss.HumanoidRootPart
				if (hrp.Position - bRoot.Position).Magnitude > 200 then
					flyToSync(bRoot.Position, function() return aliveRun() and boss.Parent ~= nil end, 15)
				else
					flyToTarget(boss, 15, true)
					if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, boss, State.useSkillsWhenFarming) end
					RunService.Heartbeat:Wait()
				end
				continue
			end

			local essence = findHallowEssence()
			if essence then
				State.currentHoverMob = nil
				showNotification(T("notifSystem"), T("notifEssence"))
				if hum and essence.Parent ~= char then hum:EquipTool(essence) end
				flyToSync(POS.HALLOW_ALTAR, aliveRun, 2)
				if not aliveRun() then break end
				local tWait = tick()
				while aliveRun() and tick() - tWait < 2.5 do
					hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
					if hum and essence.Parent == player:FindFirstChild("Backpack") then hum:EquipTool(essence) end
					if findMobBySubstring({"soul reaper"}) or not findHallowEssence() then break end
					task.wait(0.2)
				end
				if aliveRun() and not findMobBySubstring({"soul reaper"}) then
					flyToSync(POS.SOUL_REAPER, aliveRun, 20)
					task.wait(1.5)
				end
				continue
			end


			local mob = findNearestMobByTable(boneMobs)
			State.currentHoverMob = mob
			if mob and mob:FindFirstChild("HumanoidRootPart") then
				local mRoot = mob.HumanoidRootPart
				if (hrp.Position - mRoot.Position).Magnitude > 200 then
					clearKnockbackState(char)
					local dt = RunService.Heartbeat:Wait()
					local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
					local d = goal - hrp.Position
					if d.Magnitude > 0.01 then hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt)) end
					hrp.AssemblyLinearVelocity = Vector3.zero
				else
					flyToTarget(mob, 15, true)
					if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming) end
					RunService.Heartbeat:Wait()
				end
			else
				State.currentHoverMob = nil
				if (hrp.Position - POS.HAUNTED_CASTLE).Magnitude > 140 then
					flyToSync(POS.HAUNTED_CASTLE, aliveRun, 25)
				else
					clearKnockbackState(char)
					hrp.CFrame = CFrame.new(POS.HAUNTED_CASTLE + Vector3.new(0, 25, 0))
					hrp.AssemblyLinearVelocity = Vector3.zero
					task.wait(0.3)
				end
			end
		end
		if SessionIds.bones == myId then
			State.isBonesFarming = false State.currentHoverMob = nil updateNoclipState() disableShiftLockIfIdle()
		end
	end)
end
function stopBonesFarm()
	SessionIds.bones += 1
	State.isBonesFarming = false State.currentHoverMob = nil stopFlight() updateNoclipState() disableShiftLockIfIdle()
	showNotification(T("notifSystem"), T("notifBonesStop"))
end


function startBonesRolling()
	if State.isBonesRolling then return end
	SessionIds.bonesShop += 1
	local myId = SessionIds.bonesShop
	State.isBonesRolling = true
	task.spawn(function()
		while State.isBonesRolling and SessionIds.bonesShop == myId do
			local ok, count, _, left = pcall(function()
				return ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Check")
			end)
			if ok and type(count) == "number" and type(left) == "number" and count >= 50 and left > 0 then
				local bought = pcall(function()
					ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
				end)
				if bought then showNotification(T("notifSystem"), T("notifBonesRoll")) end
				task.wait(1.5)
			else
				task.wait(5)
			end
		end
	end)
end

function stopBonesRolling()
	SessionIds.bonesShop += 1
	State.isBonesRolling = false
end


function findDroppedFruits()
	local fruits = {}
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("Tool") and obj.Name:lower():find("fruit", 1, true) then
			local handle = obj:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then
				table.insert(fruits, handle)
			end
		elseif obj.Name == "Ice Fruit" then
			local handle = obj:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then
				table.insert(fruits, handle)
			end
		end
	end
	return fruits
end

function startFruitPulling()
	if State.isFruitPulling then return end
	SessionIds.fruitPull += 1
	local myId = SessionIds.fruitPull
	State.isFruitPulling = true

	task.spawn(function()
		while State.isFruitPulling and SessionIds.fruitPull == myId do
			local character = player.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")

			if root then
				for _, handle in ipairs(findDroppedFruits()) do
					if not State.isFruitPulling or SessionIds.fruitPull ~= myId then
						break
					end

					pcall(function()
						handle.CFrame = root.CFrame
						handle.AssemblyLinearVelocity = Vector3.zero
						if firetouchinterest then
							firetouchinterest(root, handle, 0)
							task.wait(0.05)
							firetouchinterest(root, handle, 1)
						end
					end)
				end
			end

			task.wait(0.2)
		end
	end)
end

function stopFruitPulling()
	SessionIds.fruitPull += 1
	State.isFruitPulling = false
end


local CHRISTMAS_NPC_NAMES = {
	["Snowman"] = true,
	["Sweet Thief"] = true,
	["Raid Elf"] = true
}
local CHRISTMAS_GIFT_HITS = 3
local CHRISTMAS_GIFT_HIT_DELAY = 0.30
local CHRISTMAS_NPC_ATTACK_DELAY = 0.10
local christmasSeenMobs = {}
local christmasQueuedMobs = {}
local christmasMobQueue = {}

function getChristmasGiftParts()
	local gifts = {}
	local folder = Workspace:FindFirstChild("ChristmasGiftBoxes")
	if not folder then return gifts end
	for _, obj in ipairs(folder:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Name == "RibbonBody" then
			table.insert(gifts, obj)
		end
	end
	return gifts
end

function getNearestChristmasGift()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local nearest, bestDistance = nil, math.huge
	for _, gift in ipairs(getChristmasGiftParts()) do
		if gift.Parent then
			local distance = (gift.Position - root.Position).Magnitude
			if distance < bestDistance then nearest, bestDistance = gift, distance end
		end
	end
	return nearest
end

function getChristmasMobParts(model)
	if not model or not model:IsA("Model") then return nil, nil end
	local hum = model:FindFirstChildWhichIsA("Humanoid", true)
	local root = model:FindFirstChild("HumanoidRootPart", true)
	if hum and hum.Health > 0 and root and root:IsA("BasePart") then return hum, root end
	return nil, nil
end

function queueChristmasMob(model)
	if not model or christmasSeenMobs[model] or christmasQueuedMobs[model] or not CHRISTMAS_NPC_NAMES[model.Name] then return end
	local hum = getChristmasMobParts(model)
	if not hum then return end
	christmasSeenMobs[model] = true
	christmasQueuedMobs[model] = true
	table.insert(christmasMobQueue, model)
end

function findChristmasMobFromObject(obj)
	local current = obj
	while current and current ~= Workspace do
		if current:IsA("Model") and CHRISTMAS_NPC_NAMES[current.Name] then
			local hum = getChristmasMobParts(current)
			if hum then return current end
		end
		current = current.Parent
	end
	return nil
end

function aimAndClickChristmasGift(gift, runId)
	if not (State.isChristmasGiftFarming and SessionIds.christmasGift == runId and gift and gift.Parent) then return end
	local camera = Workspace.CurrentCamera
	if not camera then return end
	local cameraPosition = camera.CFrame.Position
	camera.CFrame = CFrame.lookAt(cameraPosition, gift.Position)
	local size = camera.ViewportSize
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(size.X / 2, size.Y / 2, 0, true, game, 0)
		task.wait(0.05)
		VirtualInputManager:SendMouseButtonEvent(size.X / 2, size.Y / 2, 0, false, game, 0)
	end)
end

function attackChristmasGift(gift, runId)
	for hit = 1, CHRISTMAS_GIFT_HITS do
		if not (State.isChristmasGiftFarming and SessionIds.christmasGift == runId and gift and gift.Parent) then return end
		aimAndClickChristmasGift(gift, runId)
		if hit < CHRISTMAS_GIFT_HITS then task.wait(CHRISTMAS_GIFT_HIT_DELAY) end
	end
end

function processChristmasMobQueue(runId)
	while State.isChristmasGiftFarming and SessionIds.christmasGift == runId and #christmasMobQueue > 0 do
		local mob = table.remove(christmasMobQueue, 1)
		christmasQueuedMobs[mob] = nil
		local hum, mobRoot = getChristmasMobParts(mob)
		if hum and mobRoot and mob.Parent then
			local arrived = flyToSync(mobRoot.Position, function()
				return State.isChristmasGiftFarming and SessionIds.christmasGift == runId and mob.Parent ~= nil and hum.Health > 0
			end, 15)
			if arrived then
				local lastAttack = 0
				while State.isChristmasGiftFarming and SessionIds.christmasGift == runId and mob.Parent and hum.Health > 0 do
					local currentHum, currentRoot = getChristmasMobParts(mob)
					if not currentHum or not currentRoot then break end
					local char = player.Character
					local root = char and char:FindFirstChild("HumanoidRootPart")
					if root then
						local desired = currentRoot.Position + Vector3.new(0, 15, 0)
						root.CFrame = CFrame.new(desired)
						root.AssemblyLinearVelocity = Vector3.zero
						root.AssemblyAngularVelocity = Vector3.zero
					end
					if tick() - lastAttack >= CHRISTMAS_NPC_ATTACK_DELAY then
						performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming)
						lastAttack = tick()
					end
					RunService.Heartbeat:Wait()
				end
			end
		end
	end
end

function startChristmasGiftFarm()
	if State.isChristmasGiftFarming then return end
	SessionIds.christmasGift = (SessionIds.christmasGift or 0) + 1
	local runId = SessionIds.christmasGift
	State.isChristmasGiftFarming = true
	table.clear(christmasSeenMobs)
	table.clear(christmasQueuedMobs)
	table.clear(christmasMobQueue)
	setNoclip(true)
	task.spawn(function()
		local scanConnection = Workspace.DescendantAdded:Connect(function(obj)
			if not State.isChristmasGiftFarming or SessionIds.christmasGift ~= runId then return end
			local model = findChristmasMobFromObject(obj)
			if model then task.defer(function() if State.isChristmasGiftFarming and SessionIds.christmasGift == runId and model.Parent then queueChristmasMob(model) end end) end
		end)
		local enemies = Workspace:FindFirstChild("Enemies")
		if enemies then
			for _, obj in ipairs(enemies:GetDescendants()) do
				if obj:IsA("Model") and CHRISTMAS_NPC_NAMES[obj.Name] then christmasSeenMobs[obj] = true end
			end
		end
		while State.isChristmasGiftFarming and SessionIds.christmasGift == runId do
			if #christmasMobQueue > 0 then processChristmasMobQueue(runId) end
			local gift = getNearestChristmasGift()
			if gift then
				local arrived = flyToSync(gift.Position, function()
					return State.isChristmasGiftFarming and SessionIds.christmasGift == runId and gift.Parent ~= nil
				end, 0)
				if arrived and State.isChristmasGiftFarming and SessionIds.christmasGift == runId and gift.Parent then
					attackChristmasGift(gift, runId)
					task.wait(0.5)
				end
			else
				task.wait(0.25)
			end
		end
		if scanConnection then scanConnection:Disconnect() end
		updateNoclipState()
	end)
end

function stopChristmasGiftFarm()
	SessionIds.christmasGift = (SessionIds.christmasGift or 0) + 1
	State.isChristmasGiftFarming = false
	table.clear(christmasMobQueue)
	table.clear(christmasQueuedMobs)
	updateNoclipState()
	disableShiftLockIfIdle()
end


function setCakeStatus(txt)
	State.cakeStatusText = txt
	if UIRefs.cakeStatusLbl and UIRefs.cakeStatusLbl.Parent then UIRefs.cakeStatusLbl.Text = txt end
end

function refreshCakeCountOnce()
	local ok, res = pcall(function() return ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner") end)
	if ok and res ~= nil then
		if type(res) == "number" then
			if res > 0 then setCakeStatus(string.format(T("cakeRemainFmt"), res)) return res, tostring(res)
			elseif res == 0 then setCakeStatus(T("cakePortalOpen")) return 0, "0" end
		end
		local clean = tostring(res):gsub("<[^>]+>", " "):gsub(",", "")
		local lower = clean:lower()
		local rem = tonumber(lower:match("defeat%s+(%d+)")) or tonumber(lower:match("(%d+)%s+more"))
			or tonumber(lower:match("(%d+)%s+enem")) or tonumber(lower:match("(%d+)%s+left")) or tonumber(lower:match("(%d+)"))
		if rem and rem > 0 then
			setCakeStatus(string.format(T("cakeRemainFmt"), rem)) return rem, clean
		elseif rem == 0 or ((lower:find("open") or lower:find("spawn")) and not lower:find("to open") and not lower:find("opens") and not lower:find("before")) then
			setCakeStatus(T("cakePortalOpen")) return 0, clean
		end
	end
	setCakeStatus(T("cakeUnknown"))
	return nil, nil
end

function findCakePortalParts()
	local found = {}
	local ok, parts = pcall(function() return Workspace:GetPartBoundsInRadius(POS.CAKE_PORTAL, 85) end)
	if ok and type(parts) == "table" then
		for _, obj in ipairs(parts) do
			if obj:IsA("BasePart") then
				local hasTouch = obj:FindFirstChildOfClass("TouchTransmitter") ~= nil
				local ln = obj.Name:lower()
				local pn = (obj.Parent and obj.Parent.Name:lower()) or ""
				if hasTouch or ln:find("portal") or pn:find("portal") then table.insert(found, obj) end
			end
		end
	end
	table.sort(found, function(a, b) return (a.Position - POS.CAKE_PORTAL).Magnitude < (b.Position - POS.CAKE_PORTAL).Magnitude end)
	return found
end

function enterCakePortal(checkFn)
	local portalParts = findCakePortalParts()
	local targetPos = (#portalParts > 0 and portalParts[1].Position) or POS.CAKE_PORTAL
	if not flyToSync(targetPos, checkFn, 0) then return end
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	if #portalParts == 0 then portalParts = findCakePortalParts() end

	if #portalParts > 0 then
		for _, pPart in ipairs(portalParts) do
			if not checkFn() then return end
			hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if not hrp then return end
			if firetouchinterest then
				pcall(function() firetouchinterest(hrp, pPart, 0) task.wait(0.05) firetouchinterest(hrp, pPart, 1) end)
			end
			for _, off in ipairs({Vector3.zero, Vector3.new(0,0,1.5), Vector3.new(0,0,-1.5), Vector3.new(1.5,0,0), Vector3.new(-1.5,0,0)}) do
				if not checkFn() then return end
				hrp.CFrame = CFrame.new(pPart.Position + off)
				hrp.AssemblyLinearVelocity = Vector3.zero
				RunService.Heartbeat:Wait()
				if findMobBySubstring({"cake prince", "dough king"}) or (hrp.Position - POS.CAKE_PORTAL).Magnitude > 150 then return end
			end
		end
	else
		for _, off in ipairs({Vector3.zero, Vector3.new(0,-1,0), Vector3.new(0,0,3), Vector3.new(0,0,-3), Vector3.new(3,0,0), Vector3.new(-3,0,0)}) do
			if not checkFn() then return end
			hrp.CFrame = CFrame.new(POS.CAKE_PORTAL + off)
			hrp.AssemblyLinearVelocity = Vector3.zero
			task.wait(0.1)
			if findMobBySubstring({"cake prince", "dough king"}) or (hrp.Position - POS.CAKE_PORTAL).Magnitude > 150 then return end
		end
	end
end

function startCakeFarm()
	if State.isCakeFarming then return end
	SessionIds.cake += 1
	local myId = SessionIds.cake
	local function aliveRun() return State.isCakeFarming and SessionIds.cake == myId end

	State.isCakeFarming = true State.cakeRemaining = nil setNoclip(true) resetMousePauseOnStart()
	showNotification(T("notifSystem"), T("notifCakeStart"))
	local cakeMobs = {["Cookie Crafter"]=true, ["Cake Guard"]=true, ["Baking Staff"]=true, ["Head Baker"]=true}

	task.spawn(function()
		while aliveRun() do
			local rem = refreshCakeCountOnce()
			if rem ~= nil then State.cakeRemaining = rem end
			task.wait(2.5)
		end
	end)

	task.spawn(function()
		local lastPortalAttempt, lastAtk = 0, 0
		while aliveRun() do
			local okChar, char, hrp = isMyCharAlive()
			if not okChar then State.currentHoverMob = nil task.wait(0.2) continue end

			local boss = findMobBySubstring({"cake prince", "dough king"})
			if boss and boss:FindFirstChild("HumanoidRootPart") then
				setCakeStatus(T("cakeBossActive"))
				State.currentHoverMob = boss
				local bRoot = boss.HumanoidRootPart
				if (hrp.Position - bRoot.Position).Magnitude > 220 then
					flyToSync(bRoot.Position, function() return aliveRun() and boss.Parent ~= nil end, 15)
				else
					flyToTarget(boss, 15, true)
					if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, boss, State.useSkillsWhenFarming) end
					RunService.Heartbeat:Wait()
				end
				continue
			end

			if State.cakeRemaining == 0 and (tick() - lastPortalAttempt >= 4) then
				lastPortalAttempt = tick()
				showNotification(T("notifSystem"), T("notifCakePortal"))
				task.spawn(function() pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true) end) end)
				task.wait(0.35)
				enterCakePortal(aliveRun)
				task.wait(1.2)
				continue
			end

			local mob = findNearestMobByTable(cakeMobs)
			State.currentHoverMob = mob
			if mob and mob:FindFirstChild("HumanoidRootPart") then
				local mRoot = mob.HumanoidRootPart
				if (hrp.Position - mRoot.Position).Magnitude > 200 then
					clearKnockbackState(char)
					local dt = RunService.Heartbeat:Wait()
					local goal = Vector3.new(mRoot.Position.X, mRoot.Position.Y + 15, mRoot.Position.Z)
					local d = goal - hrp.Position
					if d.Magnitude > 0.01 then hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, MAX_FLIGHT_SPEED * dt)) end
					hrp.AssemblyLinearVelocity = Vector3.zero
				else
					flyToTarget(mob, 15, true)
					if tick() - lastAtk >= 0.1 then lastAtk = tick() performCategoryAttack(State.mainWeapon, mob, State.useSkillsWhenFarming) end
					RunService.Heartbeat:Wait()
				end
			else
				State.currentHoverMob = nil
				if (hrp.Position - POS.CAKE_ISLAND).Magnitude > 180 then
					flyToSync(POS.CAKE_ISLAND, aliveRun, 25)
				else
					clearKnockbackState(char)
					hrp.CFrame = CFrame.new(POS.CAKE_ISLAND + Vector3.new(0, 25, 0))
					hrp.AssemblyLinearVelocity = Vector3.zero
					task.wait(0.3)
				end
			end
		end
		if SessionIds.cake == myId then
			State.isCakeFarming = false State.cakeRemaining = nil State.currentHoverMob = nil updateNoclipState() disableShiftLockIfIdle()
		end
	end)
end
function stopCakeFarm()
	SessionIds.cake += 1
	State.isCakeFarming = false State.cakeRemaining = nil State.currentHoverMob = nil stopFlight() updateNoclipState() disableShiftLockIfIdle()
	showNotification(T("notifSystem"), T("notifCakeStop"))
end


function isRaidActiveUI()
	local active = false
	pcall(function()
		local main = player.PlayerGui:FindFirstChild("Main")
		if not main then return end
		local t1 = main:FindFirstChild("Timer")
		if t1 and t1:IsA("GuiObject") and t1.Visible then active = true return end
		local top = main:FindFirstChild("TopHUDList")
		local rt = top and top:FindFirstChild("RaidTimer")
		if rt and rt:IsA("GuiObject") and rt.Visible then active = true end
	end)
	return active
end

function isVisibleInTree(obj, stopAt)
	local cur = obj
	while cur and cur ~= stopAt do
		if cur:IsA("GuiObject") and not cur.Visible then return false end
		cur = cur.Parent
	end
	return true
end

function getIslandCenter(isl)
	if isl:FindFirstChild("Model") and isl.Model:IsA("Model") and isl.Model.PrimaryPart then return isl.Model.PrimaryPart.Position
	elseif isl:IsA("Model") and isl.PrimaryPart then return isl.PrimaryPart.Position end
	for _, o in ipairs(isl:GetDescendants()) do if o:IsA("BasePart") then return o.Position end end
	return nil
end

function hasMobsNearPos(pos, radius)
	local enemies = Workspace:FindFirstChild("Enemies")
	if not (enemies and pos) then return false end
	for _, e in ipairs(enemies:GetChildren()) do
		local hum = e:FindFirstChild("Humanoid")
		local er = e:FindFirstChild("HumanoidRootPart")
		if hum and hum:IsA("Humanoid") and hum.Health > 0 and er and (er.Position - pos).Magnitude <= (radius or 1500) then return true end
	end
	return false
end

function getNearbyRaidIslands(refPos)
	local rm = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("RaidMap")
	if not (rm and refPos) then return {} end
	local list = {}
	for _, c in ipairs(rm:GetChildren()) do
		local center = getIslandCenter(c)
		if center and (center - refPos).Magnitude <= 5000 then
			local n = tonumber(string.match(c.Name, "RaidIsland(%d+)")) or 99
			table.insert(list, { obj = c, num = n, pos = center, name = c.Name })
		end
	end
	table.sort(list, function(a, b) return a.num < b.num end)
	return list
end

function findMicrochip(unequipIfHeld)
	local char, bp = player.Character, player:FindFirstChild("Backpack")
	local found = nil
	for _, container in ipairs({char, bp}) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") and item.Name:lower():find("microchip") then found = item break end
			end
		end
		if found then break end
	end
	if found and unequipIfHeld and char and found.Parent == char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then hum:UnequipTools() end
		task.wait(0.15)
	end
	return found
end

function findCommonFruitInInventory()
	for _, container in ipairs({player:FindFirstChild("Backpack"), player.Character}) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") then
					local ln = item.Name:lower()
					for _, fid in ipairs(COMMON_FRUITS) do
						local word = fid:match("^[^%-]+"):lower()
						if ln:find(word, 1, true) and ln:find("fruit") then return item end
					end
				end
			end
		end
	end
	return nil
end

function ensureRaidChip(checkFn)
	if findMicrochip(true) then return true end
	local theme = State.selectedRaidTheme
	if not theme then return false end

	showNotification(T("notifRaid"), T("notifRaidBuy") .. theme)
	if not flyToSync(POS.SCIENTIST, checkFn, 3) then return false end
	task.wait(0.25)

	pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", theme) end)
	task.wait(0.45)
	if findMicrochip(true) then return true end
	if not State.useInventoryFruitForRaid then return false end

	local fruitTool = findCommonFruitInInventory()
	if not fruitTool then
		for _, fid in ipairs(COMMON_FRUITS) do
			if not checkFn() then return false end
			pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("LoadFruit", fid) end)
			task.wait(0.25)
			fruitTool = findCommonFruitInInventory()
			if fruitTool then break end
		end
	end

	if fruitTool then
		pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", theme) end)
		task.wait(0.4)
		if findMicrochip(true) then return true end
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum and fruitTool.Parent ~= player.Character then hum:EquipTool(fruitTool) task.wait(0.25) end
		pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", theme) end)
		task.wait(0.45)
		if findMicrochip(true) then return true end
	end
	return false
end

function physicalClickPart(part)
	local cam = Workspace.CurrentCamera
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not (cam and part and hrp) then return end

	local wasMainVis = UIRefs.mainFrame and UIRefs.mainFrame.Visible
	local wasMinVis = UIRefs.minFrame and UIRefs.minFrame.Visible
	if UIRefs.mainFrame then UIRefs.mainFrame.Visible = false end
	if UIRefs.minFrame then UIRefs.minFrame.Visible = false end

	local oldType, oldCF = cam.CameraType, cam.CFrame
	pcall(function()
		local dir = (hrp.Position - part.Position)
		if dir.Magnitude < 0.5 then dir = Vector3.new(0, 0, 5) end
		cam.CameraType = Enum.CameraType.Scriptable
		cam.CFrame = CFrame.lookAt(part.Position + dir.Unit * 4.5, part.Position)
		task.wait(0.15)
		local vp, onScreen = cam:WorldToViewportPoint(part.Position)
		if onScreen then
			moveScriptMouseTo(vp.X, vp.Y)
			task.wait(0.15)
			VirtualInputManager:SendMouseButtonEvent(vp.X, vp.Y, 0, true, game, 0)
			task.wait(0.1)
			VirtualInputManager:SendMouseButtonEvent(vp.X, vp.Y, 0, false, game, 0)
			task.wait(0.1)
		end
	end)

	cam.CameraType = oldType
	cam.CFrame = oldCF
	if UIRefs.mainFrame and UIRefs.mainFrame.Parent then UIRefs.mainFrame.Visible = wasMainVis end
	if UIRefs.minFrame and UIRefs.minFrame.Parent then UIRefs.minFrame.Visible = wasMinVis end
end

function clickRaidStartButton(checkFn)
	if not findMicrochip(true) then return false end
	task.spawn(function() pcall(function() player:RequestStreamAroundAsync(POS.BOAT_CASTLE) end) end)
	local bc = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Boat Castle")
	if not bc then
		flyToSync(POS.BOAT_CASTLE, checkFn, 5)
		bc = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Boat Castle")
	end
	if not bc then return false end

	local buttons = {}
	for _, summon in ipairs(bc:GetChildren()) do
		if summon.Name:lower():find("raidsummon") then
			local btn = summon:FindFirstChild("Button")
			local mainPart = btn and btn:FindFirstChild("Main")
			local mr = summon:FindFirstChild("MainRaid")
			local mrColor = mr and mr:FindFirstChild("Color")
			if mainPart then table.insert(buttons, { part = mainPart, frontPos = mrColor and mrColor.Position or nil }) end
		end
	end

	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		table.sort(buttons, function(a, b) return (a.part.Position - hrp.Position).Magnitude < (b.part.Position - hrp.Position).Magnitude end)
	end

	for _, b in ipairs(buttons) do
		if not checkFn() then return false end
		showNotification(T("notifRaid"), T("notifRaidLaunch"))
		local standPos = b.part.Position + Vector3.new(0, 0, 6)
		if b.frontPos then
			local d = (b.frontPos - b.part.Position)
			if d.Magnitude > 1 then standPos = b.part.Position + d.Unit * 6 end
		end
		if not flyToSync(standPos, checkFn, 0) then return false end
		findMicrochip(true)
		task.wait(0.25)

		for _ = 1, 3 do
			if not checkFn() then return false end
			physicalClickPart(b.part)
			task.wait(0.75)
			if (not findMicrochip(false)) or isRaidActiveUI() then break end
		end

		if (not findMicrochip(false)) or isRaidActiveUI() then
			showNotification(T("notifRaid"), T("notifRaidWaitTp"))
			local t0 = tick()
			while checkFn() and tick() - t0 < 20 do
				hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if hrp and #getNearbyRaidIslands(hrp.Position) > 0 then return true end
				task.wait(0.3)
			end
			return true
		end
	end
	return false
end

function startAutoRaid()
	if State.isAutoRaiding then return end
	if not State.selectedRaidTheme then showNotification(T("notifError"), T("noRaidSelected")) return end
	SessionIds.raid += 1
	local myId = SessionIds.raid
	local function aliveRun() return State.isAutoRaiding and SessionIds.raid == myId end

	State.isAutoRaiding = true setNoclip(true)
	showNotification(T("notifSystem"), T("notifRaidStart"))

	local raidClearedNum, notifConns, hookedLabels = 0, {}, {}
	local notifStack = nil
	pcall(function() notifStack = player.PlayerGui:WaitForChild("Notifications"):WaitForChild("NotificationStack") end)

	local function checkClearedLabel(obj)
		if obj and obj:IsA("TextLabel") and notifStack and isVisibleInTree(obj, notifStack) then
			local n = tonumber(obj.Text:gsub("<[^>]+>", ""):match("Island%s+#(%d+)%s+cleared"))
			if n and n > raidClearedNum then raidClearedNum = n end
		end
	end

	local function hookNotifObj(d)
		if hookedLabels[d] then return end
		hookedLabels[d] = true
		if d:IsA("TextLabel") then
			table.insert(notifConns, d:GetPropertyChangedSignal("Text"):Connect(function() checkClearedLabel(d) end))
			table.insert(notifConns, d:GetPropertyChangedSignal("Visible"):Connect(function() checkClearedLabel(d) end))
		elseif d:IsA("GuiObject") then
			table.insert(notifConns, d:GetPropertyChangedSignal("Visible"):Connect(function()
				for _, ch in ipairs(d:GetDescendants()) do checkClearedLabel(ch) end
			end))
		end
	end

	if notifStack then
		for _, d in ipairs(notifStack:GetDescendants()) do hookNotifObj(d) end
		table.insert(notifConns, notifStack.DescendantAdded:Connect(function(d) hookNotifObj(d) checkClearedLabel(d) end))
	end

	task.spawn(function()
		while aliveRun() do
			pcall(function()
				local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				local rm = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("RaidMap")
				if rm and hrp then
					for _, o in ipairs(rm:GetDescendants()) do
						if o:IsA("BasePart") and (o.Name:lower():find("lava") or o.Name:lower():find("magma")) and (o.Position - hrp.Position).Magnitude <= 5000 then
							o:Destroy()
						end
					end
				end
			end)
			task.wait(8)
		end
	end)

	task.spawn(function()
		local currentIslandNum, noMobAtCurrentSince = 0, nil
		while aliveRun() do
			if notifStack then for _, d in ipairs(notifStack:GetDescendants()) do checkClearedLabel(d) end end
			local okChar, _, hrp = isMyCharAlive()
			if not okChar then stopRaidHover() task.wait(0.5) continue end

			local nearby = getNearbyRaidIslands(hrp.Position)
			if #nearby == 0 then
				stopRaidHover()
				if currentIslandNum > 0 then showNotification(T("notifRaid"), T("notifRaidDone")) end
				currentIslandNum = 0 raidClearedNum = 0 noMobAtCurrentSince = nil
				if isRaidActiveUI() then task.wait(0.5) continue end
				if (hrp.Position - POS.BOAT_CASTLE).Magnitude > 1500 then
					if not flyToSync(POS.SCIENTIST, aliveRun, 5) then continue end
				end
				if not ensureRaidChip(aliveRun) then
					if aliveRun() then
						showNotification(T("notifError"), T("notifRaidNoChip"))
						State.isAutoRaiding = false
						if UIRefs.toggleUpdaters.autoRaid then UIRefs.toggleUpdaters.autoRaid(false) end
						saveConfig()
					end
					break
				end
				if not clickRaidStartButton(aliveRun) then task.wait(2) end
				continue
			end

			if currentIslandNum == 0 then
				local closest, bestDist = nearby[1], math.huge
				for _, isl in ipairs(nearby) do
					local d = (isl.pos - hrp.Position).Magnitude
					if d < bestDist then bestDist = d closest = isl end
				end
				currentIslandNum = closest.num noMobAtCurrentSince = nil
			end

			local curIsl, nextIsl = nil, nil
			for _, isl in ipairs(nearby) do
				if isl.num == currentIslandNum then curIsl = isl
				elseif isl.num > currentIslandNum and not nextIsl then nextIsl = isl end
			end
			if not curIsl and nextIsl then
				curIsl = nextIsl currentIslandNum = nextIsl.num nextIsl = nil
				for _, isl in ipairs(nearby) do if isl.num > currentIslandNum then nextIsl = isl break end end
			end
			if not curIsl then task.wait(0.5) continue end

			if raidClearedNum >= currentIslandNum then
				stopRaidHover() noMobAtCurrentSince = nil
				if nextIsl then
					showNotification(T("notifRaid"), tostring(currentIslandNum) .. T("notifIslandCleared"))
					currentIslandNum = nextIsl.num
					showNotification(T("notifRaid"), T("notifFlyingIsland") .. tostring(currentIslandNum ~= 99 and currentIslandNum or nextIsl.name))
					flyToSync(nextIsl.pos, aliveRun, 45)
					task.wait(0.4)
				else
					task.wait(0.5)
				end
				continue
			end

			if (hrp.Position - curIsl.pos).Magnitude > 900 then
				stopRaidHover()
				flyToSync(curIsl.pos, aliveRun, 45)
				task.wait(0.3)
				continue
			end

			if hasMobsNearPos(curIsl.pos, 1500) then
				noMobAtCurrentSince = nil
				if not State.raidHoverActive and aliveRun() then startRaidHover() end
				task.wait(0.35)
			else
				if nextIsl then
					if not noMobAtCurrentSince then noMobAtCurrentSince = tick() end
					if tick() - noMobAtCurrentSince >= 6 then
						stopRaidHover()
						currentIslandNum = nextIsl.num noMobAtCurrentSince = nil
						showNotification(T("notifRaid"), T("notifFlyingIsland") .. tostring(currentIslandNum ~= 99 and currentIslandNum or nextIsl.name))
						flyToSync(nextIsl.pos, aliveRun, 45)
					end
				else
					noMobAtCurrentSince = nil
				end
				task.wait(0.4)
			end
		end
		for _, c in ipairs(notifConns) do pcall(function() c:Disconnect() end) end
		if SessionIds.raid == myId then stopRaidHover() updateNoclipState() end
	end)
end
function stopAutoRaid() SessionIds.raid += 1 State.isAutoRaiding = false stopFlight() stopRaidHover() updateNoclipState() showNotification(T("notifSystem"), T("notifRaidStop")) end


local FISHING_CFG = {
	AUTO_CAST = true,
	AUTO_TURN_TO_WATER = true,
	PERFECT_SIZE = 0.92,
	CAST_TIMEOUT = 2.5,
	BITE_TIMEOUT = 25,
	POST_CATCH_WAIT = 5.0,
	CLICK_X = 5,
	CLICK_Y = 120,
	HOLD_MODE = false,
	LOOKAHEAD = 0.08,
	FISH_LEAD = 0.04,
	CLICK_HOLD = 0.025,
	CLICK_PAUSE = 0.01,
	DIALOGUE_DELAY = 0.25
}

local FishState = {
	isHolding = false, isCasting = false, isWaitingBite = false, isHooking = false, waitingPostCatch = false,
	activeCastX = nil, activeCastY = nil, savedCameraType = nil,
	savedAutoRotate = nil, facingTarget = nil,
	castStartTime = 0, postCatchTime = 0, lastBiteClick = 0, conns = {}, charHooked = nil
}

function setFishStatus(txt, keepNil)
	State.fishStatusText = keepNil and nil or txt
	if UIRefs.fishStatusLbl and UIRefs.fishStatusLbl.Parent then UIRefs.fishStatusLbl.Text = txt end
	if UIRefs.fishHudLbl and UIRefs.fishHudLbl.Parent then UIRefs.fishHudLbl.Text = txt end
end

function ensureFishHud(visible)
	local pGui = player:FindFirstChild("PlayerGui")
	if not pGui then return end
	local old = pGui:FindFirstChild("PidromaniaFishStatus")
	if not visible then
		if old then old:Destroy() end
		UIRefs.fishHudLbl = nil
		return
	end
	if old and UIRefs.fishHudLbl and UIRefs.fishHudLbl.Parent then return end
	if old then old:Destroy() end

	local fGui = mk("ScreenGui", {Name="PidromaniaFishStatus", ResetOnSpawn=false, IgnoreGuiInset=true, DisplayOrder=50}, pGui)
	local box = mk("Frame", {
		Size = UDim2.new(0, 260, 0, 38),
		Position = UDim2.new(0.5, -130, 0, 80),
		BackgroundColor3 = Color3.fromRGB(22, 24, 32),
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		Active = false
	}, fGui)
	mk("UICorner", {CornerRadius=UDim.new(0, 10)}, box)
	mk("UIStroke", {Thickness=1.5, Color=Color3.fromRGB(70, 130, 220)}, box)
	UIRefs.fishHudLbl = mk("TextLabel", {
		Size = UDim2.new(1, -16, 1, 0),
		Position = UDim2.new(0, 8, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextColor3 = Color3.fromRGB(255, 230, 150),
		Text = State.fishStatusText or T("fishWait"),
		TextTruncate = Enum.TextTruncate.AtEnd
	}, box)
end

function isFishingRodTool(tool)
	if not (tool and tool:IsA("Tool")) then return false end
	if tool:GetAttribute("InventoryCategory") == "Rod" then return true end
	if tool:GetAttribute("JobId") == "Fishing" then return true end
	if tool.ToolTip == "JobTool" and tool.Name:lower():find("rod", 1, true) then return true end
	return false
end

function findFishingRod()
	local char, bp = player.Character, player:FindFirstChild("Backpack")
	if char then for _, item in ipairs(char:GetChildren()) do if isFishingRodTool(item) then return item, true end end end
	if bp then for _, item in ipairs(bp:GetChildren()) do if isFishingRodTool(item) then return item, false end end end
	return nil, false
end

function ensureFishingRodEquipped()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (char and hum and hum.Health > 0) then return nil end
	clearKnockbackState(char)
	local rod, equipped = findFishingRod()
	if not rod then return nil end
	if not equipped then hum:EquipTool(rod) task.wait(0.2) end
	return rod
end


local FISH_BAIT_NAME = "Basic Bait"
function getFishingRemoteFunction(remoteName)
	local modules = ReplicatedStorage:FindFirstChild("Modules")
	local net = modules and modules:FindFirstChild("Net")
	return net and net:FindFirstChild(remoteName)
end

function loadBasicBait()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local commF = remotes and remotes:FindFirstChild("CommF_")
	if not (commF and commF:IsA("RemoteFunction")) then return false end
	local ok, result = pcall(function()
		return commF:InvokeServer("LoadItem", FISH_BAIT_NAME, {"Usables"})
	end)
	return ok and result ~= false
end

function ensureFishBait()
	if loadBasicBait() then return true end
	setFishStatus("Создание Basic Bait...")
	local craft = getFishingRemoteFunction("RF/Craft")
	if not (craft and craft:IsA("RemoteFunction")) then
		setFishStatus("Не найден RF/Craft")
		return false
	end
	local checked, checkResult = pcall(function()
		return craft:InvokeServer("Check", FISH_BAIT_NAME)
	end)
	if not checked or checkResult == false then
		setFishStatus("Не хватает ресурсов для Basic Bait")
		return false
	end
	local craftData = getFishingRemoteFunction("RF/GetCraftPlayerData")
	if craftData and craftData:IsA("RemoteFunction") then
		pcall(function() craftData:InvokeServer() end)
	end
	local crafted, result = pcall(function()
		return craft:InvokeServer("Craft", FISH_BAIT_NAME, 1, {})
	end)
	if not crafted or result == false then
		setFishStatus("Не удалось создать Basic Bait")
		return false
	end
	task.wait(0.25)
	local jobs = getFishingRemoteFunction("RF/JobsRemoteFunction")
	if jobs and jobs:IsA("RemoteFunction") then
		pcall(function() jobs:InvokeServer("FishingNPC", "Bait", "Check", "Fisherman") end)
	end
	task.wait(0.2)
	local equipped = loadBasicBait()
	if not equipped then setFishStatus("Basic Bait создана, но не экипировалась") end
	return equipped
end

function faceFishCharacterTo(targetPosition)
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (root and hum and targetPosition) then return false end
	if FishState.savedAutoRotate == nil then FishState.savedAutoRotate = hum.AutoRotate end
	hum.AutoRotate = false
	local target = Vector3.new(targetPosition.X, root.Position.Y, targetPosition.Z)
	if (target - root.Position).Magnitude < 0.1 then return false end
	root.CFrame = CFrame.lookAt(root.Position, target)
	FishState.facingTarget = targetPosition
	return true
end

function enforceFishFacing()
	if FishState.facingTarget then faceFishCharacterTo(FishState.facingTarget) end
end

function restoreFishCamera()
	local cam = Workspace.CurrentCamera
	if cam and FishState.savedCameraType then cam.CameraType = FishState.savedCameraType FishState.savedCameraType = nil end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum and FishState.savedAutoRotate ~= nil then hum.AutoRotate = FishState.savedAutoRotate end
	FishState.savedAutoRotate, FishState.facingTarget = nil, nil
end

function setFishHold(hold)
	if FishState.isHolding == hold then return end
	FishState.isHolding = hold
	VirtualInputManager:SendMouseButtonEvent(FISHING_CFG.CLICK_X, FISHING_CFG.CLICK_Y, 0, hold, game, 0)
end

function releaseAllFishMouse()
	setFishHold(false)
	if FishState.activeCastX and FishState.activeCastY then
		VirtualInputManager:SendMouseButtonEvent(FishState.activeCastX, FishState.activeCastY, 0, false, game, 0)
		FishState.activeCastX, FishState.activeCastY = nil, nil
	end
	restoreFishCamera()
end

function getReelingUI()
	local pGui = player:FindFirstChild("PlayerGui")
	local screenGui = pGui and pGui:FindFirstChild("Fishing_Reeling")
	if not screenGui or not screenGui.Enabled then return nil end
	local minigame = screenGui:FindFirstChild("Minigame")
	if not minigame or not minigame.Visible then return nil end
	local container = minigame:FindFirstChild("Container")
	if not container then return nil end
	local reelZone, fish = container:FindFirstChild("ReelZone"), container:FindFirstChild("Fish")
	if reelZone and fish then return minigame, container, reelZone, fish end
	return nil
end

function isCatchDialogueOpen()
	local pGui = player:FindFirstChild("PlayerGui")
	local dGui = pGui and pGui:FindFirstChild("DialogueGui")
	local dWin = dGui and dGui:FindFirstChild("DialogueWindow")
	local title = dWin and dWin:FindFirstChild("Title")
	return (dGui and dGui.Enabled and dWin and dWin.Visible and title and title.Text == player.Name) == true
end

function findLearnButton()
	local pGui = player:FindFirstChild("PlayerGui")
	if not pGui then return nil, nil end
	for _, gui in ipairs(pGui:GetChildren()) do
		if gui:IsA("ScreenGui") and gui.Enabled and gui.Name ~= "FishingDebuggerGui" and gui.Name ~= "FishIndex" and gui.Name ~= "PidromaniaFishStatus" then
			for _, obj in ipairs(gui:GetDescendants()) do
				if (obj:IsA("TextButton") or obj:IsA("TextLabel")) and isVisibleInTree(obj, gui) then
					if (obj.Text or ""):lower():match("^%s*(.-)%s*$") == "learn" then
						return gui, (obj:IsA("GuiButton") and obj or obj:FindFirstAncestorWhichIsA("GuiButton") or obj)
					end
				end
			end
		end
	end
	return nil, nil
end

function getCastFillFrame()
	local char = player.Character
	local castFolder = char and char:FindFirstChild("Fishing_Cast Meter")
	local castMeter = castFolder and castFolder:FindFirstChild("CastMeter")
	local bar = castMeter and castMeter:FindFirstChild("Bar")
	return castMeter, (bar and bar:FindFirstChild("Frame"))
end

function isWaterHit(hit, hrpY)
	if not hit then return false end
	if hrpY and hit.Position.Y > hrpY + 2 then return false end
	if hit.Material == Enum.Material.Ice or hit.Material == Enum.Material.Snow or hit.Material == Enum.Material.Glacier then return false end
	if hit.Material == Enum.Material.Water then return true end
	local inst = hit.Instance
	if not inst then return false end
	local lname = string.lower(inst.Name)
	if lname:find("ice", 1, true) or lname:find("snow", 1, true) then return false end
	if inst.Name == "WaterBase-Plane" or lname:find("water", 1, true) or lname:find("sea", 1, true) or lname:find("ocean", 1, true) then return true end
	local c = inst.Color
	return (not inst.CanCollide and c.B > c.R + 0.12 and c.B >= c.G * 0.88)
end

function findNearestWaterAndTurn()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local camera = Workspace.CurrentCamera
	if not hrp or not camera then return nil end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {char}
	params.IgnoreWater = false

	local origin = hrp.Position
	local waterPosition, bestDistance = nil, math.huge
	for _, radius in ipairs({8, 12, 16, 22, 30, 40, 52, 68, 85, 105}) do
		for angle = 0, 348, 12 do
			local radians = math.rad(angle)
			local direction = Vector3.new(math.cos(radians), 0, math.sin(radians))
			local sample = origin + direction * radius
			local hit = Workspace:Raycast(sample + Vector3.new(0, 12, 0), Vector3.new(0, -180, 0), params)
			if isWaterHit(hit, origin.Y) then
				local distance = (hit.Position - origin).Magnitude
				if distance < bestDistance then
					local chest = origin + Vector3.new(0, 2, 0)
					local obstruction = Workspace:Raycast(chest, hit.Position - chest, params)
					if not obstruction or isWaterHit(obstruction, origin.Y) then
						bestDistance, waterPosition = distance, hit.Position
					end
				end
			end
		end
		if waterPosition then break end
	end
	if not waterPosition then return nil end

	local flatTarget = Vector3.new(waterPosition.X, hrp.Position.Y, waterPosition.Z)
	local flatDirection = flatTarget - hrp.Position
	if flatDirection.Magnitude < 0.5 then return nil end
	if FISHING_CFG.AUTO_TURN_TO_WATER then faceFishCharacterTo(waterPosition) end

	if not FishState.savedCameraType then FishState.savedCameraType = camera.CameraType end
	camera.CameraType = Enum.CameraType.Scriptable
	local camDistance = math.clamp((camera.CFrame.Position - hrp.Position).Magnitude, 14, 24)
	local cameraPosition = hrp.Position - flatDirection.Unit * camDistance + Vector3.new(0, 9, 0)
	camera.CFrame = CFrame.lookAt(cameraPosition, waterPosition + Vector3.new(0, 1.5, 0))
	RunService.RenderStepped:Wait()
	if FISHING_CFG.AUTO_TURN_TO_WATER then enforceFishFacing() end

	camera = Workspace.CurrentCamera
	if not camera then restoreFishCamera() return nil end
	local viewport = camera.ViewportSize
	local screenPosition, onScreen = camera:WorldToViewportPoint(waterPosition)
	if not onScreen or screenPosition.Z <= 0 then restoreFishCamera() return nil end
	local minX = math.min(30, viewport.X * 0.1)
	local maxX = math.max(minX + 1, viewport.X - 30)
	local minY = math.min(70, viewport.Y * 0.15)
	local maxY = math.max(minY + 1, viewport.Y - 30)
	return math.clamp(screenPosition.X, minX, maxX), math.clamp(screenPosition.Y, minY, maxY)
end

function hookFishCharacter(char, myId)
	if not char or FishState.charHooked == char then return end
	FishState.charHooked = char
	local conn = char.DescendantAdded:Connect(function(obj)
		if not (State.isFishing and SessionIds.fish == myId) or not obj:IsA("ParticleEmitter") then return end
		local att = obj.Parent
		local head = att and att.Name == "Attachment" and att.Parent
		if not head or head.Name ~= "Head" then return end
		if not isFishingRodTool(char:FindFirstChildOfClass("Tool")) or getReelingUI() or FishState.isCasting then return end

		local now = os.clock()
		if now - FishState.lastBiteClick < 2 then return end
		FishState.lastBiteClick = now

		FishState.isWaitingBite = false
		FishState.isHooking = true
		setFishStatus(T("fishHooking"))
		task.wait(0.05)
		if State.isFishing and SessionIds.fish == myId then setFishHold(true) task.wait(0.05) setFishHold(false) end
		FishState.isHooking = false
	end)
	table.insert(FishState.conns, conn)
end

function stopFishFarm()
	SessionIds.fish += 1
	State.isFishing = false
	FishState.isCasting = false FishState.isWaitingBite = false FishState.isHooking = false FishState.waitingPostCatch = false
	FishState.charHooked = nil
	for _, c in ipairs(FishState.conns) do pcall(function() c:Disconnect() end) end
	table.clear(FishState.conns)
	releaseAllFishMouse()
	ensureFishHud(false)
	setFishStatus(T("fishWait"), true)
	updateNoclipState()
	showNotification(T("notifSystem"), T("fishStop"))
end

function startFishFarm()
	if State.isFishing then return end
	SessionIds.fish += 1
	local myId = SessionIds.fish
	local function aliveRun() return State.isFishing and SessionIds.fish == myId end

	State.isFishing = true
	FishState.isCasting = false FishState.isWaitingBite = false FishState.isHooking = false FishState.waitingPostCatch = false
	ensureFishHud(true)
	setFishStatus(T("fishWait"))
	showNotification(T("notifSystem"), T("fishStart"))

	if player.Character then hookFishCharacter(player.Character, myId) end
	table.insert(FishState.conns, player.CharacterAdded:Connect(function(char)
		FishState.isCasting = false FishState.isWaitingBite = false FishState.isHooking = false FishState.waitingPostCatch = false
		releaseAllFishMouse()
		if aliveRun() then hookFishCharacter(char, myId) end
	end))

	task.spawn(function()
		while aliveRun() do
			if not isMyCharAlive() then FishState.isCasting = false FishState.isWaitingBite = false releaseAllFishMouse() task.wait(0.3) continue end
			if FISHING_CFG.AUTO_CAST and not FishState.isCasting and not FishState.isWaitingBite and not FishState.isHooking and not getReelingUI() and not isCatchDialogueOpen() then
				if FishState.waitingPostCatch and (os.clock() - FishState.postCatchTime < FISHING_CFG.POST_CATCH_WAIT) then
					task.wait(0.2) continue
				end
				FishState.waitingPostCatch = false

				if ensureFishBait() and ensureFishingRodEquipped() then
					local wx, wy = findNearestWaterAndTurn()
					if wx and wy then
						FishState.isCasting = true
						setFishHold(false)
						FishState.activeCastX, FishState.activeCastY = wx, wy
						setFishStatus(T("fishCasting"))

						moveScriptMouseTo(wx, wy)
						task.wait(0.04)
						VirtualInputManager:SendMouseButtonEvent(wx, wy, 0, true, game, 0)

						local startHold, sawMeter = os.clock(), false
						while aliveRun() and isMyCharAlive() and (os.clock() - startHold < FISHING_CFG.CAST_TIMEOUT) do
							if FISHING_CFG.AUTO_TURN_TO_WATER then enforceFishFacing() end
							if getReelingUI() then break end
							local castMeter, fill = getCastFillFrame()
							if castMeter and castMeter.Enabled and fill then
								sawMeter = true
								if fill.Size.Y.Scale >= FISHING_CFG.PERFECT_SIZE then break end
							elseif not sawMeter and (os.clock() - startHold > 0.8) then
								break
							end
							RunService.RenderStepped:Wait()
						end

						VirtualInputManager:SendMouseButtonEvent(wx, wy, 0, false, game, 0)
						FishState.activeCastX, FishState.activeCastY = nil, nil
						restoreFishCamera()

						if aliveRun() and sawMeter then
							task.wait(0.35)
							if not getReelingUI() and not FishState.isHooking then
								FishState.isWaitingBite = true
								FishState.castStartTime = os.clock()
								setFishStatus(T("fishWaitingBite"))
							end
						elseif aliveRun() then
							setFishStatus(T("fishApproachWater"))
							task.wait(0.8)
						end
						FishState.isCasting = false
						task.wait(0.3)
					else
						setFishStatus(T("fishApproachWater"))
						task.wait(0.8)
					end
				else
					if not findFishingRod() then
						setFishStatus(T("fishNoRod"))
					end
					task.wait(1)
				end
			else
				if FishState.isWaitingBite and not getReelingUI() and not FishState.isHooking and (os.clock() - FishState.castStartTime > FISHING_CFG.BITE_TIMEOUT) then
					FishState.isWaitingBite = false
					setFishStatus(T("fishWait"))
				end
				task.wait(0.15)
			end
		end
	end)

	task.spawn(function()
		local prevZoneX, prevFishX, zoneVel, fishVel, lastTime, wasReeling = nil, nil, 0, 0, os.clock(), false
		while aliveRun() do
			if FishState.isHooking or FishState.isCasting then task.wait(0.05) continue end
			local minigame, _, reelZone, fish = getReelingUI()
			if minigame and reelZone and fish then
				FishState.isWaitingBite = false
				if not wasReeling then wasReeling = true setFishStatus(T("fishReeling")) end
				local now = os.clock()
				local dt = math.max(now - lastTime, 0.001)
				lastTime = now
				local zoneCenterX = reelZone.AbsolutePosition.X + reelZone.AbsoluteSize.X * 0.5
				local fishCenterX = fish.AbsolutePosition.X + fish.AbsoluteSize.X * 0.5
				if prevZoneX and prevFishX then
					zoneVel = zoneVel * 0.5 + ((zoneCenterX - prevZoneX) / dt) * 0.5
					fishVel = fishVel * 0.5 + ((fishCenterX - prevFishX) / dt) * 0.5
				else
					zoneVel, fishVel = 0, 0
				end
				prevZoneX, prevFishX = zoneCenterX, fishCenterX
				local needPushRight = (zoneCenterX + zoneVel * FISHING_CFG.LOOKAHEAD) < (fishCenterX + fishVel * FISHING_CFG.FISH_LEAD)
				if FISHING_CFG.HOLD_MODE then
					setFishHold(needPushRight) task.wait(0.015)
				else
					if needPushRight then
						setFishHold(true) task.wait(FISHING_CFG.CLICK_HOLD) setFishHold(false) task.wait(FISHING_CFG.CLICK_PAUSE)
					else
						setFishHold(false) task.wait(0.015)
					end
				end
			else
				if wasReeling then
					wasReeling = false FishState.waitingPostCatch = true FishState.postCatchTime = os.clock()
					setFishStatus(T("fishClosing"))
				end
				setFishHold(false) prevZoneX, prevFishX = nil, nil zoneVel, fishVel = 0, 0 lastTime = os.clock()
				task.wait(0.08)
			end
		end
		setFishHold(false)
	end)

	task.spawn(function()
		local closingDialogue = false
		while aliveRun() do
			if FishState.isHooking or FishState.isCasting or getReelingUI() then task.wait(0.1) continue end
			if isCatchDialogueOpen() then
				if not closingDialogue then closingDialogue = true setFishStatus(T("fishClosing")) end
				local learnGui, learnBtn = findLearnButton()
				if learnBtn and learnGui then
					local inset = learnGui.IgnoreGuiInset and Vector2.zero or GuiService:GetGuiInset()
					local cx = learnBtn.AbsolutePosition.X + learnBtn.AbsoluteSize.X * 0.5 + inset.X
					local cy = learnBtn.AbsolutePosition.Y + learnBtn.AbsoluteSize.Y * 0.5 + inset.Y
					moveScriptMouseTo(cx, cy)
					task.wait(0.02)
					VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
					task.wait(0.03)
					VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
					if type(firesignal) == "function" and learnBtn:IsA("GuiButton") then
						pcall(firesignal, learnBtn.MouseButton1Click)
						pcall(firesignal, learnBtn.Activated)
					end
					task.wait(FISHING_CFG.DIALOGUE_DELAY)
				else
					setFishHold(true) task.wait(0.03) setFishHold(false) task.wait(FISHING_CFG.DIALOGUE_DELAY)
				end
			else
				if closingDialogue then closingDialogue = false FishState.waitingPostCatch = false setFishStatus(T("fishWait")) end
				task.wait(0.1)
			end
		end
	end)
end


function getNearestPlayer(maxRadius)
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

function getNearestEnemyPlayerObj(maxRadius)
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

function startAimbot()
	if State.aimbotActive then return end
	State.aimbotActive = true
	Connections.aimbot = RunService.Heartbeat:Connect(function()
		local p, cam, head = getNearestPlayer(), Workspace.CurrentCamera, player.Character and player.Character:FindFirstChild("Head")
		if p and p:FindFirstChild("HumanoidRootPart") and cam and head then cam.CFrame = CFrame.lookAt(head.Position, p.HumanoidRootPart.Position) end
	end)
end
function stopAimbot() if Connections.aimbot then Connections.aimbot:Disconnect() Connections.aimbot=nil end State.aimbotActive=false end

function startStickToPlayer()
	if State.stickToPlayerActive then return end
	State.stickToPlayerActive = true
	Connections.stick = RunService.Heartbeat:Connect(function()
		local p, root = getNearestPlayer(), player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if p and p:FindFirstChild("HumanoidRootPart") and root then
			root.CFrame = CFrame.new(p.HumanoidRootPart.Position) root.AssemblyLinearVelocity = Vector3.zero root.AssemblyAngularVelocity = Vector3.zero
		end
	end)
end
function stopStickToPlayer() if Connections.stick then Connections.stick:Disconnect() Connections.stick=nil end State.stickToPlayerActive=false end

function restoreSavedTasksAfterPvp(snap)
	if not snap then return end
	task.spawn(function()
		while not isMyCharAlive() do task.wait(0.25) end
		if PvpState.active then return end
		suppressSave = true
		if snap.isFrozen then State.isFrozen = true freezePlayer() end
		if snap.isQuestFarming then startQuestFarm() end
		if snap.isMaterialFarming and State.selectedMaterialType then startMaterialsFarm(State.selectedMaterialType) end
		if snap.isBonesFarming then startBonesFarm() if UIRefs.toggleUpdaters.bonesFarm then UIRefs.toggleUpdaters.bonesFarm(true) end end
		if snap.isCakeFarming then startCakeFarm() if UIRefs.toggleUpdaters.cakeFarm then UIRefs.toggleUpdaters.cakeFarm(true) end end
		if snap.isAutoRaiding then startAutoRaid() if UIRefs.toggleUpdaters.autoRaid then UIRefs.toggleUpdaters.autoRaid(true) end end
		if snap.isFishing then startFishFarm() if UIRefs.toggleUpdaters.fishFarm then UIRefs.toggleUpdaters.fishFarm(true) end end
		if snap.masteryFarmActive then startMasteryFarm() if UIRefs.toggleUpdaters.masteryFarm then UIRefs.toggleUpdaters.masteryFarm(true) end
		elseif snap.mobFarmAboveActive then startMobFarmAbove() if UIRefs.toggleUpdaters.mobFarmAbove then UIRefs.toggleUpdaters.mobFarmAbove(true) end
		elseif snap.mobFarmBelowActive then startMobFarmBelow() if UIRefs.toggleUpdaters.mobFarmBelow then UIRefs.toggleUpdaters.mobFarmBelow(true) end
		elseif snap.fruitFarmActive then startFruitFarm() if UIRefs.toggleUpdaters.fruitFarm then UIRefs.toggleUpdaters.fruitFarm(true) end end
		suppressSave = false
		showNotification(T("notifPvp"), T("notifPvpEnd"))
	end)
end

function exitPvpDefense()
	if not PvpState.active then return end
	PvpState.active = false PvpState.target = nil
	if Connections.pvpLoop then Connections.pvpLoop:Disconnect() Connections.pvpLoop = nil end

	suppressSave = true
	local snap = PvpState.saved PvpState.saved = nil
	State.playerAttackEnabled = snap and snap.playerAttackEnabled or false
	State.weaponAttackEnabled = snap and snap.weaponAttackEnabled or false
	if not (snap and snap.aimbotActive) then stopAimbot() end
	if not (snap and snap.stickToPlayerActive) then stopStickToPlayer() end
	pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end)
	updateNoclipState() disableShiftLockIfIdle()
	suppressSave = false

	restoreSavedTasksAfterPvp(snap)
end

function enterPvpDefense(attackerPlayer)
	if not attackerPlayer or PvpState.active then
		if PvpState.active and attackerPlayer then PvpState.target = attackerPlayer PvpState.lastHitTime = tick() end
		return
	end
	suppressSave = true
	PvpState.saved = {
		isFrozen = State.isFrozen, isQuestFarming = State.isQuestFarming, isMaterialFarming = State.isMaterialFarming,
		isBonesFarming = State.isBonesFarming, isCakeFarming = State.isCakeFarming, isAutoRaiding = State.isAutoRaiding,
		isFishing = State.isFishing, mobFarmAboveActive = State.mobFarmAboveActive, mobFarmBelowActive = State.mobFarmBelowActive,
		fruitFarmActive = State.fruitFarmActive, masteryFarmActive = State.masteryFarmActive,
		playerAttackEnabled = State.playerAttackEnabled, weaponAttackEnabled = State.weaponAttackEnabled,
		aimbotActive = State.aimbotActive, stickToPlayerActive = State.stickToPlayerActive
	}

	if State.isQuestFarming then stopQuestFarm() end
	if State.isMaterialFarming then stopMaterialsFarm() end
	if State.isBonesFarming then stopBonesFarm() end
	if State.isCakeFarming then stopCakeFarm() end
	if State.isAutoRaiding then stopAutoRaid() end
	if State.isFishing then stopFishFarm() end
	stopAllMobHoverModes(nil)
	if State.isFrozen then State.isFrozen = false unfreezePlayer() end
	stopStickToPlayer() stopAimbot()
	suppressSave = false

	PvpState.active = true PvpState.target = attackerPlayer PvpState.lastHitTime = tick()
	setNoclip(true) State.playerAttackEnabled = true
	showNotification(T("notifPvp"), T("notifPvpAtk") .. attackerPlayer.DisplayName)

	local pvpCategories = {"Melee", "Blox Fruit", "Sword", "Gun"}
	local pvpCategoryIndex = 1
	local currentPvpCategory = pvpCategories[pvpCategoryIndex]
	local lastCategorySwitch = tick()
	local lastCategoryAttack = 0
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
		if not (attRoot and attHum and attHum.Health > 0 and myRoot and myHum and myHum.Health > 0) then exitPvpDefense() return end
		if (myRoot.Position - attRoot.Position).Magnitude > 450 and (tick() - PvpState.lastHitTime) > 3 then exitPvpDefense() return end

		clearKnockbackState(myChar)
		myRoot.CFrame = CFrame.lookAt((attRoot.CFrame * CFrame.new(0, 0, 3)).Position, attRoot.Position)
		myRoot.AssemblyLinearVelocity = Vector3.zero myRoot.AssemblyAngularVelocity = Vector3.zero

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

		if tick() - lastCategorySwitch >= 1.1 then
			pvpCategoryIndex = (pvpCategoryIndex % #pvpCategories) + 1
			currentPvpCategory = pvpCategories[pvpCategoryIndex]
			lastCategorySwitch = tick()
		end
		if not State.isPressingSkill and tick() - lastCategoryAttack >= 0.18 then
			lastCategoryAttack = tick()
			local tool = equipCategory(currentPvpCategory)
			if tool and tick() - State.lastEquipTime >= 0.25 then
				performCategoryAttack(currentPvpCategory, attChar, true, false, true)
			end
		end
	end)
end

function onCharacterAdded(char)
	if not char then return end
	local hum = char:WaitForChild("Humanoid", 10)
	if not hum then return end
	hum.Died:Connect(function() stopFlight() end)
	local lastHp = hum.Health
	hum.HealthChanged:Connect(function(newHp)
		if newHp < lastHp and State.autoPvpEnabled then
			local attacker = nil
			local creator = hum:FindFirstChild("creator")
			if creator and creator:IsA("ObjectValue") and creator.Value and creator.Value:IsA("Player") and creator.Value ~= player and not isFriendPlayer(creator.Value) then
				attacker = creator.Value
			end
			if not attacker then
				local nearMob = getNearestMob(40)
				if not nearMob then attacker = getNearestEnemyPlayerObj(160) end
			end
			if attacker then enterPvpDefense(attacker) end
		end
		lastHp = newHp
	end)
	if State.autoHakiEnabled then task.spawn(function() task.wait(0.8) ensureHakiEnabled() end) end
end
if player.Character then task.spawn(onCharacterAdded, player.Character) end
player.CharacterAdded:Connect(onCharacterAdded)
player.CharacterRemoving:Connect(stopFlight)

task.spawn(function()
	while true do
		task.wait(1.0)
		if State.autoHakiEnabled and not State.isPressingSkill and not PvpState.active then
			local c = player.Character
			local h = c and c:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and not isHakiEnabled() then ensureHakiEnabled() end
		end
	end
end)


function createToggleSwitch(parent, label, initialEnabled, onToggle, rowHeight)
	rowHeight = rowHeight or 45
	local sw = mk("Frame", {Size=UDim2.new(1,-15,0,rowHeight), Position=UDim2.new(0,7.5,0,0), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, parent)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, sw)
	mk("TextLabel", {Text=label, Size=UDim2.new(1,-90,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=rowHeight > 45 and 15 or 21, TextWrapped=rowHeight > 45, TextXAlignment=Enum.TextXAlignment.Left}, sw)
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

function createDropdownToggleRow(parent, labelText, btnText, initialEnabled, yPos, onBtnClick, onToggle)
	local row = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,yPos), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, parent)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, row)
	mk("TextLabel", {Text=labelText, Size=UDim2.new(0,210,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21, TextXAlignment=Enum.TextXAlignment.Left}, row)
	local btn = mk("TextButton", {Text=btnText, Size=UDim2.new(1,-310,0,34), Position=UDim2.new(0,230,0.5,-17), BackgroundColor3=Color3.fromRGB(78,84,112), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=18, TextTruncate=Enum.TextTruncate.AtEnd}, row)
	mk("UICorner", {CornerRadius=UDim.new(0,7)}, btn)
	btn.MouseButton1Click:Connect(onBtnClick)

	local bg = mk("Frame", {Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-67.5,0.5,-15), BackgroundColor3=Color3.fromRGB(80,80,90), BorderSizePixel=0}, row)
	mk("UICorner", {CornerRadius=UDim.new(0,15)}, bg)
	local knob = mk("Frame", {Size=UDim2.new(0,24,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, bg)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, knob)
	local isEn = initialEnabled
	local function upd()
		bg.BackgroundColor3 = isEn and Color3.fromRGB(50,100,255) or Color3.fromRGB(80,80,90)
		knob.BackgroundColor3 = isEn and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
		knob.Position = isEn and UDim2.new(1,-27,0.5,-12) or UDim2.new(0,3,0.5,-12)
	end
	upd()
	row.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			local mx = inp.Position.X
			if mx >= btn.AbsolutePosition.X and mx <= btn.AbsolutePosition.X + btn.AbsoluteSize.X then return end
			isEn = not isEn upd()
			onToggle(isEn, function(fs) isEn = fs upd() end)
			saveConfig()
		end
	end)
	return btn, function(s) isEn = s upd() end
end

function createStatusToggleRow(parent, labelText, statusText, initialEnabled, yPos, onToggle)
	local row = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,yPos), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, parent)
	mk("UICorner", {CornerRadius=UDim.new(0,9)}, row)
	mk("TextLabel", {Text=labelText, Size=UDim2.new(0,210,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21, TextXAlignment=Enum.TextXAlignment.Left}, row)
	local statusLbl = mk("TextLabel", {Text=statusText, Size=UDim2.new(1,-310,0,34), Position=UDim2.new(0,230,0.5,-17), BackgroundColor3=Color3.fromRGB(46,50,70), TextColor3=Color3.fromRGB(255,230,150), Font=Enum.Font.GothamBold, TextSize=18, TextTruncate=Enum.TextTruncate.AtEnd}, row)
	mk("UICorner", {CornerRadius=UDim.new(0,7)}, statusLbl)

	local bg = mk("Frame", {Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-67.5,0.5,-15), BackgroundColor3=Color3.fromRGB(80,80,90), BorderSizePixel=0}, row)
	mk("UICorner", {CornerRadius=UDim.new(0,15)}, bg)
	local knob = mk("Frame", {Size=UDim2.new(0,24,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, bg)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, knob)
	local isEn = initialEnabled
	local function upd()
		bg.BackgroundColor3 = isEn and Color3.fromRGB(50,100,255) or Color3.fromRGB(80,80,90)
		knob.BackgroundColor3 = isEn and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
		knob.Position = isEn and UDim2.new(1,-27,0.5,-12) or UDim2.new(0,3,0.5,-12)
	end
	upd()
	row.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			isEn = not isEn upd()
			onToggle(isEn, function(fs) isEn = fs upd() end)
			saveConfig()
		end
	end)
	return statusLbl, function(s) isEn = s upd() end
end

function createCategorySelector(parent, titleText, initialCat, yPos, onSelect)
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

function createPercentSlider(parent, titleText, minV, maxV, initV, yPos, onChanged)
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

function formatSkillsText()
	local t = {}
	for _, k in ipairs(SKILL_ORDER) do if State.selectedSkills[k] then table.insert(t, k) end end
	return T("selectSkillsBtn") .. ": " .. (#t>0 and table.concat(t, ", ") or T("skillsNone"))
end

function createSkillWindow()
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

function createMaterialWindow()
	if UIRefs.materialWindow then UIRefs.materialWindow:Destroy() UIRefs.materialWindow = nil return end
	local mw = mk("ScreenGui", {Name="MaterialSelector", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, player:WaitForChild("PlayerGui"))
	UIRefs.materialWindow = mw
	local f = mk("Frame", {Size=UDim2.new(0,300,0,399), Position=UDim2.new(0.5,-150,0.5,-199.5), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Active=true, Draggable=true}, mw)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, f)
	mk("TextLabel", {Text=T("materialWindowTitle"), Size=UDim2.new(1,-45,0,45), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamBold, TextSize=19.5, TextXAlignment=Enum.TextXAlignment.Left}, f)
	local xBtn = mk("TextButton", {Text="X", Size=UDim2.new(0,34,0,34), Position=UDim2.new(1,-40,0,5.5), BackgroundColor3=Color3.fromRGB(160,50,60), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=18}, f)
	mk("UICorner", {CornerRadius=UDim.new(0,7)}, xBtn)
	xBtn.MouseButton1Click:Connect(function() mw:Destroy() UIRefs.materialWindow=nil end)
	local scr = mk("ScrollingFrame", {Size=UDim2.new(1,-15,1,-52.5), Position=UDim2.new(0,7.5,0,45), CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=6, BackgroundTransparency=1}, f)
	local y = 0
	for mn, _ in pairs(MATERIALS) do
		local b = mk("TextButton", {Text=mn, Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(60,60,80), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=19.5}, scr)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
		b.MouseButton1Click:Connect(function()
			State.selectedMaterialType = mn saveConfig()
			if UIRefs.materialBtn and UIRefs.materialBtn.Parent then UIRefs.materialBtn.Text = mn end
			mw:Destroy() UIRefs.materialWindow = nil
		end)
		y += 52.5
	end
	scr.CanvasSize = UDim2.new(0,0,0,y)
end

function createRaidWindow()
	if UIRefs.raidWindow then UIRefs.raidWindow:Destroy() UIRefs.raidWindow = nil return end
	local rw = mk("ScreenGui", {Name="RaidSelector", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, player:WaitForChild("PlayerGui"))
	UIRefs.raidWindow = rw
	local f = mk("Frame", {Size=UDim2.new(0,300,0,399), Position=UDim2.new(0.5,-150,0.5,-199.5), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Active=true, Draggable=true}, rw)
	mk("UICorner", {CornerRadius=UDim.new(0,12)}, f)
	mk("TextLabel", {Text=T("raidWindowTitle"), Size=UDim2.new(1,-45,0,45), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,255), Font=Enum.Font.GothamBold, TextSize=19.5, TextXAlignment=Enum.TextXAlignment.Left}, f)
	local xBtn = mk("TextButton", {Text="X", Size=UDim2.new(0,34,0,34), Position=UDim2.new(1,-40,0,5.5), BackgroundColor3=Color3.fromRGB(160,50,60), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=18}, f)
	mk("UICorner", {CornerRadius=UDim.new(0,7)}, xBtn)
	xBtn.MouseButton1Click:Connect(function() rw:Destroy() UIRefs.raidWindow=nil end)
	local scr = mk("ScrollingFrame", {Size=UDim2.new(1,-15,1,-52.5), Position=UDim2.new(0,7.5,0,45), CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=6, BackgroundTransparency=1}, f)
	local y = 0
	for _, theme in ipairs(RAID_THEMES) do
		local b = mk("TextButton", {Text=theme, Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(60,60,80), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=19.5}, scr)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
		b.MouseButton1Click:Connect(function()
			State.selectedRaidTheme = theme saveConfig()
			if UIRefs.raidBtn and UIRefs.raidBtn.Parent then UIRefs.raidBtn.Text = theme end
			rw:Destroy() UIRefs.raidWindow = nil
		end)
		y += 52.5
	end
	scr.CanvasSize = UDim2.new(0,0,0,y)
end

function updateRadarClearText()
	if UIRefs.radarClearLbl and UIRefs.radarClearLbl.Parent then
		UIRefs.radarClearLbl.Text = string.format(T("radarClearFmt"), State.radarDistance)
	end
end

function initRadar()
	if _G.PidromaniaRadarConn then _G.PidromaniaRadarConn:Disconnect() _G.PidromaniaRadarConn = nil end
	local pGui = player:WaitForChild("PlayerGui")
	for _, v in ipairs(pGui:GetChildren()) do if v.Name == "PidromaniaRadar" then v:Destroy() end end
	local rGui = mk("ScreenGui", {Name="PidromaniaRadar", ResetOnSpawn=false, IgnoreGuiInset=true, Enabled=false}, pGui)
	local clearPill = mk("Frame", {Size=UDim2.new(0,240,0,28), Position=UDim2.new(0.5,-120,0,44), BackgroundColor3=Color3.fromRGB(20,24,28), BackgroundTransparency=0.25, BorderSizePixel=0}, rGui)
	mk("UICorner", {CornerRadius=UDim.new(1,0)}, clearPill)
	mk("UIStroke", {Thickness=1.5, Color=Color3.fromRGB(70,190,110)}, clearPill)
	UIRefs.radarClearLbl = mk("TextLabel", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Font=Enum.Font.GothamSemibold, TextSize=13, TextColor3=Color3.fromRGB(160,255,180), Text=string.format(T("radarClearFmt"), State.radarDistance)}, clearPill)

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
		local showRadar = State.alwaysShowRadar or isAnyFarmActive()
		rGui.Enabled = showRadar
		if not showRadar then return end

		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local cam = Workspace.CurrentCamera
		if not (hrp and cam) then for _, i in pairs(inds) do i.holder.Visible=false end clearPill.Visible=true return end
		local vp = cam.ViewportSize
		local cx, cy = vp.X*0.5, vp.Y*0.5
		local padX, padY = 52, 72
		local halfW, halfH = math.max(cx-padX, 80), math.max(cy-padY, 80)
		local anyVis = false
		local maxDist = State.radarDistance or 1000

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player then
				local pc = plr.Character
				local pr = pc and pc:FindFirstChild("HumanoidRootPart")
				local ph = pc and pc:FindFirstChild("Head")
				local phum = pc and pc:FindFirstChild("Humanoid")
				local dist = pr and (hrp.Position - pr.Position).Magnitude or math.huge
				if pr and phum and phum.Health > 0 and dist <= maxDist then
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

function applyPendingToggles()
	if pendingToggles.isFrozen then State.isFrozen = true freezePlayer() end
	if pendingToggles.bringMobsEnabled then startBringMobs() end
	if pendingToggles.aimbotActive then startAimbot() end
	if pendingToggles.stickToPlayerActive then startStickToPlayer() end
	if pendingToggles.isQuestFarming then startQuestFarm() end
	if State.autoSecondSeaEnabled and getCurrentSea() == 1 and (getPlayerLevel() or 0) >= 700 then task.spawn(runSecondSeaTransition) end
	if pendingToggles.isMaterialFarming and State.selectedMaterialType then startMaterialsFarm(State.selectedMaterialType) end
	if pendingToggles.isBonesFarming then startBonesFarm() end
	if pendingToggles.isCakeFarming then startCakeFarm() end
	if pendingToggles.isAutoRaiding and State.selectedRaidTheme then startAutoRaid() end
	if pendingToggles.isFishing then startFishFarm() end
	if pendingToggles.masteryFarmActive then startMasteryFarm()
	elseif pendingToggles.mobFarmAboveActive then startMobFarmAbove()
	elseif pendingToggles.mobFarmBelowActive then startMobFarmBelow()
	elseif pendingToggles.fruitFarmActive then startFruitFarm() end
	table.clear(pendingToggles)
end

function rebuildGUI(initialTab)
	if UIRefs.screenGuiMain then UIRefs.screenGuiMain:Destroy() end
	local pGui = player:WaitForChild("PlayerGui")
	for _, v in ipairs(pGui:GetChildren()) do if v.Name == "PidromaniaHub" then v:Destroy() end end

	local sg = mk("ScreenGui", {Name="PidromaniaHub", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, pGui)
	UIRefs.screenGuiMain = sg
	local mf = mk("Frame", {Size=UDim2.new(0,1200,0,750), Position=UDim2.new(0.5,-600,0.5,-375), BackgroundColor3=Color3.fromRGB(20,20,25), BorderSizePixel=0, Active=true}, sg)
	UIRefs.mainFrame = mf
	mk("UICorner", {CornerRadius=UDim.new(0,15)}, mf)

	local minF = mk("Frame", {Size=UDim2.new(0,150,0,45), Position=UDim2.new(0,10,0,10), BackgroundColor3=Color3.fromRGB(30,30,40), BorderSizePixel=0, Visible=false, Active=true, Draggable=true}, sg)
	UIRefs.minFrame = minF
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
			draggingHub = true dragStart = inp.Position startPos = mf.Position
		end
	end)
	local dConn1 = UserInputService.InputChanged:Connect(function(inp)
		if draggingHub and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local delta = inp.Position - dragStart
			mf.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	local dConn2 = UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then draggingHub = false end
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
		UIRefs.skillBtn=nil UIRefs.materialBtn=nil UIRefs.raidBtn=nil UIRefs.cakeStatusLbl=nil UIRefs.fishStatusLbl=nil
		UIRefs.subBtn=nil UIRefs.mfBtn=nil UIRefs.locBtns={} UIRefs.toggleUpdaters={}
	end

	local function showFloors()
		clr()
		mk("TextLabel", {Text=T("selectFloor"), Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		for i, d in ipairs(FLOORS) do
			local fn, seaKey, pid = d[1], d[2], d[3][1]
			local b = mk("TextButton", {Text=string.format(T("floorFmt"), fn, T(seaKey)), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,45+(i-1)*52.5), BackgroundColor3=Color3.fromRGB(60,60,80), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
			mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
			b.MouseButton1Click:Connect(function() flyTo(Vector3.new(0,100,0), function() pcall(function() TeleportService:Teleport(pid, player) end) end) end)
		end
		cc.CanvasSize = UDim2.new(0,0,0,#FLOORS*52.5+60)
	end

	local showSecondSeaSteps
	local function showFarm()
		clr()
		local y = 0
		mk("TextLabel", {Text=T("farm")..":", Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		y += 45

		local qSw = createToggleSwitch(cc, T("questFarmToggle"), State.isQuestFarming, function(en)
			if en then startQuestFarm() else stopQuestFarm() end
		end)
		qSw.Position = UDim2.new(0,7.5,0,y)
				y += 52.5

		if getCurrentSea() == 1 then
			local s2Sw = createToggleSwitch(cc, T("secondSeaQuestToggle"), State.autoSecondSeaEnabled, function(enabled)
				State.autoSecondSeaEnabled = enabled
				saveConfig()
				if enabled and (getPlayerLevel() or 0) >= 700 then task.spawn(runSecondSeaTransition) end
				if not enabled then
					State.secondSeaTransitionActive = false
					State.secondSeaTransitionAttempted = false
					if getCurrentSea() == 1 and State.secondSeaResumeQuestFarm then
						State.secondSeaResumeQuestFarm = false
						startQuestFarm()
					end
				end
			end, 60)
			s2Sw.Position = UDim2.new(0,7.5,0,y)
			y += 67.5
			local stepBtn = mk("TextButton", {Text="Выбрать этап перехода во Второе море", Size=UDim2.new(1,-15,0,42), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(65,85,125), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=17}, cc)
			mk("UICorner", {CornerRadius=UDim.new(0,9)}, stepBtn)
			stepBtn.MouseButton1Click:Connect(function() if showSecondSeaSteps then showSecondSeaSteps() end end)
			y += 52.5
		end

		if getCurrentSea() >= 2 then
			local rBtn, rUpd = createDropdownToggleRow(
				cc, T("autoRaidToggle"), State.selectedRaidTheme or T("selectRaidBtn"), State.isAutoRaiding, y,
				createRaidWindow,
				function(en, setVis)
					if en then
						if not State.selectedRaidTheme then
							showNotification(T("notifError"), T("noRaidSelected"))
							setVis(false)
						else
							startAutoRaid()
						end
					else
						stopAutoRaid()
					end
				end
			)
			UIRefs.raidBtn = rBtn
			UIRefs.toggleUpdaters.autoRaid = rUpd
			y += 52.5
		end

		UIRefs.materialBtn = createDropdownToggleRow(
			cc, T("materialFarmToggle"), State.selectedMaterialType or T("selectMaterialBtn"), State.isMaterialFarming, y,
			createMaterialWindow,
			function(en, setVis)
				if en then
					if not State.selectedMaterialType then
						showNotification(T("notifError"), T("noMaterialSelected"))
						setVis(false)
					else
						startMaterialsFarm(State.selectedMaterialType)
					end
				else
					stopMaterialsFarm()
				end
			end
		)
		y += 52.5

		if getCurrentSea() == 3 then
			local bSw, bUpd = createToggleSwitch(cc, T("bonesFarmToggle"), State.isBonesFarming, function(en)
				if en then startBonesFarm() else stopBonesFarm() end
			end)
			bSw.Position = UDim2.new(0,7.5,0,y)
			UIRefs.toggleUpdaters.bonesFarm = bUpd
			y += 52.5

			local cLbl, cUpd = createStatusToggleRow(
				cc, T("cakeFarmToggle"), State.cakeStatusText or T("cakeUnknown"), State.isCakeFarming, y,
				function(en)
					if en then startCakeFarm() else stopCakeFarm() end
				end
			)
			UIRefs.cakeStatusLbl = cLbl
			UIRefs.toggleUpdaters.cakeFarm = cUpd
			if not State.isCakeFarming then task.spawn(refreshCakeCountOnce) end
			y += 52.5
		end

		local fLbl, fUpd = createStatusToggleRow(
			cc, T("fishFarmToggle"), State.fishStatusText or T("fishWait"), State.isFishing, y,
			function(en)
				if en then startFishFarm() else stopFishFarm() end
			end
		)
		UIRefs.fishStatusLbl = fLbl
		UIRefs.toggleUpdaters.fishFarm = fUpd
		y += 52.5

		y = createCategorySelector(cc, T("masteryTargetTitle"), State.masteryTarget, y, function(c)
			State.masteryTarget = c
		end)
		y = createPercentSlider(cc, T("hpDrainTitle"), 50, 90, State.hpDrainPercent, y, function(v)
			State.hpDrainPercent = v
		end)
		local mSw, mUpd = createToggleSwitch(cc, T("masteryFarmToggle"), State.masteryFarmActive, function(en)
			if en then startMasteryFarm() else stopMasteryFarm() end
		end)
		mSw.Position = UDim2.new(0,7.5,0,y)
		UIRefs.toggleUpdaters.masteryFarm = mUpd
		y += 52.5

		cc.CanvasSize = UDim2.new(0,0,0,y+15)
	end

	showSecondSeaSteps = function()
		clr()
		mk("TextLabel", {Text="Этап перехода во Второе море", Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=19}, cc)
		local steps = {{"Начать с начала", "start"}, {"Открыть дверь (NPC + ключ)", "door"}, {"Убить босса + диалог + вернуться", "boss"}, {"Прилететь обратно к NPC", "npc"}}
		for i, item in ipairs(steps) do
			local b = mk("TextButton", {Text=item[1], Size=UDim2.new(1,-15,0,43), Position=UDim2.new(0,7.5,0,48+(i-1)*51), BackgroundColor3=Color3.fromRGB(60,75,105), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=17}, cc)
			mk("UICorner", {CornerRadius=UDim.new(0,9)}, b)
			b.MouseButton1Click:Connect(function()
				if State.secondSeaTransitionActive then showNotification(T("notifError"), "Этап уже выполняется.") return end
				runSecondSeaStep(item[2])
			end)
		end
		local back = mk("TextButton", {Text="Назад", Size=UDim2.new(1,-15,0,38), Position=UDim2.new(0,7.5,0,258), BackgroundColor3=Color3.fromRGB(75,75,85), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=17}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, back)
		back.MouseButton1Click:Connect(showFarm)
		cc.CanvasSize = UDim2.new(0,0,0,310)
	end

	local function showLocations()
		clr()
		mk("TextLabel", {Text=T("selectLocation"), Size=UDim2.new(1,0,0,37.5), BackgroundTransparency=1, TextColor3=Color3.fromRGB(200,200,255), Font=Enum.Font.GothamBold, TextSize=21}, cc)
		if getCurrentSea() ~= 3 then
			mk("TextLabel", {Text=T("noLocations"), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,48), BackgroundTransparency=1, TextColor3=Color3.fromRGB(220,220,230), Font=Enum.Font.GothamSemibold, TextSize=20}, cc)
			cc.CanvasSize = UDim2.new(0,0,0,105)
			return
		end
		local subBtn = mk("TextButton", {Text=T("submergeBtn"), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,45), BackgroundColor3=Color3.fromRGB(45,110,165), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, subBtn)
		UIRefs.subBtn = subBtn
		subBtn.MouseButton1Click:Connect(function() toggleLocationFlight("submarine") end)

		local mfBtn = mk("TextButton", {Text=T("mysteriousForceBtn"), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,97.5), BackgroundColor3=Color3.fromRGB(85,75,155), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, mfBtn)
		UIRefs.mfBtn = mfBtn
		mfBtn.MouseButton1Click:Connect(function() toggleLocationFlight("mysteriousForce") end)

		local yStart = 155
		local rows = math.ceil(#CUSTOM_LOCATIONS / 2)
		for i, loc in ipairs(CUSTOM_LOCATIONS) do
			local col = (i - 1) % 2
			local row = math.floor((i - 1) / 2)
			local btn = mk("TextButton", {
				Text = loc.name, Size = UDim2.new(0.5, -11, 0, 42),
				Position = UDim2.new(col * 0.5, col == 0 and 7.5 or 3.5, 0, yStart + row * 49),
				BackgroundColor3 = Color3.fromRGB(60, 60, 82), TextColor3 = Color3.fromRGB(240, 240, 255),
				Font = Enum.Font.GothamSemibold, TextSize = 19, TextTruncate = Enum.TextTruncate.AtEnd
			}, cc)
			mk("UICorner", {CornerRadius=UDim.new(0,9)}, btn)
			UIRefs.locBtns[loc.key] = btn
			btn.MouseButton1Click:Connect(function() toggleLocationFlight(loc.key, loc.pos) end)
		end

		refreshLocationButtons()
		cc.CanvasSize = UDim2.new(0, 0, 0, yStart + rows * 49 + 15)
	end

	local function showConvenience()
		clr()
		local y = 7.5
		local wSw = createToggleSwitch(cc, T("weaponAttackToggle"), State.weaponAttackEnabled, function(en) State.weaponAttackEnabled=en end) wSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local hakiSw = createToggleSwitch(cc, T("autoHakiToggle"), State.autoHakiEnabled, function(en) State.autoHakiEnabled=en if en then task.spawn(ensureHakiEnabled) end end) hakiSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local s1, u1 = createToggleSwitch(cc, T("mobFarmAboveToggle"), State.mobFarmAboveActive, function(en) if en then startMobFarmAbove() else stopMobFarmAbove() end end) s1.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.mobFarmAbove=u1 y+=52.5
		local s2, u2 = createToggleSwitch(cc, T("mobFarmBelowToggle"), State.mobFarmBelowActive, function(en) if en then startMobFarmBelow() else stopMobFarmBelow() end end) s2.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.mobFarmBelow=u2 y+=52.5
		local s3, u3 = createToggleSwitch(cc, T("fruitFarmToggle"), State.fruitFarmActive, function(en) if en then startFruitFarm() else stopFruitFarm() end end) s3.Position=UDim2.new(0,7.5,0,y) UIRefs.toggleUpdaters.fruitFarm=u3 y+=60
		local fSw = createToggleSwitch(cc, T("freezeToggle"), State.isFrozen, function(en) State.isFrozen=en if en then freezePlayer() else unfreezePlayer() end end) fSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local pSw = createToggleSwitch(cc, T("pAtkToggle"), State.playerAttackEnabled, function(en) State.playerAttackEnabled=en end) pSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local aSw = createToggleSwitch(cc, T("aimToggle"), State.aimbotActive, function(en) if en then startAimbot() else stopAimbot() end end) aSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		local stSw = createToggleSwitch(cc, T("stickToggle"), State.stickToPlayerActive, function(en) if en then startStickToPlayer() else stopStickToPlayer() end end) stSw.Position=UDim2.new(0,7.5,0,y) y+=52.5
		cc.CanvasSize = UDim2.new(0,0,0,y+22.5)
	end


function purchaseRandomFruit()
	local modules = ReplicatedStorage:FindFirstChild("Modules")
	local net = modules and modules:FindFirstChild("Net")
	local rfFolder = net and net:FindFirstChild("RF")
	local reFolder = net and net:FindFirstChild("RE")
	local gachaRF = rfFolder and rfFolder:FindFirstChild("GachaNetworkRF")
	local windowRE = reFolder and reFolder:FindFirstChild("GachaWindowRE")
	if not (gachaRF and gachaRF:IsA("RemoteFunction") and windowRE and windowRE:IsA("RemoteEvent")) then
		return false, "Gacha remotes not found"
	end
	local function invoke(data)
		return pcall(function() return gachaRF:InvokeServer(data) end)
	end
	local okCheck, checkResult = invoke({BoxName="ZiolesGacha", Context="Check", SpokeNPC="Blox Fruit Gacha"})
	if not okCheck or checkResult == false then return false, checkResult end
	local okData, dataResult = invoke({Context="getGachaFromBoxName", BoxName="ZiolesGacha"})
	if not okData then return false, dataResult end

	windowRE:FireServer(true)
	task.wait(0.1)
	local okPre, preResult = invoke({Context="Check", BoxName="ZiolesGacha"})
	if not okPre or preResult == false then
		windowRE:FireServer(false)
		return false, preResult
	end
	task.wait(0.2)
	local okBuy, buyResult = invoke({Context="Purchase", BoxName="ZiolesGacha"})
	task.wait(0.1)
	windowRE:FireServer(false)
	return okBuy and buyResult ~= false, buyResult
end

function startFruitRolling()
	if State.isFruitRolling then return end
	SessionIds.fruitRoll += 1
	local myId = SessionIds.fruitRoll
	State.isFruitRolling = true
	showNotification(T("notifSystem"), T("fruitRollToggle"))
	task.spawn(function()
		while State.isFruitRolling and SessionIds.fruitRoll == myId do
			local ok, result = purchaseRandomFruit()
			if not ok then

				task.wait(3)
			else
				task.wait(1.5)
			end
		end
	end)
end

function stopFruitRolling()
	SessionIds.fruitRoll += 1
	State.isFruitRolling = false
end

	local function showShop()
		clr()
		local y = 0
		mk("TextLabel", {
			Text = T("shopTitle"),
			Size = UDim2.new(1,0,0,37.5),
			BackgroundTransparency = 1,
			TextColor3 = Color3.fromRGB(200,200,255),
			Font = Enum.Font.GothamBold,
			TextSize = 21
		}, cc)
		y += 45

		local fruitRollSw = createToggleSwitch(cc, T("fruitRollToggle"), State.isFruitRolling, function(enabled)
			if enabled then startFruitRolling() else stopFruitRolling() end
		end)
		fruitRollSw.Position = UDim2.new(0,7.5,0,y)
		y += 55

		if getCurrentSea() == 3 then
			local rollSw = createToggleSwitch(cc, T("bonesRollToggle"), State.isBonesRolling, function(enabled)
				if enabled then
					startBonesRolling()
				else
					stopBonesRolling()
				end
			end)
			rollSw.Position = UDim2.new(0,7.5,0,y)
			y += 55
		end

		local giftSw = createToggleSwitch(cc, T("christmasGiftFarmToggle"), State.isChristmasGiftFarming, function(enabled)
			if enabled then
				startChristmasGiftFarm()
			else
				stopChristmasGiftFarm()
			end
		end)
		giftSw.Position = UDim2.new(0,7.5,0,y)
		y += 55

		local fruitSw = createToggleSwitch(cc, T("fruitPullToggle"), State.isFruitPulling, function(enabled)
			if enabled then
				startFruitPulling()
			else
				stopFruitPulling()
			end
		end)
		fruitSw.Position = UDim2.new(0,7.5,0,y)
		y += 55

		cc.CanvasSize = UDim2.new(0,0,0,y+15)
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
				Text = langInfo.name, Size = UDim2.new(1/#LANGUAGES, -5, 1, 0),
				BackgroundColor3 = isSel and Color3.fromRGB(50,100,255) or Color3.fromRGB(55,55,72),
				TextColor3 = isSel and Color3.fromRGB(255,255,255) or Color3.fromRGB(210,210,230),
				Font = Enum.Font.GothamSemibold, TextSize = 19.5
			}, langRow)
			mk("UICorner", {CornerRadius=UDim.new(0,8)}, lb)
			lb.MouseButton1Click:Connect(function()
				if State.language == langInfo.code then return end
				State.language = langInfo.code saveConfig()
				updateRadarClearText()
				if UIRefs.skillWindow then UIRefs.skillWindow:Destroy() UIRefs.skillWindow = nil end
				if UIRefs.materialWindow then UIRefs.materialWindow:Destroy() UIRefs.materialWindow = nil end
				if UIRefs.raidWindow then UIRefs.raidWindow:Destroy() UIRefs.raidWindow = nil end
				rebuildGUI("settings")
			end)
		end
		y += 55


		y = createCategorySelector(cc, T("mainWeaponTitle"), State.mainWeapon, y, function(c) State.mainWeapon = c end)
		local sb = mk("TextButton", {Text=formatSkillsText(), Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(70,70,95), TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=21}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, sb)
		sb.MouseButton1Click:Connect(createSkillWindow)
		UIRefs.skillBtn = sb
		y += 52.5

		local ib = mk("TextButton", {Text=string.format(T("inputMethodFmt"), State.inputMethod), Size=UDim2.new(1,-15,0,42), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(58,66,88), TextColor3=Color3.fromRGB(220,235,255), Font=Enum.Font.GothamSemibold, TextSize=19.5}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, ib)
		ib.MouseButton1Click:Connect(function()
			State.inputMethod = (State.inputMethod == "Keypress") and "VIM" or "Keypress"
			ib.Text = string.format(T("inputMethodFmt"), State.inputMethod)
			saveConfig()
		end)
		y += 51

		local fsSw = createToggleSwitch(cc, T("farmSkillsToggle"), State.useSkillsWhenFarming, function(en)
			State.useSkillsWhenFarming = en
			if not en then pcall(function() UserGameSettings.RotationType = Enum.RotationType.MovementRelative end) end
		end)
		fsSw.Position = UDim2.new(0,7.5,0,y)
		y += 52.5

		local raidFruitSw = createToggleSwitch(cc, T("raidFruitToggle"), State.useInventoryFruitForRaid, function(en)
			State.useInventoryFruitForRaid = en
		end)
		raidFruitSw.Position = UDim2.new(0,7.5,0,y)
		y += 52.5

		local bringMobsSw = createToggleSwitch(cc, T("bringMobsToggle"), State.bringMobsEnabled, function(en)
			if en then startBringMobs() else stopBringMobs() end
		end)
		bringMobsSw.Position = UDim2.new(0,7.5,0,y)
		y += 52.5

		local pvpSw = createToggleSwitch(cc, T("autoPvpToggle"), State.autoPvpEnabled, function(en)
			State.autoPvpEnabled = en
			if not en and PvpState.active then exitPvpDefense() end
		end)
		pvpSw.Position = UDim2.new(0,7.5,0,y)
		y += 52.5

		local rRow = mk("Frame", {Size=UDim2.new(1,-15,0,45), Position=UDim2.new(0,7.5,0,y), BackgroundColor3=Color3.fromRGB(60,60,80), BorderSizePixel=0}, cc)
		mk("UICorner", {CornerRadius=UDim.new(0,9)}, rRow)
		mk("TextLabel", {Text=T("alwaysRadarToggle"), Size=UDim2.new(0,280,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, TextColor3=Color3.fromRGB(240,240,255), Font=Enum.Font.GothamSemibold, TextSize=20, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, rRow)

		local distBoxWrap = mk("Frame", {Size=UDim2.new(1,-385,0,34), Position=UDim2.new(0,300,0.5,-17), BackgroundTransparency=1}, rRow)
		local minusDist = mk("TextButton", {Text="-", Size=UDim2.new(0,36,1,0), Position=UDim2.new(0,0,0,0), BackgroundColor3=Color3.fromRGB(78,84,112), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=20}, distBoxWrap)
		mk("UICorner", {CornerRadius=UDim.new(0,7)}, minusDist)
		local distInput = mk("TextBox", {Text=tostring(State.radarDistance).." st", ClearTextOnFocus=false, Size=UDim2.new(1,-80,1,0), Position=UDim2.new(0,40,0,0), BackgroundColor3=Color3.fromRGB(46,50,70), TextColor3=Color3.fromRGB(255,230,150), Font=Enum.Font.GothamBold, TextSize=18}, distBoxWrap)
		mk("UICorner", {CornerRadius=UDim.new(0,7)}, distInput)
		local plusDist = mk("TextButton", {Text="+", Size=UDim2.new(0,36,1,0), Position=UDim2.new(1,-36,0,0), BackgroundColor3=Color3.fromRGB(78,84,112), TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=20}, distBoxWrap)
		mk("UICorner", {CornerRadius=UDim.new(0,7)}, plusDist)

		local function setRadarDist(nv)
			State.radarDistance = math.clamp(math.floor((tonumber(nv) or State.radarDistance) + 0.5), 100, 10000)
			distInput.Text = tostring(State.radarDistance) .. " st"
			updateRadarClearText()
			saveConfig()
		end
		minusDist.MouseButton1Click:Connect(function() setRadarDist(State.radarDistance - 250) end)
		plusDist.MouseButton1Click:Connect(function() setRadarDist(State.radarDistance + 250) end)
		distInput.Focused:Connect(function() distInput.Text = tostring(State.radarDistance) end)
		distInput.FocusLost:Connect(function()
			local num = tonumber(distInput.Text:match("%d+"))
			setRadarDist(num or State.radarDistance)
		end)

		local rBg = mk("Frame", {Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-67.5,0.5,-15), BackgroundColor3=Color3.fromRGB(80,80,90), BorderSizePixel=0}, rRow)
		mk("UICorner", {CornerRadius=UDim.new(0,15)}, rBg)
		local rKnob = mk("Frame", {Size=UDim2.new(0,24,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0}, rBg)
		mk("UICorner", {CornerRadius=UDim.new(0,12)}, rKnob)
		local function updRadarToggle()
			local en = State.alwaysShowRadar
			rBg.BackgroundColor3 = en and Color3.fromRGB(50,100,255) or Color3.fromRGB(80,80,90)
			rKnob.BackgroundColor3 = en and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
			rKnob.Position = en and UDim2.new(1,-27,0.5,-12) or UDim2.new(0,3,0.5,-12)
		end
		updRadarToggle()
		rRow.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 then
				local mx = inp.Position.X
				if mx >= distBoxWrap.AbsolutePosition.X and mx <= distBoxWrap.AbsolutePosition.X + distBoxWrap.AbsoluteSize.X then return end
				State.alwaysShowRadar = not State.alwaysShowRadar
				updRadarToggle()
				saveConfig()
			end
		end)
		y += 52.5

		cc.CanvasSize = UDim2.new(0,0,0,y+15)
	end

	local b1 = addMenu(T("farm"), "⚔️")
	local b2 = addMenu(T("locations"), "📍")
	local b3 = addMenu(T("tools"), "🛠️")
	local b4 = addMenu(T("shop"), "🛒")
	local b5 = addMenu(T("settings"), "⚙️")

	local function sel(b)
		for _, x in ipairs(menuItems) do
			x.BackgroundColor3 = Color3.fromRGB(50,50,60)
		end
		b.BackgroundColor3 = Color3.fromRGB(70,70,90)
	end

	b1.MouseButton1Click:Connect(function() sel(b1) showFarm() end)
	b2.MouseButton1Click:Connect(function() sel(b2) showLocations() end)
	b3.MouseButton1Click:Connect(function() sel(b3) showConvenience() end)
	b4.MouseButton1Click:Connect(function() sel(b4) showShop() end)
	b5.MouseButton1Click:Connect(function() sel(b5) showSettings() end)

	if initialTab == "settings" then
		sel(b5)
		showSettings()
	elseif initialTab == "shop" then
		sel(b4)
		showShop()
	else
		sel(b1)
		showFarm()
	end

	if Connections.guiToggle then Connections.guiToggle:Disconnect() end
	Connections.guiToggle = UserInputService.InputBegan:Connect(function(i, gp)
		if not gp and i.KeyCode == Enum.KeyCode.G then mf.Visible = not mf.Visible minF.Visible = not mf.Visible end
	end)
end

loadConfig()
if State.autoHakiEnabled then
	task.spawn(function()
		if not player.Character then player.CharacterAdded:Wait() end
		task.wait(0.8)
		ensureHakiEnabled()
	end)
end
applyPendingToggles()
task.spawn(function()
	while true do
		task.wait(1)
		if State.autoSecondSeaEnabled and getCurrentSea() == 1 and (getPlayerLevel() or 0) >= 700 then
			runSecondSeaTransition()
		end
	end
end)
initRadar()
rebuildGUI()

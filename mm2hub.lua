local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local lp = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local LANGUAGE = "RU"
local TRANSLATIONS = {
    EN = {
        ["Фоны"] = "Backgrounds", ["Троллинг"] = "Trolling", ["Фарм"] = "Farm", ["Пистолет"] = "Gun", ["В убийцу"] = "Shoot murderer", ["Флинг уб."] = "Fling murderer", ["Флинг шер."] = "Fling sheriff", ["Спид"] = "Speed", ["Флай"] = "Fly", ["Ноклип"] = "Noclip", ["Тролль"] = "Troll", ["Анимка"] = "Emote", ["Вверх"] = "Up", ["Вниз"] = "Down", ["Загрузка..."] = "Loading...", ["▶  Повторить"] = "▶  Retry", ["✔  Запущено"] = "✔  Started",
        ["Убийца"] = "Murderer", ["Шериф"] = "Sheriff", ["Аим и стрельба"] = "Aim & shooting",
        ["Сначала монеты → затем пистолет и бой · Убийца → Kill Aura"] = "Coins first → then get gun and fight · Murderer → Kill Aura",
        ["Монеты"] = "Coins", ["Поза персонажа"] = "Character pose", ["Смещение и скорость"] = "Offset & speed",
        ["Перезапуск после фарма"] = "After-farm reset",
        ["Авто-смерть после заполнения сумки / сбора монет"] = "Auto-die after bag fills / coins run out",
        ["Медленный бег"] = "Slow-looking run", ["Эмоции Roblox (R15 / R6 подбираются сами)"] = "Roblox emotes (R15 / R6 auto-detected)",
        ["Свой ID из каталога"] = "Custom catalog ID", ["ESP игроков"] = "Player ESP", ["Предметы"] = "Items",
        ["Перемещение"] = "Movement", ["Параметры персонажа"] = "Character settings", ["Быстрый флинг"] = "Quick fling",
        ["Выбрать игрока"] = "Select player", ["Лоадер"] = "Loader", ["Защита"] = "Protection", ["Голосование"] = "Voting",
        ["Отладка"] = "Debug", ["Меню"] = "Menu", ["Градиенты"] = "Gradients", ["Картинка"] = "Image",
        ["Галерея с сайта"] = "Website gallery", ["Своя ссылка"] = "Custom URL", ["Настройки"] = "Settings",
        ["Kill Aura (нужен нож)"] = "Kill Aura (knife required)", ["Авто подбор пистолета"] = "Auto-pickup gun",
        ["Аимбот (камера → цель)"] = "Aimbot (camera → target)", ["Аим только по ПКМ"] = "Aim only while right-clicking",
        ["Цель: только убийца"] = "Target: murderer only", ["Авто-выстрел"] = "Auto-shoot",
        ["Выстрел сквозь стены"] = "Shoot through walls", ["Авто-фарм монет"] = "Auto coin farm",
        ["«Медленный» бег на скорости 1000"] = "Slow-looking run at speed 1000", ["ESP ролей"] = "Role ESP",
        ["Подсветка (Highlight)"] = "Highlight", ["Ник · роль · HP · дистанция"] = "Name · role · HP · distance",
        ["ESP пистолета"] = "Gun ESP", ["Ноклип"] = "Noclip", ["Флай (WASD · джойстик · ▲▼)"] = "Fly (WASD · joystick · ▲▼)",
        ["Бесконечный прыжок"] = "Infinite jump", ["Спид-глич (авто-прыжки)"] = "Speed glitch (auto-jump)",
        ["Своя скорость бега"] = "Custom walk speed", ["Своя высота прыжка"] = "Custom jump power",
        ["Анти-флинг"] = "Anti-fling", ["Анти-кик (только клиентский)"] = "Anti-kick (client-side only)",
        ["Анти-AFK"] = "Anti-AFK", ["Авто-голосование"] = "Auto-vote", ["Случайный вариант"] = "Random option",
        ["Шпион remote (вывод в F9)"] = "Remote spy (output in F9)", ["Экранные кнопки (☰ остаётся)"] = "On-screen buttons (☰ stays)",
        ["Радиус Kill Aura"] = "Kill Aura radius", ["FOV захвата (px)"] = "Aim FOV (px)", ["Плавность аима"] = "Aim smoothness",
        ["Упреждение (×0.01 c)"] = "Lead (×0.01 s)", ["Пауза выстрела (×0.1 c)"] = "Shot interval (×0.1 s)",
        ["Наклон X (90 вниз, −90 вверх)"] = "X tilt (90 down, −90 up)", ["Разворот Y (на месте)"] = "Y rotation (in place)",
        ["Смещение при сборе монеты"] = "Offset while collecting coins", ["⬇  Опускаться: Y = -4"] = "⬇  Lower: Y = -4", ["↗  Смещение: Z = +4"] = "↗  Offset: Z = +4",
        ["Крен Z (на бок)"] = "Z roll (sideways)", ["Смещение по Y (минус = ниже, studs)"] = "Y offset (negative = lower, studs)",
        ["Подлёт по Z (studs; касание по центру)"] = "Approach Z offset (studs; final touch at center)", ["Скорость перелёта"] = "Travel speed",
        ["Реальная скорость (WalkSpeed)"] = "Actual speed (WalkSpeed)", ["Скорость анимации ног (%)"] = "Leg animation speed (%)",
        ["Скорость (×0.1)"] = "Speed (×0.1)", ["Скорость флая"] = "Fly speed", ["Скорость спид-глича"] = "Speed glitch speed",
        ["WalkSpeed"] = "WalkSpeed", ["JumpPower"] = "JumpPower", ["Длительность (×0.1 c)"] = "Duration (×0.1 s)",
        ["Размытие фона (стекло)"] = "Background blur (glass)", ["Прозрачность картинки (%)"] = "Image transparency (%)",
        ["🧍  Стоя"] = "🧍  Upright", ["⬇  Лицом вниз (X 90)"] = "⬇  Face down (X 90)",
        ["⬆  Лицом вверх (X −90)"] = "⬆  Face up (X −90)", ["↙  На боку (Z 90)"] = "↙  On side (Z 90)",
        ["↘  На боку (Z −90)"] = "↘  On side (Z −90)", ["⏹  Остановить анимацию"] = "⏹  Stop animation",
        ["▶  Играть свой ID"] = "▶  Play custom ID", ["🌀  Флинг шерифа"] = "🌀  Fling sheriff",
        ["🌀  Флинг убийцы"] = "🌀  Fling murderer", ["💥  Флинг всех"] = "💥  Fling everyone",
        ["↻  Обновить список игроков"] = "↻  Refresh player list", ["▶  Запустить внешний лоадер"] = "▶  Run external loader",
        ["⛔  Выключить всё и закрыть"] = "⛔  Disable all and close", ["✖  Убрать картинку"] = "✖  Remove image",
        ["🔄  Найти фоны на сайте"] = "🔄  Find backgrounds on website", ["▶  Поставить фон"] = "▶  Apply background",
        ["💾  Сохранить настройки"] = "💾  Save settings", ["Сумрак"] = "Dusk", ["Закат"] = "Sunset",
        ["Океан"] = "Ocean", ["Лес"] = "Forest", ["Космос"] = "Space", ["Графит"] = "Graphite",
        ["Готово"] = "Ready", ["ID анимации, например 507771019"] = "Animation ID, e.g. 507771019",
        ["Слова кнопки через запятую"] = "Button keywords, comma-separated", ["Ссылка на PNG или JPG"] = "PNG or JPG image URL",
        ["Танец 1"] = "Dance 1", ["Танец 2"] = "Dance 2", ["Танец 3"] = "Dance 3",
        ["Приветствие"] = "Wave", ["Указать"] = "Point", ["Ура"] = "Cheer", ["Смех"] = "Laugh",
    },
    DE = {
        ["Пистолет"] = "Pistole", ["В убийцу"] = "Mörder schießen", ["Флинг уб."] = "Mörder-Fling", ["Флинг шер."] = "Sheriff-Fling", ["Спид"] = "Tempo", ["Флай"] = "Fliegen", ["Ноклип"] = "Noclip", ["Тролль"] = "Trollen", ["Анимка"] = "Emote", ["Вверх"] = "Hoch", ["Вниз"] = "Runter", ["Загрузка..."] = "Lädt...", ["▶  Повторить"] = "▶  Erneut versuchen", ["✔  Запущено"] = "✔  Gestartet",
        ["Combat"] = "Kampf", ["Farm"] = "Farm", ["Anim"] = "Animationen", ["Троллинг"] = "Trolling",
        ["Visuals"] = "Ansicht", ["Movement"] = "Bewegung", ["Fling"] = "Fling", ["Misc"] = "Sonstiges", ["Фоны"] = "Hintergründe",
        ["Убийца"] = "Mörder", ["Шериф"] = "Sheriff", ["Аим и стрельба"] = "Zielen & Schießen",
        ["Сначала монеты → затем пистолет и бой · Убийца → Kill Aura"] = "Zuerst Münzen → dann Pistole holen und kämpfen · Mörder → Kill-Aura",
        ["Монеты"] = "Münzen", ["Поза персонажа"] = "Charakterhaltung", ["Смещение и скорость"] = "Versatz & Geschwindigkeit",
        ["Перезапуск после фарма"] = "Neustart nach dem Farmen",
        ["Авто-смерть после заполнения сумки / сбора монет"] = "Automatisch sterben, wenn Tasche voll ist / Münzen aufgebraucht sind",
        ["Медленный бег"] = "Langsam wirkendes Laufen", ["Эмоции Roblox (R15 / R6 подбираются сами)"] = "Roblox-Emotes (R15 / R6 automatisch)",
        ["Свой ID из каталога"] = "Eigene Katalog-ID", ["ESP игроков"] = "Spieler-ESP", ["Предметы"] = "Gegenstände",
        ["Перемещение"] = "Bewegung", ["Параметры персонажа"] = "Charaktereinstellungen", ["Быстрый флинг"] = "Schneller Fling",
        ["Выбрать игрока"] = "Spieler auswählen", ["Лоадер"] = "Loader", ["Защита"] = "Schutz", ["Голосование"] = "Abstimmung",
        ["Отладка"] = "Debug", ["Меню"] = "Menü", ["Градиенты"] = "Verläufe", ["Картинка"] = "Bild",
        ["Галерея с сайта"] = "Website-Galerie", ["Своя ссылка"] = "Eigene URL", ["Настройки"] = "Einstellungen",
        ["Kill Aura (нужен нож)"] = "Kill-Aura (Messer erforderlich)", ["Авто подбор пистолета"] = "Pistole automatisch aufheben",
        ["Аимбот (камера → цель)"] = "Aimbot (Kamera → Ziel)", ["Аим только по ПКМ"] = "Zielen nur mit rechter Maustaste",
        ["Цель: только убийца"] = "Ziel: nur Mörder", ["Авто-выстрел"] = "Automatisch schießen",
        ["Выстрел сквозь стены"] = "Durch Wände schießen", ["Авто-фарм монет"] = "Automatisches Münz-Farming",
        ["«Медленный» бег на скорости 1000"] = "Langsam wirkendes Laufen mit Tempo 1000", ["ESP ролей"] = "Rollen-ESP",
        ["Подсветка (Highlight)"] = "Hervorhebung", ["Ник · роль · HP · дистанция"] = "Name · Rolle · LP · Entfernung",
        ["ESP пистолета"] = "Pistolen-ESP", ["Ноклип"] = "Noclip", ["Флай (WASD · джойстик · ▲▼)"] = "Fliegen (WASD · Joystick · ▲▼)",
        ["Бесконечный прыжок"] = "Endloser Sprung", ["Спид-глич (авто-прыжки)"] = "Speed-Glitch (Auto-Sprung)",
        ["Своя скорость бега"] = "Eigene Laufgeschwindigkeit", ["Своя высота прыжка"] = "Eigene Sprungkraft",
        ["Анти-флинг"] = "Anti-Fling", ["Анти-кик (только клиентский)"] = "Anti-Kick (nur clientseitig)",
        ["Анти-AFK"] = "Anti-AFK", ["Авто-голосование"] = "Automatisch abstimmen", ["Случайный вариант"] = "Zufällige Option",
        ["Шпион remote (вывод в F9)"] = "Remote-Spion (Ausgabe in F9)", ["Экранные кнопки (☰ остаётся)"] = "Bildschirmtasten (☰ bleibt)",
        ["Радиус Kill Aura"] = "Kill-Aura-Radius", ["FOV захвата (px)"] = "Ziel-FOV (px)", ["Плавность аима"] = "Zielglättung",
        ["Упреждение (×0.01 c)"] = "Vorhalt (×0,01 s)", ["Пауза выстрела (×0.1 c)"] = "Schussintervall (×0,1 s)",
        ["Наклон X (90 вниз, −90 вверх)"] = "X-Neigung (90 nach unten, −90 nach oben)", ["Разворот Y (на месте)"] = "Y-Drehung (auf der Stelle)",
        ["Крен Z (на бок)"] = "Z-Roll (seitlich)", ["Смещение по Y (минус = ниже, studs)"] = "Y-Versatz (negativ = tiefer, Studs)",
        ["Подлёт по Z (studs; касание по центру)"] = "Anflug Z-Versatz (Studs; Kontakt mittig)", ["Скорость перелёта"] = "Fluggeschwindigkeit",
        ["Реальная скорость (WalkSpeed)"] = "Tatsächliche Geschwindigkeit (WalkSpeed)", ["Скорость анимации ног (%)"] = "Bein-Animationsgeschwindigkeit (%)",
        ["Скорость (×0.1)"] = "Geschwindigkeit (×0,1)", ["Скорость флая"] = "Flugtempo", ["Скорость спид-глича"] = "Speed-Glitch-Tempo",
        ["WalkSpeed"] = "WalkSpeed", ["JumpPower"] = "JumpPower", ["Длительность (×0.1 c)"] = "Dauer (×0,1 s)",
        ["Размытие фона (стекло)"] = "Hintergrundunschärfe (Glas)", ["Прозрачность картинки (%)"] = "Bildtransparenz (%)",
        ["🧍  Стоя"] = "🧍  Aufrecht", ["⬇  Лицом вниз (X 90)"] = "⬇  Gesicht nach unten (X 90)",
        ["⬆  Лицом вверх (X −90)"] = "⬆  Gesicht nach oben (X −90)", ["↙  На боку (Z 90)"] = "↙  Seitlich (Z 90)",
        ["↘  На боку (Z −90)"] = "↘  Seitlich (Z −90)", ["⏹  Остановить анимацию"] = "⏹  Animation stoppen",
        ["▶  Играть свой ID"] = "▶  Eigene ID abspielen", ["🌀  Флинг шерифа"] = "🌀  Sheriff-Fling",
        ["🌀  Флинг убийцы"] = "🌀  Mörder-Fling", ["💥  Флинг всех"] = "💥  Alle wegschleudern",
        ["↻  Обновить список игроков"] = "↻  Spielerliste aktualisieren", ["▶  Запустить внешний лоадер"] = "▶  Externen Loader starten",
        ["⛔  Выключить всё и закрыть"] = "⛔  Alles deaktivieren und schließen", ["✖  Убрать картинку"] = "✖  Bild entfernen",
        ["🔄  Найти фоны на сайте"] = "🔄  Hintergründe auf Website suchen", ["▶  Поставить фон"] = "▶  Hintergrund anwenden",
        ["💾  Сохранить настройки"] = "💾  Einstellungen speichern", ["Сумрак"] = "Dämmerung", ["Закат"] = "Sonnenuntergang",
        ["Океан"] = "Ozean", ["Лес"] = "Wald", ["Космос"] = "Weltraum", ["Графит"] = "Graphit",
        ["Готово"] = "Bereit", ["ID анимации, например 507771019"] = "Animations-ID, z. B. 507771019",
        ["Слова кнопки через запятую"] = "Schlüsselwörter durch Komma trennen", ["Ссылка на PNG или JPG"] = "PNG- oder JPG-Bild-URL",
        ["Танец 1"] = "Tanz 1", ["Танец 2"] = "Tanz 2", ["Танец 3"] = "Tanz 3",
        ["Приветствие"] = "Winken", ["Указать"] = "Zeigen", ["Ура"] = "Jubel", ["Смех"] = "Lachen",
    },
}
local STATUS_PREFIXES = {
    EN = {
        ["Фарм: монет на карте — "] = "Farm: coins on map — ",
        ["Фарм: нет активной карты — жду раунд"] = "Farm: no active map — waiting for round",
        ["Фарм: монет не найдено (нужен идущий раунд)"] = "Farm: no coins found (waiting for an active round)",
        ["Фарм: персонаж загружается — жду"] = "Farm: character loading — waiting",
        ["Фарм: Coin_Server не найдены в CoinContainer"] = "Farm: no Coin_Server found in CoinContainer",
        ["Фарм: найдено Coin_Server — "] = "Farm: Coin_Server found — ",
        ["Фарм остановлен"] = "Farm stopped",
        ["Флинг → "] = "Fling → ", ["✔ Готово"] = "✔ Done",
    },
    DE = {
        ["Фарм: монет на карте — "] = "Farm: Münzen auf der Karte — ",
        ["Фарм: нет активной карты — жду раунд"] = "Farm: keine aktive Karte — warte auf Runde",
        ["Фарм: монет не найдено (нужен идущий раунд)"] = "Farm: keine Münzen gefunden (warte auf aktive Runde)",
        ["Фарм: персонаж загружается — жду"] = "Farm: Charakter lädt — bitte warten",
        ["Фарм: Coin_Server не найдены в CoinContainer"] = "Farm: keine Coin_Server in CoinContainer gefunden",
        ["Фарм: найдено Coin_Server — "] = "Farm: Coin_Server gefunden — ",
        ["Фарм остановлен"] = "Farm gestoppt",
        ["Флинг → "] = "Fling → ", ["✔ Готово"] = "✔ Fertig",
    },
}
local function tr(value)
    if type(value) ~= "string" or LANGUAGE == "RU" then return value end
    local dict = TRANSLATIONS[LANGUAGE]
    if dict and dict[value] then return dict[value] end
    local prefixes = STATUS_PREFIXES[LANGUAGE]
    if prefixes then
        for source, replacement in pairs(prefixes) do
            if value:sub(1, #source) == source then
                return replacement .. value:sub(#source + 1)
            end
        end
    end
    return value
end
local LOADER_URL = "" -- ссылка на лоадер (необязательно)
local cfg = {
    killRange = 12,
    flySpeed  = 60,
    walkSpeed = 16,
    jumpPower = 50,
    flingTime = 1.2,
    fov        = 200,   -- радиус захвата от центра экрана, px
    smooth     = 35,    -- плавность аима 1-100 (100 = мгновенно)
    predict    = 8,     -- упреждение, ×0.01 c
    shootDelay = 0.6,   -- пауза между выстрелами, c
    farmSpeed  = 40,    -- скорость перелёта между монетами, studs/c
    sgSpeed    = 60,    -- целевая скорость спид-глича, studs/c
    animSpeed  = 10,    -- скорость анимации, ×0.1 (10 = обычная)
    trollSpeed = 1000,  -- реальная скорость бега
    trollAnim  = 1000000, -- скорость анимации ног в % (100 = обычная, 1 000 000 = в 10 000 раз быстрее)
    blur       = 14,    -- размытие мира за меню (эффект матового стекла)
    voteRandom = false, -- голосовать за случайный вариант, а не за первый
    voteWords  = {"vote", "голос", "Голос"},  -- слова в названии/тексте кнопки голосования
    bgGradient = 1,     -- номер градиента из списка GRADIENTS
    bgAlpha    = 45,    -- прозрачность картинки в %, больше = прозрачнее
    bgUrl      = "",    -- последняя загруженная картинка
}
local function fetchWithTimeout(url, timeout)
    local done, ok, result = false, false, nil
    task.spawn(function()
        ok, result = pcall(function() return game:HttpGet(url) end)
        done = true
    end)
    local waited = 0
    while not done and waited < timeout do
        task.wait(0.1)
        waited += 0.1
    end
    if not done then
        return false, "таймаут " .. timeout .. " c (HttpGet завис)"
    end
    return ok, result
end
local function getHRP(p)
    local c = (p or lp).Character
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum(p)
    local c = (p or lp).Character
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function findTool(p, name)
    local c, bp = p.Character, p:FindFirstChild("Backpack")
    return (c and c:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
end
local function roleOf(p)
    if findTool(p, "Knife") then return "Murderer" end
    if findTool(p, "Gun") then return "Sheriff" end
    return "Innocent"
end
local function findByRole(role)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and roleOf(p) == role and getHRP(p) then return p end
    end
end
local HttpService = game:GetService("HttpService")
local SAVE_FILE = "MM2Hub_settings.json"
local function saveSettings()
    if not writefile then return false end
    return (pcall(function() writefile(SAVE_FILE, HttpService:JSONEncode(cfg)) end))
end
local function loadSettings()
    if not (isfile and readfile and isfile(SAVE_FILE)) then return end
    pcall(function()
        local data = HttpService:JSONDecode(readfile(SAVE_FILE))
        for k, v in pairs(data) do
            if cfg[k] ~= nil and type(cfg[k]) == type(v) then cfg[k] = v end
        end
    end)
end
loadSettings()
local FARM_ROTATION = CFrame.Angles(math.rad(90), 0, 0)
local farmOffsetMode = "Y-4"
local function getFarmOffset()
    if farmOffsetMode == "Z+4" then
        return Vector3.new(0, 0, 4)
    end
    return Vector3.new(0, -4, 0)
end
local state = {
    killAura=false, autoGun=false, noclip=false, fly=false, infJump=false,
    esp=false, espNames=true, espHighlight=true, espGun=false,
    speed=false, jump=false,
    aim=false, aimHold=false, aimKillerOnly=true, autoShoot=false, wallbang=false,
    farm=false,
    speedGlitch=false, flyUp=false, flyDown=false, troll=false,
    antiFling=false, antiKick=false, antiAfk=false, autoVote=false,
}
local conns, flyObjs = {}, {}
local flinging = false
local shutdownHub -- объявляется заранее: кнопки меню вызывают её до определения ниже
local hubClosed = false
local externalConnections = {}
local function keepConnection(connection)
    if connection then table.insert(externalConnections, connection) end
    return connection
end
local activeFlingStop
local ACCENT = Color3.fromRGB(122, 100, 255)
local BG     = Color3.fromRGB(22, 22, 30)
local PANEL  = Color3.fromRGB(30, 30, 41)
local ITEM   = Color3.fromRGB(40, 40, 54)
local TEXT   = Color3.fromRGB(235, 235, 245)
local DIM    = Color3.fromRGB(150, 150, 170)
local gui = Instance.new("ScreenGui")
gui.Name = "MM2HubV3"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
gui.DisplayOrder = 9999
local espFolder = Instance.new("Folder")
espFolder.Name = "ESP"
espFolder.Parent = gui
local function corner(o, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = o
end
local function stroke(o, col, t)
    local s = Instance.new("UIStroke")
    s.Color = col or Color3.fromRGB(60, 60, 80)
    s.Thickness = t or 1
    s.Parent = o
end
local function tween(o, t, props)
    TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad), props):Play()
end
local languageChosen = false
local startupCancelled = false
local langScreen = Instance.new("Frame")
langScreen.Name = "LanguageSelect"
langScreen.Size = UDim2.fromScale(1, 1)
langScreen.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
langScreen.BackgroundTransparency = 0.12
langScreen.BorderSizePixel = 0
langScreen.ZIndex = 100
langScreen.Parent = gui
local langCard = Instance.new("Frame")
langCard.AnchorPoint = Vector2.new(0.5, 0.5)
langCard.Position = UDim2.fromScale(0.5, 0.5)
langCard.Size = UDim2.new(0, 430, 0, 215)
langCard.BackgroundColor3 = Color3.fromRGB(28, 28, 42)
langCard.BorderSizePixel = 0
langCard.ZIndex = 101
langCard.Parent = langScreen
corner(langCard, 14)
stroke(langCard, Color3.fromRGB(122, 100, 255), 1.5)
local langTitle = Instance.new("TextLabel")
langTitle.Size = UDim2.new(1, -50, 0, 42)
langTitle.Position = UDim2.new(0, 15, 0, 8)
langTitle.BackgroundTransparency = 1
langTitle.Font = Enum.Font.GothamBold
langTitle.TextSize = 16
langTitle.TextColor3 = Color3.fromRGB(245, 245, 255)
langTitle.Text = "ВЫБЕРИ ЯЗЫК / SELECT LANGUAGE"
langTitle.ZIndex = 102
langTitle.Parent = langCard
local langClose = Instance.new("TextButton")
langClose.Size = UDim2.new(0, 26, 0, 26)
langClose.Position = UDim2.new(1, -33, 0, 8)
langClose.BackgroundColor3 = Color3.fromRGB(190, 65, 75)
langClose.Text = "✕"
langClose.Font = Enum.Font.GothamBold
langClose.TextSize = 13
langClose.TextColor3 = Color3.new(1, 1, 1)
langClose.ZIndex = 105
langClose.Parent = langCard
corner(langClose, 7)
langClose.MouseButton1Click:Connect(function()
    startupCancelled = true
    languageChosen = true
    gui:Destroy()
end)
local flagSpecs = {
    RU = {label = "РУССКИЙ · RU", image = "rbxassetid://133934946697167", x = 45},
    EN = {label = "USA · ENGLISH", image = "rbxassetid://138400992166065", x = 245},
}
local function makeFlagChoice(code)
    local spec = flagSpecs[code]
    local hit = Instance.new("TextButton")
    hit.Size = UDim2.new(0, 140, 0, 130)
    hit.Position = UDim2.new(0, spec.x, 0, 65)
    hit.BackgroundColor3 = Color3.fromRGB(40, 40, 58)
    hit.BackgroundTransparency = 0.25
    hit.Text = ""
    hit.AutoButtonColor = true
    hit.ZIndex = 104
    hit.Parent = langCard
    corner(hit, 10)
    stroke(hit, Color3.fromRGB(75, 75, 105), 1)
    local flag = Instance.new("ImageLabel")
    flag.AnchorPoint = Vector2.new(0.5, 0)
    flag.Position = UDim2.new(0.5, 0, 0, 12)
    flag.Size = UDim2.new(0, 100, 0, 65)
    flag.BackgroundTransparency = 1
    flag.Image = spec.image
    flag.ScaleType = Enum.ScaleType.Fit
    flag.ZIndex = 105
    flag.Parent = hit
    local caption = Instance.new("TextLabel")
    caption.Size = UDim2.new(1, -8, 0, 28)
    caption.Position = UDim2.new(0, 4, 0, 88)
    caption.BackgroundTransparency = 1
    caption.Font = Enum.Font.GothamBold
    caption.TextSize = 12
    caption.TextColor3 = Color3.fromRGB(245, 245, 255)
    caption.Text = spec.label
    caption.ZIndex = 105
    caption.Parent = hit
    hit.MouseButton1Click:Connect(function()
        LANGUAGE = code
        languageChosen = true
        langScreen:Destroy()
    end)
end
makeFlagChoice("RU")
makeFlagChoice("EN")
while not languageChosen do task.wait() end
if startupCancelled then return end
local win = Instance.new("Frame")
win.Size = UDim2.new(0, 520, 0, 380)
win.Position = UDim2.new(0.5, -260, 0.5, -190)
win.BackgroundColor3 = BG
win.BorderSizePixel = 0
win.Parent = gui
corner(win, 12); stroke(win)
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 38)
top.BackgroundColor3 = PANEL
top.BorderSizePixel = 0
top.Parent = win
corner(top, 12)
local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 12)
topFix.Position = UDim2.new(0, 0, 1, -12)
topFix.BackgroundColor3 = PANEL
topFix.BorderSizePixel = 0
topFix.Parent = top
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = TEXT
title.Text = "MM2 Hub  <font color='#7a64ff'>v3</font>"
title.RichText = true
title.Parent = top
local function headBtn(txt, xoff, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 26, 0, 26)
    b.Position = UDim2.new(1, xoff, 0, 6)
    b.BackgroundColor3 = col
    b.Text = txt
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextColor3 = Color3.new(1, 1, 1)
    b.AutoButtonColor = true
    b.Parent = top
    corner(b, 7)
    return b
end
local closeBtn = headBtn("✕", -34, Color3.fromRGB(200, 70, 80))
local hideBtn  = headBtn("–", -66, ITEM)
do -- драг
    local dragging, startPos, startMouse
    top.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
            dragging, startMouse, startPos = true, i.Position, win.Position
        end
    end)
    keepConnection(UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startMouse
            win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                                     startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end))
    keepConnection(UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
end
local side = Instance.new("ScrollingFrame")
side.ScrollBarThickness = 0
side.AutomaticCanvasSize = Enum.AutomaticSize.Y
side.CanvasSize = UDim2.new()
side.Size = UDim2.new(0, 120, 1, -50)
side.Position = UDim2.new(0, 8, 0, 44)
side.BackgroundColor3 = PANEL
side.BorderSizePixel = 0
side.Parent = win
corner(side, 10)
local sideLayout = Instance.new("UIListLayout", side)
sideLayout.Padding = UDim.new(0, 4)
local sidePad = Instance.new("UIPadding", side)
sidePad.PaddingTop = UDim.new(0, 6)
sidePad.PaddingLeft = UDim.new(0, 6)
sidePad.PaddingRight = UDim.new(0, 6)
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -144, 1, -66)
content.Position = UDim2.new(0, 136, 0, 44)
content.BackgroundTransparency = 1
content.Parent = win
local tabs = {}
local function createTab(name, icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = ITEM
    btn.BackgroundTransparency = 1
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextColor3 = DIM
    btn.Text = icon .. "  " .. tr(name)
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = side
    corner(btn, 8)
    local pad = Instance.new("UIPadding", btn)
    pad.PaddingLeft = UDim.new(0, 10)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = ACCENT
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new()
    page.Visible = false
    page.Parent = content
    local l = Instance.new("UIListLayout", page)
    l.Padding = UDim.new(0, 6)
    local pp = Instance.new("UIPadding", page)
    pp.PaddingRight = UDim.new(0, 6)
    tabs[name] = {btn = btn, page = page}
    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do
            t.page.Visible = false
            tween(t.btn, 0.15, {BackgroundTransparency = 1, TextColor3 = DIM})
        end
        page.Visible = true
        tween(btn, 0.15, {BackgroundTransparency = 0.3, TextColor3 = TEXT})
    end)
    return page
end
local function addSection(page, text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 20)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextColor3 = ACCENT
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Text = string.upper(tr(text))
    l.Parent = page
end
local function addToggle(page, text, default, callback)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = ITEM
    row.Text = ""
    row.AutoButtonColor = false
    row.Parent = page
    corner(row, 8)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 13
    lbl.TextColor3 = TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = tr(text)
    lbl.Parent = row
    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 38, 0, 20)
    pill.Position = UDim2.new(1, -50, 0.5, -10)
    pill.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
    pill.Parent = row
    corner(pill, 10)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Parent = pill
    corner(knob, 8)
    local on = false
    local function set(v, silent)
        on = v
        tween(pill, 0.15, {BackgroundColor3 = on and ACCENT or Color3.fromRGB(70, 70, 90)})
        tween(knob, 0.15, {Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)})
        if not silent then callback(on) end
    end
    row.MouseButton1Click:Connect(function() set(not on) end)
    if default then set(true) end
    return set
end
local function addSlider(page, text, min, max, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 50)
    row.BackgroundColor3 = ITEM
    row.Parent = page
    corner(row, 8)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -70, 0, 24)
    lbl.Position = UDim2.new(0, 12, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 13
    lbl.TextColor3 = TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = tr(text)
    lbl.Parent = row
    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0, 50, 0, 24)
    val.Position = UDim2.new(1, -62, 0, 2)
    val.BackgroundTransparency = 1
    val.Font = Enum.Font.GothamBold
    val.TextSize = 13
    val.TextColor3 = ACCENT
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = row
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -24, 0, 6)
    bar.Position = UDim2.new(0, 12, 0, 34)
    bar.BackgroundColor3 = Color3.fromRGB(65, 65, 85)
    bar.Parent = row
    corner(bar, 3)
    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = ACCENT
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.Parent = bar
    corner(fill, 3)
    local function setValue(v)
        v = math.clamp(math.floor(v + 0.5), min, max)
        val.Text = tostring(v)
        fill.Size = UDim2.new((v - min) / (max - min), 0, 1, 0)
        callback(v)
    end
    setValue(default)
    local dragging = false
    local function fromInput(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        setValue(min + (max - min) * rel)
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true; fromInput(i.Position.X)
        end
    end)
    keepConnection(UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then fromInput(i.Position.X) end
    end))
    keepConnection(UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
    return setValue
end
local function addButton(page, text, callback, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = color or ITEM
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 13
    b.TextColor3 = TEXT
    b.Text = tr(text)
    b.AutoButtonColor = true
    b.Parent = page
    corner(b, 8)
    b.MouseButton1Click:Connect(function() callback(b) end)
    return b
end
local function killAuraTick()
    local myHRP, hum = getHRP(), getHum()
    if not myHRP or not hum then return end
    local knife = lp.Character:FindFirstChild("Knife")
    if not knife then
        local bpKnife = lp.Backpack:FindFirstChild("Knife")
        if bpKnife then hum:EquipTool(bpKnife); knife = bpKnife end
    end
    if not knife then return end
    for _, p in ipairs(Players:GetPlayers()) do
        local h, t = getHum(p), getHRP(p)
        if p ~= lp and h and t and h.Health > 0
            and (t.Position - myHRP.Position).Magnitude <= cfg.killRange then
            knife:Activate()
            local handle = knife:FindFirstChild("Handle")
            if firetouchinterest and handle then
                firetouchinterest(t, handle, 0)
                firetouchinterest(t, handle, 1)
            end
        end
    end
end
local function autoGunTick()
    local myHRP = getHRP()
    local drop = workspace:FindFirstChild("GunDrop", true)
    if myHRP and drop and drop:IsA("BasePart") and firetouchinterest then
        firetouchinterest(myHRP, drop, 0)
        firetouchinterest(myHRP, drop, 1)
    end
end
local function setNoclip(v)
    state.noclip = v
    if conns.noclip then conns.noclip:Disconnect(); conns.noclip = nil end
    if v then
        conns.noclip = RunService.Stepped:Connect(function()
            local c = lp.Character
            if not c then return end
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end)
    end
end
local function cleanFly()
    for _, o in ipairs(flyObjs) do if o.Parent then o:Destroy() end end
    flyObjs = {}
    if conns.fly then conns.fly:Disconnect(); conns.fly = nil end
    local hum = getHum()
    if hum then hum.PlatformStand = false end
end
local function setFly(v)
    state.fly = v
    cleanFly()
    local myHRP = getHRP()
    if not v or not myHRP then return end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bv.Velocity = Vector3.zero
    bv.Parent = myHRP
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    bg.D = 100
    bg.Parent = myHRP
    flyObjs = {bv, bg}
    conns.fly = RunService.RenderStepped:Connect(function()
        local cam, hum = workspace.CurrentCamera, getHum()
        if hum then hum.PlatformStand = true end
        local K, d = Enum.KeyCode, Vector3.zero
        if UserInputService:IsKeyDown(K.W) then d += cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(K.S) then d -= cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(K.A) then d -= cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(K.D) then d += cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(K.Space) then d += Vector3.yAxis end
        if UserInputService:IsKeyDown(K.LeftControl) then d -= Vector3.yAxis end
        if d.Magnitude == 0 and hum and hum.MoveDirection.Magnitude > 0 then
            d += hum.MoveDirection
        end
        if state.flyUp then d += Vector3.yAxis end
        if state.flyDown then d -= Vector3.yAxis end
        bv.Velocity = d.Magnitude > 0 and d.Unit * cfg.flySpeed or Vector3.zero
        bg.CFrame = cam.CFrame
    end)
end
conns.jumpReq = UserInputService.JumpRequest:Connect(function()
    if state.infJump then
        local hum = getHum()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
local ROLE_COLORS = {
    Sheriff  = Color3.fromRGB(70, 170, 255),
    Murderer = Color3.fromRGB(255, 60, 60),
    Innocent = Color3.fromRGB(80, 230, 110),
}
local espObjs = {}
local function clearESP(p)
    local o = espObjs[p]
    if o then
        if o.hl then o.hl:Destroy() end
        if o.bb then o.bb:Destroy() end
        espObjs[p] = nil
    end
end
local function clearAllESP()
    for p in pairs(espObjs) do clearESP(p) end
    local g = espFolder:FindFirstChild("GunESP")
    if g then g:Destroy() end
end
local function updateESP()
    local cam = workspace.CurrentCamera
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then
            local char = p.Character
            local head = char and char:FindFirstChild("Head")
            local hum = getHum(p)
            if state.esp and char and head and hum and hum.Health > 0 then
                local o = espObjs[p]
                if not o or o.char ~= char then
                    clearESP(p)
                    o = {char = char}
                    local hl = Instance.new("Highlight")
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.FillTransparency = 0.6
                    hl.OutlineTransparency = 0
                    hl.Adornee = char
                    hl.Parent = espFolder
                    local bb = Instance.new("BillboardGui")
                    bb.Size = UDim2.new(0, 140, 0, 44)
                    bb.StudsOffset = Vector3.new(0, 3, 0)
                    bb.AlwaysOnTop = true
                    bb.Adornee = head
                    bb.Parent = espFolder
                    local l = Instance.new("TextLabel")
                    l.Size = UDim2.new(1, 0, 1, 0)
                    l.BackgroundTransparency = 1
                    l.Font = Enum.Font.GothamBold
                    l.TextSize = 13
                    l.TextStrokeTransparency = 0.3
                    l.RichText = true
                    l.Parent = bb
                    o.hl, o.bb, o.label = hl, bb, l
                    espObjs[p] = o
                end
                local role = roleOf(p)
                local col = ROLE_COLORS[role]
                o.hl.Enabled = state.espHighlight
                o.hl.FillColor, o.hl.OutlineColor = col, col
                o.bb.Enabled = state.espNames
                local dist = math.floor((head.Position - cam.CFrame.Position).Magnitude)
                o.label.TextColor3 = col
                o.label.Text = string.format("%s\n[%s] %dHP · %dm",
                    p.DisplayName, role, math.floor(hum.Health), dist)
            else
                clearESP(p)
            end
        end
    end
    local drop = workspace:FindFirstChild("GunDrop", true)
    local g = espFolder:FindFirstChild("GunESP")
    if state.espGun and drop and drop:IsA("BasePart") then
        if not g then
            g = Instance.new("Highlight")
            g.Name = "GunESP"
            g.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            g.FillColor = Color3.fromRGB(255, 215, 60)
            g.OutlineColor = Color3.fromRGB(255, 215, 60)
            g.Parent = espFolder
        end
        g.Adornee = drop
    elseif g then
        g:Destroy()
    end
end
keepConnection(Players.PlayerRemoving:Connect(clearESP))
local function flingPlayer(target, duration)
    if not target then return end
    local myHRP = getHRP()
    if not myHRP or not getHRP(target) then return end
    local origin = myHRP.CFrame
    local wasNoclip = state.noclip
    setNoclip(false) -- для флинга нужна коллизия, иначе удар не передастся цели
    myHRP.CustomPhysicalProperties = PhysicalProperties.new(100, 0.3, 0.5)
    for _, p in ipairs(lp.Character:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide = true end
    end
    local t0, conn = os.clock(), nil
    local finished = false
    conn = RunService.Heartbeat:Connect(function()
        local hrp, tHRP = getHRP(), getHRP(target)
        local tHum = getHum(target)
        if not hrp or not tHRP or (tHum and tHum.Health <= 0)
            or os.clock() - t0 > duration then
            finished = true
            return
        end
        local vel = tHRP.AssemblyLinearVelocity
        local jitter = Vector3.new(math.random(-10, 10) / 10, 0, math.random(-10, 10) / 10)
        hrp.CFrame = tHRP.CFrame + vel * 0.12 + jitter
        hrp.AssemblyAngularVelocity = Vector3.new(0, 1e5, 0)
        hrp.AssemblyLinearVelocity = Vector3.new(
            math.random(-1, 1) * 1e5, 1e5, math.random(-1, 1) * 1e5)
    end)
    activeFlingStop = function()
        finished = true
        if conn then pcall(function() conn:Disconnect() end) end
    end
    while not finished do task.wait() end
    conn:Disconnect()
    activeFlingStop = nil
    local hrp = getHRP()
    if hrp then
        hrp.AssemblyAngularVelocity = Vector3.zero
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = origin
        hrp.CustomPhysicalProperties = nil
    end
    if wasNoclip then setNoclip(true) end
end
local function safeFling(getTarget, label, setStatusFn)
    if hubClosed or flinging then return end
    flinging = true
    task.spawn(function()
        local target = getTarget()
        if hubClosed then flinging = false; return end
        if not target then
            if not hubClosed then setStatusFn("✖ " .. label .. ": цель не найдена") end
        else
            if not hubClosed then setStatusFn("Флинг → " .. target.Name) end
            flingPlayer(target, cfg.flingTime)
            if not hubClosed then setStatusFn("✔ Готово") end
        end
        flinging = false
    end)
end
local function myGun()
    local c, bp = lp.Character, lp:FindFirstChild("Backpack")
    return (c and c:FindFirstChild("Gun")) or (bp and bp:FindFirstChild("Gun"))
end
local function getTarget()
    local center = Camera.ViewportSize / 2
    local best, bestDist
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then
            local hum = getHum(p)
            local head = p.Character and p.Character:FindFirstChild("Head")
            if hum and head and hum.Health > 0
                and (not state.aimKillerOnly or roleOf(p) == "Murderer") then
                local sp, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d <= cfg.fov and (not bestDist or d < bestDist) then
                        best, bestDist = p, d
                    end
                end
            end
        end
    end
    return best
end
local function aimPoint(p)
    local head, hrp = p.Character.Head, getHRP(p)
    local vel = hrp and hrp.AssemblyLinearVelocity or Vector3.zero
    return head.Position + vel * (cfg.predict / 100)
end
local opened = {}
local function restoreWalls(force)
    for part, o in pairs(opened) do
        if force or os.clock() - o.t > 0.25 then
            if part.Parent then
                part.CanCollide, part.CanQuery = o.cc, o.cq
            end
            opened[part] = nil
        end
    end
end
local function openPath(origin, targetPos)
    local ignore = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then table.insert(ignore, p.Character) end
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = ignore
    local myHRP = getHRP()
    for _ = 1, 8 do
        local hit = workspace:Raycast(origin, targetPos - origin, params)
        if not hit then break end
        local part = hit.Instance
        local isFloor = myHRP
            and hit.Position.Y < myHRP.Position.Y - 2.5
            and (Vector3.new(hit.Position.X, 0, hit.Position.Z)
               - Vector3.new(myHRP.Position.X, 0, myHRP.Position.Z)).Magnitude < 6
        if isFloor then
            table.insert(ignore, part)
            params.FilterDescendantsInstances = ignore
        else
            local o = opened[part]
            if not o then
                o = {cc = part.CanCollide, cq = part.CanQuery}
                opened[part] = o
            end
            o.t = os.clock()
            part.CanCollide, part.CanQuery = false, false
        end
    end
end
local setStatus -- объявлена заранее, определяется ниже вместе со статус-строкой
local function shootRemote(pos)
    local c = lp.Character
    local gun = c and c:FindFirstChild("Gun")
    local kl = gun and gun:FindFirstChild("KnifeLocal")
    local cb = kl and kl:FindFirstChild("CreateBeam")
    local rf = cb and cb:FindFirstChild("RemoteFunction")
    if not rf then return false end
    task.spawn(function()
        pcall(function() rf:InvokeServer(1, pos, "AH2") end)
    end)
    return true
end
local function hasLineOfSight(pos)
    local ignore = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then table.insert(ignore, p.Character) end
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = ignore
    local origin = Camera.CFrame.Position
    return workspace:Raycast(origin, pos - origin, params) == nil
end
local lastShot = 0
RunService:BindToRenderStep("MM2Aim", Enum.RenderPriority.Camera.Value + 1, function()
    Camera = workspace.CurrentCamera
    if not (state.aim or state.autoShoot or state.wallbang) then
        if next(opened) then restoreWalls(true) end
        return
    end
    local holding = not state.aimHold
        or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    local gun = myGun()
    local target = (gun or state.wallbang) and getTarget() or nil
    if target and gun then
        local pos = aimPoint(target)
        if state.aim and holding then
            local goal = CFrame.new(Camera.CFrame.Position, pos)
            Camera.CFrame = Camera.CFrame:Lerp(goal, math.clamp(cfg.smooth / 100, 0.01, 1))
        end
        if state.autoShoot and os.clock() - lastShot >= cfg.shootDelay then
            local hum = getHum()
            if hum and gun.Parent ~= lp.Character then hum:EquipTool(gun) end
            if gun.Parent == lp.Character
                and (state.wallbang or hasLineOfSight(pos)) then
                lastShot = os.clock()
                if not shootRemote(pos) then
                    setStatus("✖ Не нашёл remote выстрела — включи шпион (Misc)", Color3.fromRGB(228, 96, 106))
                end
            end
        end
    end
    restoreWalls(false)
end)
local function findCoinContainers()
    local result = {}
    for _, item in ipairs(workspace:GetDescendants()) do
        if item.Name == "CoinContainer" then
            table.insert(result, item)
        end
    end
    return result
end
local function nearestCoin(fromPos, ignoredUntil)
    local best, bestDist, total, bestContainer, available = nil, nil, 0, nil, 0
    local now = os.clock()
    local containers = findCoinContainers()
    for _, container in ipairs(containers) do
        for _, coin in ipairs(container:GetDescendants()) do
            if coin:IsA("BasePart") and coin.Name == "Coin_Server" and coin.Parent then
                total += 1
                local retryAt = ignoredUntil[coin]
                local canTouch = true
                pcall(function() canTouch = coin.CanTouch end)
                if canTouch and (not retryAt or now >= retryAt) then
                    available += 1
                    local pos = coin.Position
                    if pos.X == pos.X and pos.Y == pos.Y and pos.Z == pos.Z then
                        local distance = (pos - fromPos).Magnitude
                        if not bestDist or distance < bestDist then
                            best, bestDist, bestContainer = coin, distance, container
                        end
                    end
                end
            end
        end
    end
    return best, total, bestContainer, #containers, available
end
local function touchCoinParts(coin)
    if type(firetouchinterest) ~= "function" then return false end
    local character = lp.Character
    if not character then return false end
    local names = {
        "HumanoidRootPart", "LowerTorso", "UpperTorso", "Torso",
        "LeftFoot", "RightFoot", "Left Leg", "Right Leg",
    }
    local fired = false
    for _, name in ipairs(names) do
        local part = character:FindFirstChild(name)
        if part and part:IsA("BasePart") then
            local ok = pcall(function()
                firetouchinterest(part, coin, 0)
                firetouchinterest(part, coin, 1)
            end)
            fired = fired or ok
        end
    end
    return fired
end
local function isCoinBagFull()
    local pg = lp:FindFirstChildOfClass("PlayerGui")
    if not pg then return false end
    for _, obj in ipairs(pg:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
            local current, maximum = tostring(obj.Text):match("(%d+)%s*/%s*(%d+)")
            current, maximum = tonumber(current), tonumber(maximum)
            if current and maximum and maximum > 0 and current >= maximum then
                local n = obj.Name
                local parent = obj.Parent
                for _ = 1, 3 do
                    if parent then
                        n ..= " " .. parent.Name
                        parent = parent.Parent
                    end
                end
                n = n:lower()
                if n:find("coin", 1, true) or n:find("bag", 1, true) or maximum == 40 then
                    return true, current, maximum
                end
            end
        end
    end
    return false
end
local sessionStats = {
    startedAt = os.time(),
    coinsCollected = 0,
    roundsSeen = 0,
    deathsSeen = 0,
    roleSeconds = {Murderer = 0, Sheriff = 0, Innocent = 0},
    events = {},
    lastMap = nil,
    lastRole = nil,
    lastAliveCount = 0,
}
local farmRunId = 0
local function travelFarmTarget(hrp, hum, targetPosition, lookAtPosition, speed, thisRun, fixedRotation)
    if not hrp or not hum or hum.Health <= 0 then return false end
    local goal
    if fixedRotation then
        goal = CFrame.new(targetPosition) * fixedRotation
    else
        local look = lookAtPosition or (targetPosition + hrp.CFrame.LookVector)
        if (look - targetPosition).Magnitude < 0.01 then look = targetPosition + Vector3.new(0, 0, -1) end
        goal = CFrame.lookAt(targetPosition, look)
    end
    local distance = (hrp.Position - targetPosition).Magnitude
    local duration = math.clamp(distance / math.max(speed, 1), 0.05, 4)
    local tw = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = goal})
    tw:Play()
    local started = os.clock()
    local interrupted = false
    while state.farm and farmRunId == thisRun and not hubClosed and os.clock() - started < duration do
        if not hrp.Parent or not hum.Parent or hum.Health <= 0 then
            interrupted = true
            break
        end
        hrp.AssemblyLinearVelocity = Vector3.zero
        task.wait()
    end
    if tw.PlaybackState == Enum.PlaybackState.Playing then tw:Cancel() end
    if interrupted or not state.farm or farmRunId ~= thisRun or hubClosed then return false end
    if hrp.Parent then
        hrp.CFrame = goal
        hrp.AssemblyLinearVelocity = Vector3.zero
    end
    return true
end
local function startFarm()
    farmRunId += 1
    local thisRun = farmRunId
    task.spawn(function()
        local originallyNoclipped = state.noclip
        local farmEnabledNoclip = false
        local ignoredUntil = {}
        local failedAttempts = {}
        local sawCoinsThisRound = false
        local noCoinsSince = nil
        local lastRoleAction = 0
        local combatAfterFarm = false
        local function enableFarmNoclip()
            if not state.noclip then
                setNoclip(true)
                farmEnabledNoclip = true
            end
        end
        local function tryPickupGun(hrp, hum)
            local gun = myGun()
            if gun then
                if gun.Parent ~= lp.Character then pcall(function() hum:EquipTool(gun) end) end
                return myGun()
            end
            local drop = workspace:FindFirstChild("GunDrop", true)
            if drop and drop:IsA("BasePart") then
                enableFarmNoclip()
                hum.PlatformStand = true
                local distance = (drop.Position - hrp.Position).Magnitude
                if distance > 5 then
                    travelFarmTarget(hrp, hum, drop.Position, nil,
                        math.max(cfg.farmSpeed, 1), thisRun, FARM_ROTATION)
                end
                if state.farm and farmRunId == thisRun and drop.Parent
                    and type(firetouchinterest) == "function" then
                    pcall(function()
                        firetouchinterest(hrp, drop, 0)
                        firetouchinterest(hrp, drop, 1)
                    end)
                end
                task.wait(0.12)
                gun = myGun()
                if gun and gun.Parent ~= lp.Character then pcall(function() hum:EquipTool(gun) end) end
                return myGun()
            end
            return nil
        end
        local function attackMurdererAsSheriff(hrp, hum)
            enableFarmNoclip()
            hum.PlatformStand = true
            local gun = tryPickupGun(hrp, hum)
            if not gun then
                setStatus("Фарм завершён: жду выпавший пистолет", Color3.fromRGB(232, 176, 78))
                task.wait(0.2)
                return
            end
            local murderer = findByRole("Murderer")
            local targetRoot = murderer and getHRP(murderer)
            local head = murderer and murderer.Character and murderer.Character:FindFirstChild("Head")
            if not murderer or not targetRoot or not head then
                setStatus("Пистолет получен: ищу убийцу", Color3.fromRGB(232, 176, 78))
                task.wait(0.15)
                return
            end
            if gun.Parent ~= lp.Character then pcall(function() hum:EquipTool(gun) end) end
            local distance = (targetRoot.Position - hrp.Position).Magnitude
            if distance > 18 then
                local approach = targetRoot.Position - targetRoot.CFrame.LookVector * 7
                travelFarmTarget(hrp, hum, approach, targetRoot.Position,
                    math.max(cfg.farmSpeed * 2, 90), thisRun, FARM_ROTATION)
            end
            targetRoot = getHRP(murderer)
            head = murderer.Character and murderer.Character:FindFirstChild("Head")
            if targetRoot and head and gun.Parent == lp.Character
                and os.clock() - lastRoleAction >= math.max(cfg.shootDelay, 0.25) then
                lastRoleAction = os.clock()
                local predicted = head.Position + targetRoot.AssemblyLinearVelocity * (cfg.predict / 100)
                if shootRemote(predicted) then
                    setStatus("Пистолет: лечу к убийце и стреляю", Color3.fromRGB(74, 200, 140))
                else
                    setStatus("Пистолет: не найден remote выстрела", Color3.fromRGB(228, 96, 106))
                end
            end
            task.wait(0.05)
        end
        local function murdererKillAura(hrp, hum)
            local knife = findTool(lp, "Knife")
            if not knife then
                setStatus("Убийца: ожидаю нож", Color3.fromRGB(232, 176, 78))
                task.wait(0.15)
                return
            end
            enableFarmNoclip()
            hum.PlatformStand = true
            if knife.Parent ~= lp.Character then pcall(function() hum:EquipTool(knife) end) end
            local nearest, nearestDistance
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= lp then
                    local targetHum, targetRoot = getHum(player), getHRP(player)
                    if targetHum and targetRoot and targetHum.Health > 0 then
                        local distance = (targetRoot.Position - hrp.Position).Magnitude
                        if not nearestDistance or distance < nearestDistance then
                            nearest, nearestDistance = player, distance
                        end
                    end
                end
            end
            if nearest and nearestDistance > 6 then
                local targetRoot = getHRP(nearest)
                if targetRoot then
                    local approach = targetRoot.Position - targetRoot.CFrame.LookVector * 3
                    travelFarmTarget(hrp, hum, approach, targetRoot.Position,
                        math.max(cfg.farmSpeed * 2, 90), thisRun, FARM_ROTATION)
                end
            end
            if state.farm and farmRunId == thisRun and knife.Parent == lp.Character then
                killAuraTick()
                if nearest then
                    setStatus("Убийца: Kill Aura · " .. nearest.Name, Color3.fromRGB(74, 200, 140))
                else
                    setStatus("Убийца: живых целей не найдено", Color3.fromRGB(74, 200, 140))
                end
            end
            task.wait(0.06)
        end
        while state.farm and farmRunId == thisRun and not hubClosed do
            local hrp, hum = getHRP(), getHum()
            if not hrp or not hum or hum.Health <= 0 then
                setStatus("Фарм: персонаж загружается — жду", Color3.fromRGB(232, 176, 78))
                task.wait(0.15)
            else
                local myRole = roleOf(lp)
                if myRole == "Murderer" then
                    murdererKillAura(hrp, hum)
                else
                    local coin, totalCoins, container, containerCount, availableCoins =
                        nearestCoin(hrp.Position, ignoredUntil)
                    if containerCount == 0 then
                        sawCoinsThisRound = false
                        noCoinsSince = nil
                        combatAfterFarm = false
                        setStatus("Фарм: нет активной карты — жду раунд", Color3.fromRGB(232, 176, 78))
                        task.wait(0.2)
                    else
                        local bagFull, bagCurrent, bagMaximum = isCoinBagFull()
                        if totalCoins > 0 then sawCoinsThisRound = true end
                        if not combatAfterFarm and bagFull then
                            combatAfterFarm = true
                            setStatus("Монеты собраны: сумка полная — перехожу за пистолетом", Color3.fromRGB(232, 176, 78))
                        end
                        if not combatAfterFarm and coin and container then
                            noCoinsSince = nil
                            enableFarmNoclip()
                            hum.PlatformStand = true
                            local approachPosition = coin.Position + getFarmOffset()
                            setStatus("Фарм: подлетаю к Coin_Server · найдено " .. totalCoins .. " · X=90° · " .. farmOffsetMode, Color3.fromRGB(74, 200, 140))
                            local arrived = travelFarmTarget(hrp, hum, approachPosition, nil,
                                math.max(cfg.farmSpeed, 1), thisRun, FARM_ROTATION)
                            if arrived and state.farm and farmRunId == thisRun and coin.Parent
                                and container.Parent and coin:IsDescendantOf(container) then
                                hrp.CFrame = CFrame.new(coin.Position + getFarmOffset()) * FARM_ROTATION
                                hrp.AssemblyLinearVelocity = Vector3.zero
                                RunService.Heartbeat:Wait()
                                RunService.Heartbeat:Wait()
                                local collected = false
                                for attempt = 1, 7 do
                                    if not state.farm or farmRunId ~= thisRun or hubClosed then break end
                                    if not coin.Parent or not coin:IsDescendantOf(container) then
                                        collected = true
                                        break
                                    end
                                    if hrp.Parent then
                                        hrp.CFrame = CFrame.new(coin.Position + getFarmOffset()) * FARM_ROTATION
                                        hrp.AssemblyLinearVelocity = Vector3.zero
                                    end
                                    touchCoinParts(coin)
                                    RunService.Heartbeat:Wait()
                                    if not coin.Parent or not coin:IsDescendantOf(container) then
                                        collected = true
                                        break
                                    end
                                    task.wait(0.06)
                                end
                                if collected then
                                    sessionStats.coinsCollected = (sessionStats.coinsCollected or 0) + 1
                                    ignoredUntil[coin] = os.clock() + 30
                                    failedAttempts[coin] = nil
                                    setStatus("Фарм: монета подобрана ✓ · осталось " .. math.max(totalCoins - 1, 0), Color3.fromRGB(74, 200, 140))
                                else
                                    failedAttempts[coin] = (failedAttempts[coin] or 0) + 1
                                    local failures = failedAttempts[coin]
                                    ignoredUntil[coin] = os.clock() + (failures >= 2 and 20 or 3)
                                    setStatus("Фарм: монета не сработала — пропускаю (попытка " .. failures .. ")", Color3.fromRGB(232, 176, 78))
                                end
                            elseif coin and coin.Parent then
                                ignoredUntil[coin] = os.clock() + 2
                            end
                        elseif not combatAfterFarm and sawCoinsThisRound then
                            if availableCoins == 0 then
                                noCoinsSince = noCoinsSince or os.clock()
                                if os.clock() - noCoinsSince >= 1.5 then
                                    combatAfterFarm = true
                                    setStatus("Монеты закончились — беру пистолет и лечу к убийце", Color3.fromRGB(232, 176, 78))
                                else
                                    setStatus("Фарм: проверяю, остались ли монеты", Color3.fromRGB(232, 176, 78))
                                    task.wait(0.1)
                                end
                            else
                                noCoinsSince = nil
                                setStatus("Фарм: ищу доступную монету", Color3.fromRGB(232, 176, 78))
                                task.wait(0.1)
                            end
                        elseif not combatAfterFarm then
                            setStatus("Фарм: жду появления Coin_Server на карте", Color3.fromRGB(232, 176, 78))
                            task.wait(0.15)
                        end
                        if combatAfterFarm and state.farm and farmRunId == thisRun then
                            attackMurdererAsSheriff(hrp, hum)
                        end
                    end
                end
            end
        end
        local currentHum = getHum()
        if currentHum then currentHum.PlatformStand = state.fly end
        if farmEnabledNoclip and not originallyNoclipped and state.noclip then setNoclip(false) end
    end)
end
local function speedGlitchTick()
    local hum, hrp = getHum(), getHRP()
    if not hum or not hrp or hum.Health <= 0 then return end
    local dir = hum.MoveDirection
    if dir.Magnitude == 0 then return end
    if hum.FloorMaterial ~= Enum.Material.Air then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    local v = hrp.AssemblyLinearVelocity
    local horiz = Vector3.new(v.X, 0, v.Z):Lerp(dir.Unit * cfg.sgSpeed, 0.25)
    hrp.AssemblyLinearVelocity = Vector3.new(horiz.X, v.Y, horiz.Z)
end
local animTrack
local function stopAnim()
    if animTrack then
        pcall(function() animTrack:Stop(); animTrack:Destroy() end)
        animTrack = nil
    end
end
local function playAnim(id)
    local hum = getHum()
    if not hum or not id then return end
    stopAnim()
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end
    local a = Instance.new("Animation")
    a.AnimationId = "rbxassetid://" .. tostring(id)
    local ok, track = pcall(function() return animator:LoadAnimation(a) end)
    if not ok or not track then
        setStatus("✖ Анимация не загрузилась", Color3.fromRGB(228, 96, 106))
        return
    end
    track.Priority = Enum.AnimationPriority.Action
    track.Looped = true
    track:Play()
    track:AdjustSpeed(cfg.animSpeed / 10)
    animTrack = track
    setStatus("▶ Анимация " .. tostring(id), Color3.fromRGB(74, 200, 140))
end
local EMOTES = {
    {"Танец 1",  507771019, 182435998},
    {"Танец 2",  507771955, 182436842},
    {"Танец 3",  507777623, 182436935},
    {"Приветствие", 507770239, 128777973},
    {"Указать",  507770453, 128853357},
    {"Ура",      507770677, 129423030},
    {"Смех",     507770818, 129423131},
}
local function isR15()
    local h = getHum()
    return h ~= nil and h.RigType == Enum.HumanoidRigType.R15
end
local function grabGunOnce()
    local hrp = getHRP()
    local drop = workspace:FindFirstChild("GunDrop", true)
    if not hrp or not drop or not drop:IsA("BasePart") then
        setStatus("✖ Пистолет не выпал (шериф ещё жив)", Color3.fromRGB(232, 176, 78))
        return
    end
    local back = hrp.CFrame
    if firetouchinterest then
        firetouchinterest(hrp, drop, 0)
        firetouchinterest(hrp, drop, 1)
    end
    task.wait(0.2)
    if not findTool(lp, "Gun") then
        hrp.CFrame = drop.CFrame
        task.wait(0.3)
        local h2 = getHRP()
        if h2 then h2.CFrame = back end
    end
    if findTool(lp, "Gun") then
        setStatus("✔ Пистолет подобран", Color3.fromRGB(74, 200, 140))
    else
        setStatus("✖ Не получилось подобрать", Color3.fromRGB(228, 96, 106))
    end
end
local function shootMurderer()
    local murderer = findByRole("Murderer")
    if not murderer then
        setStatus("✖ Убийца не найден (виден только с ножом в руках)", Color3.fromRGB(232, 176, 78))
        return
    end
    local gun = myGun()
    if not gun then
        setStatus("✖ У тебя нет пистолета", Color3.fromRGB(232, 176, 78))
        return
    end
    local hum = getHum()
    if hum and gun.Parent ~= lp.Character then
        hum:EquipTool(gun)
        task.wait(0.2)
    end
    local head = murderer.Character and murderer.Character:FindFirstChild("Head")
    local hrp = getHRP(murderer)
    if not head then return end
    local vel = hrp and hrp.AssemblyLinearVelocity or Vector3.zero
    local pos = head.Position + vel * (cfg.predict / 100)
    if shootRemote(pos) then
        setStatus("🎯 Выстрел в " .. murderer.Name, Color3.fromRGB(74, 200, 140))
    else
        setStatus("✖ Не нашёл remote выстрела — включи шпион (Misc)", Color3.fromRGB(228, 96, 106))
    end
end
local pCombat = createTab("Combat",   "⚔")
local pFarm   = createTab("Farm",     "💰")
local pAnim   = createTab("Anim",     "🎭")
local pTroll  = createTab("Троллинг", "🤡")
local function resetTroll()
    local hum = getHum()
    if not hum then return end
    hum.WalkSpeed = 16
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator then
        for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:AdjustSpeed(1) end
    end
end
local function trollTick()
    local hum = getHum()
    if not hum then return end
    hum.WalkSpeed = cfg.trollSpeed
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator then
        for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
            t:AdjustSpeed(cfg.trollAnim / 100)
        end
    end
end
local lastSafeCF, lastSafeAt = nil, 0
local function setAntiFling(v)
    state.antiFling = v
    if conns.antiFling then conns.antiFling:Disconnect(); conns.antiFling = nil end
    if not v then return end
    conns.antiFling = RunService.Stepped:Connect(function()
        for _, p in ipairs(Players:GetPlayers()) do
            local c = p ~= lp and p.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
                end
            end
        end
        local hrp = getHRP()
        if not hrp then return end
        local own = state.fly or state.troll or state.speedGlitch or state.farm or flinging
        local vel, spin = hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity
        local hv = Vector3.new(vel.X, math.max(vel.Y, 0), vel.Z).Magnitude
        if not own and (hv > 120 or spin.Magnitude > 60) then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            if lastSafeCF then hrp.CFrame = lastSafeCF end
        elseif os.clock() - lastSafeAt > 0.25 and hv < 60 then
            lastSafeCF, lastSafeAt = hrp.CFrame, os.clock()
        end
    end)
end
local kickHooked = false
local function setAntiKick(v)
    state.antiKick = v
    if not v then return end
    if not (hookmetamethod and getnamecallmethod) then
        setStatus("✖ Executor не поддерживает hookmetamethod", Color3.fromRGB(228, 96, 106))
        return
    end
    if kickHooked then return end
    kickHooked = true
    local old
    old = hookmetamethod(game, "__namecall", function(self, ...)
        if state.antiKick and self == lp and getnamecallmethod():lower() == "kick" then
            return
        end
        return old(self, ...)
    end)
end
local function setAntiAfk(v)
    state.antiAfk = v
    if conns.idled then conns.idled:Disconnect(); conns.idled = nil end
    if not v then return end
    conns.idled = lp.Idled:Connect(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end
local voteClicked = setmetatable({}, {__mode = "k"})
local function guiVisible(o)
    local p = o
    while p and p:IsA("GuiObject") do
        if not p.Visible then return false end
        p = p.Parent
    end
    local sg = o:FindFirstAncestorOfClass("ScreenGui")
    return sg == nil or sg.Enabled
end
local function looksLikeVote(o)
    local s = o.Name .. " " .. (o:IsA("TextButton") and o.Text or "")
    for _, w in ipairs(cfg.voteWords) do
        if s:find(w, 1, true) or s:lower():find(w:lower(), 1, true) then return true end
    end
    return false
end
local function pressButton(btn)
    local ok = false
    if firesignal then
        ok = pcall(firesignal, btn.MouseButton1Click)
        pcall(firesignal, btn.Activated)
    end
    if not ok and getconnections then
        for _, c in ipairs(getconnections(btn.MouseButton1Click)) do
            pcall(function() c:Fire() end)
        end
        ok = true
    end
    return ok
end
local function setAutoVote(v)
    state.autoVote = v
    if not v then return end
    task.spawn(function()
        while state.autoVote do
            local pg = lp:FindFirstChildOfClass("PlayerGui")
            local found = {}
            if pg then
                for _, o in ipairs(pg:GetDescendants()) do
                    if (o:IsA("TextButton") or o:IsA("ImageButton"))
                        and o.AbsoluteSize.X > 0 and guiVisible(o) and looksLikeVote(o)
                        and os.clock() - (voteClicked[o] or 0) > 20 then
                        table.insert(found, o)
                    end
                end
            end
            if #found > 0 then
                local btn = cfg.voteRandom and found[math.random(#found)] or found[1]
                voteClicked[btn] = os.clock()
                if pressButton(btn) then
                    setStatus("🗳 Голос: " .. btn.Name, Color3.fromRGB(74, 200, 140))
                end
            end
            task.wait(1.5)
        end
    end)
end
local pVisual = createTab("Visuals",  "👁")
local pMove   = createTab("Movement", "🏃")
local pFling  = createTab("Fling",    "🌀")
local pMisc   = createTab("Misc",     "⚙")
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -150, 0, 14)
statusLbl.Position = UDim2.new(0, 136, 1, -18)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.TextColor3 = DIM
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.Text = tr("Готово")
statusLbl.Parent = win
function setStatus(t, c)
    if hubClosed then return end
    statusLbl.Text = tr(t)
    statusLbl.TextColor3 = c or DIM
end
addSection(pCombat, "Убийца")
addToggle(pCombat, "Kill Aura (нужен нож)", false, function(v) state.killAura = v end)
addSlider(pCombat, "Радиус Kill Aura", 5, 500, cfg.killRange, function(v) cfg.killRange = v end)
addSection(pCombat, "Шериф")
addToggle(pCombat, "Авто подбор пистолета", false, function(v) state.autoGun = v end)
addSection(pCombat, "Аим и стрельба")
addToggle(pCombat, "Аимбот (камера → цель)", false, function(v) state.aim = v end)
addToggle(pCombat, "Аим только по ПКМ",      false, function(v) state.aimHold = v end)
addToggle(pCombat, "Цель: только убийца",    true,  function(v) state.aimKillerOnly = v end)
addToggle(pCombat, "Авто-выстрел",           false, function(v) state.autoShoot = v end)
addToggle(pCombat, "Выстрел сквозь стены",   false, function(v)
    state.wallbang = v
    if not v then restoreWalls(true) end
end)
addSlider(pCombat, "FOV захвата (px)",    50, 600, cfg.fov,     function(v) cfg.fov = v end)
addSlider(pCombat, "Плавность аима",       1, 100, cfg.smooth,  function(v) cfg.smooth = v end)
addSlider(pCombat, "Упреждение (×0.01 c)", 0,  30, cfg.predict, function(v) cfg.predict = v end)
addSlider(pCombat, "Пауза выстрела (×0.1 c)", 3, 20, math.floor(cfg.shootDelay * 10),
    function(v) cfg.shootDelay = v / 10 end)
addSection(pFarm, tr("Сначала монеты → затем пистолет и бой · Убийца → Kill Aura"))
addSection(pFarm, "Монеты")
local setFarmUI = addToggle(pFarm, "Авто-фарм монет", false, function(v)
    state.farm = v
    if v then
        startFarm()
    else
        farmRunId += 1
    end
end)
addSection(pFarm, "Положение персонажа")
addSection(pFarm, "Фиксированная поза: X = 90° · Y = 0° · Z = 0°")
addSection(pFarm, "Смещение при сборе монеты")
local farmOffsetYButton, farmOffsetZButton
local function refreshFarmOffsetButtons()
    if farmOffsetYButton then farmOffsetYButton.BackgroundColor3 = farmOffsetMode == "Y-4" and ACCENT or ITEM end
    if farmOffsetZButton then farmOffsetZButton.BackgroundColor3 = farmOffsetMode == "Z+4" and ACCENT or ITEM end
end
local function chooseFarmOffset(mode)
    farmOffsetMode = mode
    refreshFarmOffsetButtons()
    setStatus(mode == "Z+4" and "Фарм: выбрано смещение Z = +4" or "Фарм: выбрано смещение Y = -4", Color3.fromRGB(74, 200, 140))
end
farmOffsetYButton = addButton(pFarm, "⬇  Опускаться: Y = -4", function() chooseFarmOffset("Y-4") end, ITEM)
farmOffsetZButton = addButton(pFarm, "↗  Смещение: Z = +4", function() chooseFarmOffset("Z+4") end, ITEM)
refreshFarmOffsetButtons()
addSection(pFarm, "После монет: автоматически беру GunDrop и лечу к убийце")
addSection(pFarm, "За убийцу: постоянная Kill Aura")
addSection(pFarm, "Скорость")
addSlider(pFarm, "Скорость перелёта", 15, 300, cfg.farmSpeed, function(v) cfg.farmSpeed = v end)
addSection(pTroll, "Медленный бег")
local setTrollUI = addToggle(pTroll, "«Медленный» бег на скорости 1000", false, function(v)
    state.troll = v
    if not v then resetTroll() end
end)
addSlider(pTroll, "Реальная скорость (WalkSpeed)", 16, 1000, cfg.trollSpeed, function(v) cfg.trollSpeed = v end)
addSlider(pTroll, "Скорость анимации ног (%)", 1, 1000000, cfg.trollAnim, function(v) cfg.trollAnim = v end)
addSection(pAnim, "Эмоции Roblox (R15 / R6 подбираются сами)")
for _, e in ipairs(EMOTES) do
    addButton(pAnim, "🎭  " .. tr(e[1]), function()
        playAnim(isR15() and e[2] or e[3])
    end)
end
addSlider(pAnim, "Скорость (×0.1)", 1, 30, cfg.animSpeed, function(v)
    cfg.animSpeed = v
    if animTrack then animTrack:AdjustSpeed(v / 10) end
end)
addButton(pAnim, "⏹  Остановить анимацию", function() stopAnim() end, Color3.fromRGB(150, 60, 80))
addSection(pAnim, "Свой ID из каталога")
local animBox = Instance.new("TextBox")
animBox.Size = UDim2.new(1, 0, 0, 34)
animBox.BackgroundColor3 = ITEM
animBox.TextColor3 = TEXT
animBox.PlaceholderColor3 = DIM
animBox.PlaceholderText = tr("ID анимации, например 507771019")
animBox.Text = ""
animBox.ClearTextOnFocus = false
animBox.Font = Enum.Font.Gotham
animBox.TextSize = 13
animBox.Parent = pAnim
corner(animBox, 8)
addButton(pAnim, "▶  Играть свой ID", function()
    local id = animBox.Text:match("%d+")
    if id then
        playAnim(id)
    else
        setStatus("✖ Введи числовой ID анимации", Color3.fromRGB(232, 176, 78))
    end
end, ACCENT)
addSection(pVisual, "ESP игроков")
addToggle(pVisual, "ESP ролей", false, function(v)
    state.esp = v
    if not v then clearAllESP() end
end)
addToggle(pVisual, "Подсветка (Highlight)", true, function(v) state.espHighlight = v end)
addToggle(pVisual, "Ник · роль · HP · дистанция", true, function(v) state.espNames = v end)
addSection(pVisual, "Предметы")
addToggle(pVisual, "ESP пистолета", false, function(v)
    state.espGun = v
    if not v then
        local g = espFolder:FindFirstChild("GunESP")
        if g then g:Destroy() end
    end
end)
addSection(pMove, "Перемещение")
local setNoclipUI = addToggle(pMove, "Ноклип", false, setNoclip)
local setFlyUI = addToggle(pMove, "Флай (WASD · джойстик · ▲▼)", false, setFly)
addSlider(pMove, "Скорость флая", 20, 200, cfg.flySpeed, function(v) cfg.flySpeed = v end)
addToggle(pMove, "Бесконечный прыжок", false, function(v) state.infJump = v end)
local setSGUI = addToggle(pMove, "Спид-глич (авто-прыжки)", false, function(v) state.speedGlitch = v end)
addSlider(pMove, "Скорость спид-глича", 20, 200, cfg.sgSpeed, function(v) cfg.sgSpeed = v end)
addSection(pMove, "Параметры персонажа")
addToggle(pMove, "Своя скорость бега", false, function(v)
    state.speed = v
    if not v then local h = getHum(); if h then h.WalkSpeed = 16 end end
end)
addSlider(pMove, "WalkSpeed", 16, 120, cfg.walkSpeed, function(v) cfg.walkSpeed = v end)
addToggle(pMove, "Своя высота прыжка", false, function(v)
    state.jump = v
    if not v then local h = getHum(); if h then h.JumpPower = 50 end end
end)
addSlider(pMove, "JumpPower", 50, 200, cfg.jumpPower, function(v) cfg.jumpPower = v end)
addSection(pFling, "Быстрый флинг")
addSlider(pFling, "Длительность (×0.1 c)", 5, 40, math.floor(cfg.flingTime * 10),
    function(v) cfg.flingTime = v / 10 end)
addButton(pFling, "🌀  Флинг шерифа", function()
    safeFling(function() return findByRole("Sheriff") end, "Шериф", setStatus)
end)
addButton(pFling, "🌀  Флинг убийцы", function()
    safeFling(function() return findByRole("Murderer") end, "Убийца", setStatus)
end)
addButton(pFling, "💥  Флинг всех", function()
    if flinging then return end
    flinging = true
    task.spawn(function()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and getHRP(p) then
                setStatus("Флинг → " .. p.Name)
                flingPlayer(p, cfg.flingTime)
                task.wait(0.15)
            end
        end
        setStatus("✔ Флинг всех завершён")
        flinging = false
    end)
end, Color3.fromRGB(150, 60, 80))
addSection(pFling, "Выбрать игрока")
local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, 0, 0, 0)
playerListFrame.AutomaticSize = Enum.AutomaticSize.Y
playerListFrame.BackgroundTransparency = 1
playerListFrame.Parent = pFling
local plLayout = Instance.new("UIListLayout", playerListFrame)
plLayout.Padding = UDim.new(0, 4)
local function refreshPlayers()
    for _, c in ipairs(playerListFrame:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, 0, 0, 30)
            b.BackgroundColor3 = ITEM
            b.Font = Enum.Font.Gotham
            b.TextSize = 12
            b.TextColor3 = TEXT
            b.Text = p.DisplayName .. "  (@" .. p.Name .. ")"
            b.Parent = playerListFrame
            corner(b, 7)
            b.MouseButton1Click:Connect(function()
                safeFling(function() return p end, p.Name, setStatus)
            end)
        end
    end
end
addButton(pFling, "↻  Обновить список игроков", refreshPlayers)
keepConnection(Players.PlayerAdded:Connect(function() task.wait(0.5); if not hubClosed then refreshPlayers() end end))
keepConnection(Players.PlayerRemoving:Connect(function() task.wait(0.1); if not hubClosed then refreshPlayers() end end))
refreshPlayers()
addSection(pMisc, "Лоадер")
local runBtn
local busy = false
runBtn = addButton(pMisc, "▶  Запустить внешний лоадер", function()
    if busy then return end
    if LOADER_URL == "" then
        setStatus("✖ Не указан LOADER_URL", Color3.fromRGB(228, 96, 106))
        return
    end
    busy = true
    runBtn.Text = tr("Загрузка...")
    task.spawn(function()
        setStatus("1/3 Скачиваю лоадер...", Color3.fromRGB(232, 176, 78))
        local okGet, body = fetchWithTimeout(LOADER_URL, 15)
        if not okGet then
            setStatus("✖ Скачивание: " .. tostring(body), Color3.fromRGB(228, 96, 106))
            runBtn.Text = tr("▶  Повторить"); busy = false; return
        end
        setStatus("2/3 Компилирую (" .. #body .. " байт)...", Color3.fromRGB(232, 176, 78))
        local chunk, err = loadstring(body)
        if not chunk then
            setStatus("✖ Компиляция: " .. tostring(err), Color3.fromRGB(228, 96, 106))
            runBtn.Text = tr("▶  Повторить"); busy = false; return
        end
        setStatus("3/3 Лоадер запущен", Color3.fromRGB(74, 200, 140))
        runBtn.Text = tr("✔  Запущено")
        task.spawn(function()
            local okRun, runErr = pcall(chunk)
            if not okRun then
                setStatus("✖ Лоадер: " .. tostring(runErr), Color3.fromRGB(228, 96, 106))
                runBtn.Text = tr("▶  Повторить")
            end
            busy = false
        end)
    end)
end, ACCENT)
addSection(pMisc, "Защита")
local setAFUI = addToggle(pMisc, "Анти-флинг", false, setAntiFling)
addToggle(pMisc, "Анти-кик (только клиентский)", false, setAntiKick)
addToggle(pMisc, "Анти-AFK", false, setAntiAfk)
addSection(pMisc, "Голосование")
addToggle(pMisc, "Авто-голосование", false, setAutoVote)
addToggle(pMisc, "Случайный вариант", false, function(v) cfg.voteRandom = v end)
local voteBox = Instance.new("TextBox")
voteBox.Size = UDim2.new(1, 0, 0, 34)
voteBox.BackgroundColor3 = ITEM
voteBox.TextColor3 = TEXT
voteBox.PlaceholderColor3 = DIM
voteBox.PlaceholderText = tr("Слова кнопки через запятую")
voteBox.Text = table.concat(cfg.voteWords, ", ")
voteBox.ClearTextOnFocus = false
voteBox.Font = Enum.Font.Gotham
voteBox.TextSize = 13
voteBox.Parent = pMisc
corner(voteBox, 8)
voteBox.FocusLost:Connect(function()
    local words = {}
    for w in voteBox.Text:gmatch("[^,]+") do
        w = w:gsub("^%s+", ""):gsub("%s+$", "")
        if w ~= "" then table.insert(words, w) end
    end
    if #words > 0 then cfg.voteWords = words end
end)
addSection(pMisc, "Отладка")
local spyOn, oldNC = false, nil
addToggle(pMisc, "Шпион remote (вывод в F9)", false, function(v)
    spyOn = v
    if v and hookmetamethod and not oldNC then
        oldNC = hookmetamethod(game, "__namecall", function(self, ...)
            local m = getnamecallmethod()
            if spyOn and (m == "FireServer" or m == "InvokeServer") then
                warn("[SPY]", m, self:GetFullName(), ...)
            end
            return oldNC(self, ...)
        end)
    end
end)
addSection(pMisc, "Меню")
addButton(pMisc, "⛔  Выключить всё и закрыть", function()
    if shutdownHub then shutdownHub() end
end, Color3.fromRGB(180, 55, 65))
local espTimer = 0
conns.main = RunService.Heartbeat:Connect(function(dt)
    if state.killAura and not flinging then killAuraTick() end
    if state.autoGun then autoGunTick() end
    if state.speedGlitch then speedGlitchTick() end
    if state.troll then trollTick() end
    local hum = getHum()
    if hum then
        if state.speed then hum.WalkSpeed = cfg.walkSpeed end
        if state.jump then
            hum.UseJumpPower = true
            hum.JumpPower = cfg.jumpPower
        end
    end
    espTimer += dt
    if espTimer >= 0.15 then
        espTimer = 0
        if state.esp or state.espGun then updateESP() end
    end
end)
conns.charAdded = lp.CharacterAdded:Connect(function()
    task.wait(1)
    if state.fly then setFly(true) end
end)
local Lighting = game:GetService("Lighting")
local blur = Instance.new("BlurEffect")
blur.Name = "MM2HubBlur"
blur.Size = cfg.blur
blur.Parent = Lighting
local menuScale = Instance.new("UIScale")
menuScale.Parent = win
local function baseScale()
    local vp = workspace.CurrentCamera.ViewportSize
    return math.clamp(math.min(vp.X / 600, vp.Y / 420), 0.5, 1)
end
menuScale.Scale = baseScale()
local hidden = false
local function toggleMenu()
    if hubClosed then return end
    hidden = not hidden
    if hidden then
        tween(menuScale, 0.18, {Scale = baseScale() * 0.92})
        tween(blur, 0.18, {Size = 0})
        task.delay(0.18, function()
            if hidden then win.Visible = false end
        end)
    else
        menuScale.Scale = baseScale() * 0.92
        win.Visible = true
        tween(menuScale, 0.2, {Scale = baseScale()})
        tween(blur, 0.2, {Size = cfg.blur})
    end
end
hideBtn.MouseButton1Click:Connect(toggleMenu)
closeBtn.MouseButton1Click:Connect(function() if shutdownHub then shutdownHub() end end)
conns.key = UserInputService.InputBegan:Connect(function(i, gp)
    if not hubClosed and not gp and i.KeyCode == Enum.KeyCode.RightShift then toggleMenu() end
end)
local toast = Instance.new("TextLabel")
toast.AnchorPoint = Vector2.new(0.5, 1)
toast.Position = UDim2.new(0.5, 0, 1, -24)
toast.Size = UDim2.new(0, 340, 0, 28)
toast.BackgroundColor3 = PANEL
toast.BackgroundTransparency = 0.15
toast.Font = Enum.Font.GothamMedium
toast.TextSize = 13
toast.TextColor3 = TEXT
toast.Visible = false
toast.Parent = gui
corner(toast, 10)
stroke(toast, ACCENT, 1)
local baseSetStatus, toastMark = setStatus, 0
function setStatus(t, c)
    if hubClosed or not toast or not toast.Parent then return end
    baseSetStatus(t, c)
    toast.Text = tr(t)
    toast.TextColor3 = c or TEXT
    toast.Visible = true
    toastMark += 1
    local mark = toastMark
    task.delay(2.5, function()
        if toastMark == mark then toast.Visible = false end
    end)
end
local dock = Instance.new("Frame")
dock.Name = "MobileDock"
dock.AnchorPoint = Vector2.new(1, 0.5)
dock.Position = UDim2.new(1, -10, 0.5, 0)
dock.Size = UDim2.new(0, 190, 0, 0)
dock.AutomaticSize = Enum.AutomaticSize.Y
dock.BackgroundTransparency = 1
dock.Parent = gui
local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0, 58, 0, 58)
grid.CellPadding = UDim2.new(0, 8, 0, 8)
grid.FillDirection = Enum.FillDirection.Horizontal
grid.HorizontalAlignment = Enum.HorizontalAlignment.Right
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = dock
local pulseList, extraButtons, order = {}, {}, 0
local COLOR_IDLE_BG = Color3.fromRGB(26, 22, 44)
local COLOR_ON_BG   = Color3.fromRGB(28, 70, 58)
local COLOR_ON      = Color3.fromRGB(80, 230, 150)
local function mobileButton(icon, label, onClick, getOn, isExtra)
    order += 1
    local b = Instance.new("TextButton")
    b.LayoutOrder = order
    b.BackgroundColor3 = COLOR_IDLE_BG
    b.BackgroundTransparency = 0.3
    b.AutoButtonColor = false
    b.Text = ""
    b.Parent = dock
    corner(b, 16)
    local s = Instance.new("UIStroke")
    s.Color = ACCENT
    s.Thickness = 2
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = b
    local ic = Instance.new("TextLabel")
    ic.Size = UDim2.new(1, 0, 0.6, 0)
    ic.BackgroundTransparency = 1
    ic.Font = Enum.Font.GothamBold
    ic.TextSize = 22
    ic.TextColor3 = TEXT
    ic.Text = icon
    ic.Parent = b
    local lb = Instance.new("TextLabel")
    lb.Position = UDim2.new(0, 0, 0.6, 0)
    lb.Size = UDim2.new(1, 0, 0.35, 0)
    lb.BackgroundTransparency = 1
    lb.Font = Enum.Font.GothamSemibold
    lb.TextSize = 10
    lb.TextColor3 = DIM
    lb.Text = tr(label)
    lb.Parent = b
    b.MouseButton1Click:Connect(onClick)
    table.insert(pulseList, {stroke = s, btn = b, getOn = getOn})
    if isExtra then table.insert(extraButtons, b) end
    return b
end
local function holdButton(icon, label, key)
    local b = mobileButton(icon, label, function() end, function() return state[key] end, true)
    local function isPress(i)
        return i.UserInputType == Enum.UserInputType.Touch
            or i.UserInputType == Enum.UserInputType.MouseButton1
    end
    b.InputBegan:Connect(function(i) if isPress(i) then state[key] = true end end)
    b.InputEnded:Connect(function(i) if isPress(i) then state[key] = false end end)
end
mobileButton("☰", "Меню", toggleMenu)
local collapsed = false
local collapseBtn = mobileButton("👁", "Скрыть", function()
    collapsed = not collapsed
    for _, eb in ipairs(extraButtons) do eb.Visible = not collapsed end
end)
mobileButton("🔫", "Пистолет", function() task.spawn(grabGunOnce) end, nil, true)
mobileButton("🎯", "В убийцу", function() task.spawn(shootMurderer) end, nil, true)
mobileButton("💰", "Фарм", function() setFarmUI(not state.farm) end,
    function() return state.farm end, true)
mobileButton("🌀", "Флинг уб.", function()
    safeFling(function() return findByRole("Murderer") end, "Убийца", setStatus)
end, nil, true)
mobileButton("🌀", "Флинг шер.", function()
    safeFling(function() return findByRole("Sheriff") end, "Шериф", setStatus)
end, nil, true)
mobileButton("⚡", "Спид", function() setSGUI(not state.speedGlitch) end,
    function() return state.speedGlitch end, true)
mobileButton("🕊", "Флай", function() setFlyUI(not state.fly) end,
    function() return state.fly end, true)
mobileButton("👻", "Ноклип", function() setNoclipUI(not state.noclip) end,
    function() return state.noclip end, true)
mobileButton("🐌", "Тролль", function() setTrollUI(not state.troll) end,
    function() return state.troll end, true)
mobileButton("🛡", "Анти-флинг", function() setAFUI(not state.antiFling) end,
    function() return state.antiFling end, true)
holdButton("▲", "Вверх", "flyUp")
holdButton("▼", "Вниз", "flyDown")
mobileButton("⏹", "Анимка", function() stopAnim() end, nil, true)
shutdownHub = function()
    if hubClosed then return end
    hubClosed = true
    local wasTroll = state.troll
    spyOn = false -- оставшийся remote-spy hook перестаёт что-либо логировать
    state.farm = false
    farmRunId += 1
    for key in pairs(state) do state[key] = false end
    flinging = false
    if activeFlingStop then
        pcall(activeFlingStop)
        activeFlingStop = nil
    end
    if wasTroll then pcall(resetTroll) end
    local currentHum = getHum()
    if currentHum then
        currentHum.PlatformStand = false
        currentHum.WalkSpeed = 16
        currentHum.UseJumpPower = true
        currentHum.JumpPower = 50
    end
    pcall(setNoclip, false)
    pcall(cleanFly)
    pcall(clearAllESP)
    pcall(restoreWalls, true)
    pcall(stopAnim)
    pcall(function() RunService:UnbindFromRenderStep("MM2Aim") end)
    for _, connection in pairs(conns) do
        if typeof(connection) == "RBXScriptConnection" then
            pcall(function() connection:Disconnect() end)
        end
    end
    for _, connection in ipairs(externalConnections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(externalConnections)
    local lightingBlur = game:GetService("Lighting"):FindFirstChild("MM2HubBlur")
    if lightingBlur then lightingBlur:Destroy() end
    if blur and blur.Parent then blur:Destroy() end
    if gui and gui.Parent then gui:Destroy() end
end
local dockOn = true
local function applyDock()
    for _, eb in ipairs(extraButtons) do eb.Visible = dockOn and not collapsed end
    collapseBtn.Visible = dockOn
end
addToggle(pMisc, "Экранные кнопки (☰ остаётся)", true, function(v)
    dockOn = v
    applyDock()
end)
conns.pulse = RunService.RenderStepped:Connect(function()
    local k = (math.sin(os.clock() * 3) + 1) / 2
    for _, e in ipairs(pulseList) do
        local on = e.getOn and e.getOn() or false
        e.stroke.Thickness = 1.5 + k * (on and 3 or 1.5)
        e.stroke.Transparency = 0.45 - k * 0.4
        e.stroke.Color = on and COLOR_ON or ACCENT
        e.btn.BackgroundColor3 = on and COLOR_ON_BG or COLOR_IDLE_BG
    end
end)
win.BackgroundColor3 = Color3.new(1, 1, 1)
win.BackgroundTransparency = 0.22
local winGrad = Instance.new("UIGradient")
winGrad.Rotation = 90
winGrad.Color = ColorSequence.new(Color3.fromRGB(78, 72, 124), Color3.fromRGB(16, 16, 28))
winGrad.Parent = win
local winStroke = win:FindFirstChildOfClass("UIStroke")
if winStroke then
    winStroke.Color = Color3.new(1, 1, 1)
    winStroke.Thickness = 1.2
    winStroke.Transparency = 0
    local sg = Instance.new("UIGradient")
    sg.Rotation = 45
    sg.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.35),
        NumberSequenceKeypoint.new(0.5, 0.88),
        NumberSequenceKeypoint.new(1, 0.4),
    })
    sg.Parent = winStroke
end
local shine = Instance.new("Frame")
shine.Name = "Shine"
shine.Size = UDim2.new(1, 0, 0, 70)
shine.BackgroundColor3 = Color3.new(1, 1, 1)
shine.BorderSizePixel = 0
shine.ZIndex = 0
shine.Parent = win
corner(shine, 12)
local shineGrad = Instance.new("UIGradient")
shineGrad.Rotation = 90
shineGrad.Transparency = NumberSequence.new(0.86, 1)
shineGrad.Parent = shine
topFix.Visible = false
local function glassify(o)
    if not o:IsA("GuiObject") or o == win or o == shine then return end
    if o.BackgroundTransparency > 0.01 then return end
    local c = o.BackgroundColor3
    if c ~= ITEM and c ~= PANEL then return end
    local isItem = (c == ITEM)
    local base = isItem and 0.5 or 0.4
    o.BackgroundTransparency = base
    if not o:FindFirstChildOfClass("UIStroke") then
        local s = Instance.new("UIStroke")
        s.Color = Color3.new(1, 1, 1)
        s.Transparency = 0.88
        s.Thickness = 1
        s.Parent = o
    end
    if isItem and (o:IsA("TextButton") or o:IsA("TextBox")) and not o:GetAttribute("glassHover") then
        o:SetAttribute("glassHover", true)
        o.MouseEnter:Connect(function() tween(o, 0.12, {BackgroundTransparency = base - 0.15}) end)
        o.MouseLeave:Connect(function() tween(o, 0.12, {BackgroundTransparency = base}) end)
    end
end
for _, d in ipairs(win:GetDescendants()) do glassify(d) end
win.DescendantAdded:Connect(function(d) task.defer(glassify, d) end)
local info = Instance.new("TextLabel")
info.Size = UDim2.new(0, 110, 1, 0)
info.Position = UDim2.new(1, -212, 0, 0)
info.BackgroundTransparency = 1
info.Font = Enum.Font.Gotham
info.TextSize = 11
info.TextColor3 = DIM
info.TextXAlignment = Enum.TextXAlignment.Right
info.Text = ""
info.Parent = top
local frames, fpsT = 0, os.clock()
conns.info = RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()
    if now - fpsT >= 1 then
        local ping = 0
        pcall(function()
            ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        info.Text = string.format("%d FPS · %d ms", frames, ping)
        frames, fpsT = 0, now
    end
end)
addSlider(pMisc, "Размытие фона (стекло)", 0, 40, cfg.blur, function(v)
    cfg.blur = v
    if not hidden then blur.Size = v end
end)
local GALLERY_URL = "https://kpdkdpeekpep-sketch.github.io/-/"
local GRADIENTS = {
    {"Сумрак", Color3.fromRGB(78, 72, 124),  Color3.fromRGB(16, 16, 28)},
    {"Закат",  Color3.fromRGB(190, 90, 120), Color3.fromRGB(30, 20, 50)},
    {"Океан",  Color3.fromRGB(40, 120, 160), Color3.fromRGB(10, 20, 40)},
    {"Лес",    Color3.fromRGB(50, 130, 90),  Color3.fromRGB(12, 28, 24)},
    {"Космос", Color3.fromRGB(70, 40, 130),  Color3.fromRGB(4, 4, 14)},
    {"Графит", Color3.fromRGB(70, 70, 80),   Color3.fromRGB(14, 14, 18)},
}
local function applyGradient(i)
    local g = GRADIENTS[i]
    if not g then return end
    cfg.bgGradient = i
    winGrad.Color = ColorSequence.new(g[2], g[3])
end
applyGradient(cfg.bgGradient)
local bgImg = Instance.new("ImageLabel")
bgImg.Name = "Bg"
bgImg.Size = UDim2.new(1, 0, 1, 0)
bgImg.BackgroundTransparency = 1
bgImg.ScaleType = Enum.ScaleType.Crop
bgImg.ImageTransparency = cfg.bgAlpha / 100
bgImg.ZIndex = 0
bgImg.Visible = false
bgImg.Parent = win
corner(bgImg, 12)
local function setBgImage(asset)
    bgImg.Image = asset or ""
    bgImg.Visible = asset ~= nil
    if not asset then cfg.bgUrl = "" end
end
local bgCounter = 0
local function downloadAsset(url)
    if not (writefile and getcustomasset) then
        return nil, "executor без writefile/getcustomasset"
    end
    local ok, data = fetchWithTimeout(url, 20)
    if not ok then return nil, tostring(data) end
    local ext
    if data:sub(1, 4) == "\137PNG" then
        ext = "png"
    elseif data:sub(1, 2) == "\255\216" then
        ext = "jpg"
    else
        return nil, "формат не поддерживается (нужен PNG или JPG, не WebP)"
    end
    bgCounter += 1
    local name = "MM2Hub_bg_" .. bgCounter .. "." .. ext
    local wok = pcall(writefile, name, data)
    if not wok then return nil, "не удалось записать файл" end
    local aok, asset = pcall(getcustomasset, name)
    if not aok or not asset then return nil, "getcustomasset не сработал" end
    return asset
end
local function applyUrl(url)
    setStatus("Скачиваю фон...", Color3.fromRGB(232, 176, 78))
    local asset, err = downloadAsset(url)
    if asset then
        setBgImage(asset)
        cfg.bgUrl = url
        setStatus("✔ Фон установлен", Color3.fromRGB(74, 200, 140))
    else
        setStatus("✖ Фон: " .. tostring(err), Color3.fromRGB(228, 96, 106))
    end
end
local function resolveUrl(u)
    if u:find("^https?://") then return u end
    if u:find("^//") then return "https:" .. u end
    local origin = GALLERY_URL:match("^(https?://[^/]+)")
    if u:sub(1, 1) == "/" then return origin .. u end
    local dir = (GALLERY_URL:gsub("[^/]*$", ""))
    return dir .. (u:gsub("^%./", ""))
end
local pBg = createTab("Фоны", "🖼")
local galleryFrame = Instance.new("Frame")
galleryFrame.Size = UDim2.new(1, 0, 0, 0)
galleryFrame.AutomaticSize = Enum.AutomaticSize.Y
galleryFrame.BackgroundTransparency = 1
local gLayout = Instance.new("UIListLayout", galleryFrame)
gLayout.Padding = UDim.new(0, 4)
local function scanGallery()
    setStatus("Ищу фоны на сайте...", Color3.fromRGB(232, 176, 78))
    local ok, html = fetchWithTimeout(GALLERY_URL, 15)
    if not ok then
        setStatus("✖ Сайт: " .. tostring(html), Color3.fromRGB(228, 96, 106))
        return
    end
    local corpus, n = {html}, 0
    for src in html:gmatch('<script[^>]-src=["\']([^"\']+)["\']') do
        n += 1
        if n > 3 then break end
        local ok2, js = fetchWithTimeout(resolveUrl(src), 15)
        if ok2 then table.insert(corpus, js) end
    end
    local seen, urls = {}, {}
    for _, text in ipairs(corpus) do
        for tok in text:gmatch('["\'(]([^"\'()%s]+)["\')]') do
            local clean = tok:gsub("[?#].*$", "")
            local ext = clean:lower():match("%.(%w+)$")
            if (ext == "png" or ext == "jpg" or ext == "jpeg") and not seen[tok] then
                seen[tok] = true
                table.insert(urls, resolveUrl(tok))
                if #urls >= 12 then break end
            end
        end
    end
    for _, c in ipairs(galleryFrame:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    if #urls == 0 then
        setStatus("✖ На сайте нет ссылок на PNG/JPG — вставь ссылку вручную", Color3.fromRGB(232, 176, 78))
        return
    end
    for i, u in ipairs(urls) do
        addButton(galleryFrame, tr("🖼  Фон ") .. i, function() task.spawn(applyUrl, u) end)
    end
    setStatus("✔ Найдено фонов: " .. #urls, Color3.fromRGB(74, 200, 140))
end
addSection(pBg, "Градиенты")
for i, g in ipairs(GRADIENTS) do
    addButton(pBg, "🎨  " .. tr(g[1]), function() applyGradient(i) end)
end
addSection(pBg, "Картинка")
addSlider(pBg, "Прозрачность картинки (%)", 5, 95, cfg.bgAlpha, function(v)
    cfg.bgAlpha = v
    bgImg.ImageTransparency = v / 100
end)
addButton(pBg, "✖  Убрать картинку", function() setBgImage(nil) end, Color3.fromRGB(150, 60, 80))
addSection(pBg, "Галерея с сайта")
addButton(pBg, "🔄  Найти фоны на сайте", function() task.spawn(scanGallery) end, ACCENT)
galleryFrame.Parent = pBg
addSection(pBg, "Своя ссылка")
local bgBox = Instance.new("TextBox")
bgBox.Size = UDim2.new(1, 0, 0, 34)
bgBox.BackgroundColor3 = ITEM
bgBox.TextColor3 = TEXT
bgBox.PlaceholderColor3 = DIM
bgBox.PlaceholderText = tr("Ссылка на PNG или JPG")
bgBox.Text = ""
bgBox.ClearTextOnFocus = false
bgBox.TextTruncate = Enum.TextTruncate.AtEnd
bgBox.Font = Enum.Font.Gotham
bgBox.TextSize = 13
bgBox.Parent = pBg
corner(bgBox, 8)
addButton(pBg, "▶  Поставить фон", function()
    if bgBox.Text:find("^https?://") then
        task.spawn(applyUrl, bgBox.Text)
    else
        setStatus("✖ Вставь ссылку, начинающуюся с http", Color3.fromRGB(232, 176, 78))
    end
end, ACCENT)
addSection(pMisc, "Настройки")
addButton(pMisc, "💾  Сохранить настройки", function()
    if saveSettings() then
        setStatus("✔ Настройки сохранены", Color3.fromRGB(74, 200, 140))
    else
        setStatus("✖ Executor не поддерживает writefile", Color3.fromRGB(228, 96, 106))
    end
end)
if cfg.bgUrl ~= "" then task.spawn(applyUrl, cfg.bgUrl) end

-- ═══════════════════════════════════════════════════════════════════════════
--  MM2 HUB v4 — EXTENDED TOOLKIT
--  Дополнительные рабочие инструменты: HUD, обзор игроков, сканер карты,
--  статистика сессии, заметки, точки интереса, профили, хоткеи и диагностика.
--  Все панели создаются локально и удаляются вместе с главным ScreenGui.
-- ═══════════════════════════════════════════════════════════════════════════

TRANSLATIONS.EN["Инструменты"] = "Tools"

local pTools = createTab("Инструменты", "🧰")

local function toolText(ru, en)
    if LANGUAGE == "EN" then
        return en
    end
    return ru
end

local function toolClamp(value, minimum, maximum)
    return math.max(minimum, math.min(maximum, value))
end

local function toolRound(value, places)
    local multiplier = 10 ^ (places or 0)
    return math.floor(value * multiplier + 0.5) / multiplier
end

local function toolTrim(value)
    return tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function toolLower(value)
    return toolTrim(value):lower()
end

local function toolContains(source, search)
    if search == "" then
        return true
    end
    return toolLower(source):find(toolLower(search), 1, true) ~= nil
end

local function toolFormatNumber(value)
    value = tonumber(value) or 0
    local absolute = math.abs(value)
    if absolute >= 1000000 then
        return string.format("%.2fM", value / 1000000)
    end
    if absolute >= 10000 then
        return string.format("%.1fK", value / 1000)
    end
    return tostring(math.floor(value + 0.5))
end

local function toolFormatTime(seconds)
    seconds = math.max(0, math.floor(tonumber(seconds) or 0))
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local remainder = seconds % 60
    if hours > 0 then
        return string.format("%02d:%02d:%02d", hours, minutes, remainder)
    end
    return string.format("%02d:%02d", minutes, remainder)
end

local function toolFormatDistance(distance)
    if type(distance) ~= "number" then
        return "—"
    end
    if distance >= 1000 then
        return string.format("%.2f km", distance / 1000)
    end
    return string.format("%.0f studs", distance)
end

local function toolSafeName(object)
    if not object then
        return "Unknown"
    end
    local ok, result = pcall(function()
        return object.Name
    end)
    return ok and tostring(result) or "Unknown"
end

local function toolSafeFullName(object)
    if not object then
        return "Unknown"
    end
    local ok, result = pcall(function()
        return object:GetFullName()
    end)
    return ok and tostring(result) or toolSafeName(object)
end

local function toolIsAlive(player)
    local humanoid = getHum(player)
    return humanoid ~= nil and humanoid.Health > 0
end

local function toolGetDistance(firstPlayer, secondPlayer)
    local firstRoot = getHRP(firstPlayer)
    local secondRoot = getHRP(secondPlayer)
    if not firstRoot or not secondRoot then
        return math.huge
    end
    return (firstRoot.Position - secondRoot.Position).Magnitude
end

local function toolGetMapName()
    local containers = findCoinContainers()
    for _, container in ipairs(containers) do
        local parent = container.Parent
        if parent and parent ~= workspace then
            return parent.Name
        end
    end
    local map = workspace:FindFirstChild("Map")
    if map then
        local children = map:GetChildren()
        if #children > 0 then
            return children[1].Name
        end
        return map.Name
    end
    return toolText("Ожидание карты", "Waiting for map")
end

local function toolCountAlivePlayers()
    local count = 0
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= lp and toolIsAlive(player) then
            count += 1
        end
    end
    return count
end

local function toolCountCoins()
    local total = 0
    local containers = findCoinContainers()
    for _, container in ipairs(containers) do
        for _, object in ipairs(container:GetDescendants()) do
            if object:IsA("BasePart") and object.Name == "Coin_Server" then
                total += 1
            end
        end
    end
    return total, #containers
end

local function toolGetGunDrop()
    local object = workspace:FindFirstChild("GunDrop", true)
    if object and object:IsA("BasePart") then
        return object
    end
    return nil
end

local function toolReadBag()
    local playerGui = lp:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return nil, nil
    end
    for _, object in ipairs(playerGui:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            local current, maximum = tostring(object.Text):match("(%d+)%s*/%s*(%d+)")
            current = tonumber(current)
            maximum = tonumber(maximum)
            if current and maximum and maximum > 0 then
                local name = object.Name:lower()
                local parent = object.Parent
                for _ = 1, 3 do
                    if parent then
                        name ..= " " .. parent.Name:lower()
                        parent = parent.Parent
                    end
                end
                if name:find("coin", 1, true) or name:find("bag", 1, true) or maximum == 40 then
                    return current, maximum
                end
            end
        end
    end
    return nil, nil
end

local function toolMakeLabel(parent, text, height, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height or 22)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextColor3 = color or TEXT
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Center
    label.TextWrapped = true
    label.Text = text or ""
    label.Parent = parent
    return label
end

local function toolMakeInput(parent, placeholder, defaultText)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, 0, 0, 32)
    box.BackgroundColor3 = ITEM
    box.TextColor3 = TEXT
    box.PlaceholderColor3 = DIM
    box.PlaceholderText = placeholder
    box.Text = defaultText or ""
    box.ClearTextOnFocus = false
    box.Font = Enum.Font.Gotham
    box.TextSize = 12
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.Parent = parent
    corner(box, 7)
    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 9)
    padding.PaddingRight = UDim.new(0, 9)
    padding.Parent = box
    return box
end

local function toolMakeScroll(parent, height)
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 0, height)
    scroll.BackgroundColor3 = ITEM
    scroll.BackgroundTransparency = 0.45
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = ACCENT
    scroll.CanvasSize = UDim2.new()
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Parent = parent
    corner(scroll, 8)
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 3)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 4)
    padding.PaddingBottom = UDim.new(0, 4)
    padding.PaddingLeft = UDim.new(0, 4)
    padding.PaddingRight = UDim.new(0, 4)
    padding.Parent = scroll
    return scroll, layout
end

local function toolClearRows(parent)
    for _, child in ipairs(parent:GetChildren()) do
        if child:IsA("GuiObject") and not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

local function toolCopy(text)
    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, tostring(text or ""))
        return ok
    end
    return false
end

local function toolWriteFile(path, contents)
    if type(writefile) ~= "function" then
        return false, "writefile unavailable"
    end
    local ok, err = pcall(writefile, path, contents)
    if not ok then
        return false, tostring(err)
    end
    return true
end

local function toolReadFile(path)
    if type(readfile) ~= "function" or type(isfile) ~= "function" then
        return nil, "file API unavailable"
    end
    local existsOk, exists = pcall(isfile, path)
    if not existsOk or not exists then
        return nil, "file not found"
    end
    local readOk, contents = pcall(readfile, path)
    if not readOk then
        return nil, tostring(contents)
    end
    return contents
end

local function toolSafeJsonEncode(value)
    local ok, result = pcall(function()
        return HttpService:JSONEncode(value)
    end)
    if ok then
        return result
    end
    return nil, tostring(result)
end

local function toolSafeJsonDecode(value)
    local ok, result = pcall(function()
        return HttpService:JSONDecode(value)
    end)
    if ok then
        return result
    end
    return nil, tostring(result)
end

local function toolTry(callback, ...)
    if type(callback) ~= "function" then
        return false, "not a function"
    end
    local arguments = table.pack(...)
    local ok, result = pcall(function()
        return callback(table.unpack(arguments, 1, arguments.n))
    end)
    return ok, result
end

local function toolGetRoleText(player)
    local role = roleOf(player)
    if LANGUAGE == "EN" then
        return role
    end
    if role == "Murderer" then
        return "Убийца"
    end
    if role == "Sheriff" then
        return "Шериф"
    end
    return "Невиновный"
end

local function toolGetHealthText(player)
    local humanoid = getHum(player)
    if not humanoid then
        return "HP —"
    end
    return string.format("HP %.0f/%.0f", humanoid.Health, humanoid.MaxHealth)
end

local function toolGetRootPosition(player)
    local root = getHRP(player)
    return root and root.Position or nil
end

local function toolGetCurrentRole()
    return roleOf(lp)
end

local function toolIsTextInputFocused()
    local focused = UserInputService:GetFocusedTextBox()
    return focused ~= nil
end

local function toolSafeDestroy(object)
    if object and object.Parent then
        pcall(function()
            object:Destroy()
        end)
    end
end

local function toolCreateCard(parent, height)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, height or 44)
    card.BackgroundColor3 = ITEM
    card.BorderSizePixel = 0
    card.Parent = parent
    corner(card, 8)
    return card
end

local function toolAddThinDivider(parent)
    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 1)
    line.BackgroundColor3 = Color3.fromRGB(75, 75, 95)
    line.BorderSizePixel = 0
    line.Parent = parent
    return line
end

local function toolSetLabel(label, value, color)
    if not label or not label.Parent then
        return
    end
    label.Text = tostring(value or "")
    if color then
        label.TextColor3 = color
    end
end

local function toolGetCurrentPing()
    local ping = 0
    local ok = pcall(function()
        ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if not ok then
        return nil
    end
    return tonumber(ping)
end

local function toolGetMemoryUsage()
    local memory = nil
    local ok = pcall(function()
        memory = game:GetService("Stats"):GetTotalMemoryUsageMb()
    end)
    if not ok then
        return nil
    end
    return tonumber(memory)
end

local function toolGetPlaceInfo()
    return {
        placeId = game.PlaceId,
        jobId = game.JobId,
        gameId = game.GameId,
        creatorId = game.CreatorId,
        name = game.Name,
    }
end

local function toolSortByDistance(players, origin)
    table.sort(players, function(first, second)
        local firstRoot = getHRP(first)
        local secondRoot = getHRP(second)
        local firstDistance = firstRoot and (firstRoot.Position - origin).Magnitude or math.huge
        local secondDistance = secondRoot and (secondRoot.Position - origin).Magnitude or math.huge
        return firstDistance < secondDistance
    end)
    return players
end

local function toolSortByName(players)
    table.sort(players, function(first, second)
        return first.Name:lower() < second.Name:lower()
    end)
    return players
end

local function toolSortByHealth(players)
    table.sort(players, function(first, second)
        local firstHumanoid = getHum(first)
        local secondHumanoid = getHum(second)
        local firstHealth = firstHumanoid and firstHumanoid.Health or -1
        local secondHealth = secondHumanoid and secondHumanoid.Health or -1
        return firstHealth > secondHealth
    end)
    return players
end

local function toolGetPlayersSnapshot()
    local snapshot = {}
    for _, player in ipairs(Players:GetPlayers()) do
        local humanoid = getHum(player)
        local root = getHRP(player)
        table.insert(snapshot, {
            name = player.Name,
            displayName = player.DisplayName,
            userId = player.UserId,
            role = roleOf(player),
            health = humanoid and humanoid.Health or 0,
            maxHealth = humanoid and humanoid.MaxHealth or 0,
            alive = humanoid ~= nil and humanoid.Health > 0,
            position = root and {root.Position.X, root.Position.Y, root.Position.Z} or nil,
            distance = toolGetDistance(lp, player),
        })
    end
    return snapshot
end

local function toolGetServerTimeText()
    local ok, result = pcall(function()
        return DateTime.now():FormatLocalTime("HH:mm:ss", "en-us")
    end)
    return ok and result or os.date("%H:%M:%S")
end

local function toolMakeSafeFileName(value)
    local cleaned = tostring(value or "profile")
    cleaned = cleaned:gsub("[^%w%-%_]+", "_")
    cleaned = cleaned:gsub("_+", "_")
    cleaned = cleaned:gsub("^_", "")
    cleaned = cleaned:gsub("_$", "")
    if cleaned == "" then
        cleaned = "profile"
    end
    return cleaned:sub(1, 40)
end

local function toolBuildReportLine(label, value)
    return tostring(label) .. ": " .. tostring(value)
end

-- ───────────────────────────────────────────────────────────────────────────
-- 1. СЕССИОННАЯ СТАТИСТИКА И СОБЫТИЯ
-- ───────────────────────────────────────────────────────────────────────────

sessionStats.startedAt = sessionStats.startedAt or os.time()
sessionStats.coinsCollected = sessionStats.coinsCollected or 0
sessionStats.roundsSeen = sessionStats.roundsSeen or 0
sessionStats.deathsSeen = sessionStats.deathsSeen or 0
sessionStats.roleSeconds = sessionStats.roleSeconds or {
    Murderer = 0,
    Sheriff = 0,
    Innocent = 0,
}
sessionStats.events = sessionStats.events or {}
sessionStats.lastMap = sessionStats.lastMap or nil
sessionStats.lastRole = sessionStats.lastRole or nil
sessionStats.lastAliveCount = sessionStats.lastAliveCount or 0

local function recordSessionEvent(kind, message, details)
    local event = {
        time = os.time(),
        clock = toolGetServerTimeText(),
        kind = tostring(kind or "Info"),
        message = tostring(message or ""),
        details = details or {},
    }
    table.insert(sessionStats.events, event)
    while #sessionStats.events > 250 do
        table.remove(sessionStats.events, 1)
    end
    return event
end

local function resetSessionStats()
    sessionStats.startedAt = os.time()
    sessionStats.coinsCollected = 0
    sessionStats.roundsSeen = 0
    sessionStats.deathsSeen = 0
    sessionStats.roleSeconds = {
        Murderer = 0,
        Sheriff = 0,
        Innocent = 0,
    }
    sessionStats.events = {}
    sessionStats.lastMap = toolGetMapName()
    sessionStats.lastRole = toolGetCurrentRole()
    sessionStats.lastAliveCount = toolCountAlivePlayers()
    recordSessionEvent("Session", toolText("Статистика сброшена", "Session statistics reset"))
end

local function buildSessionReport()
    local elapsed = os.time() - (sessionStats.startedAt or os.time())
    local placeInfo = toolGetPlaceInfo()
    local lines = {}
    table.insert(lines, "MM2 HUB — SESSION REPORT")
    table.insert(lines, string.rep("=", 42))
    table.insert(lines, toolBuildReportLine("Player", lp.Name))
    table.insert(lines, toolBuildReportLine("PlaceId", placeInfo.placeId))
    table.insert(lines, toolBuildReportLine("Session", toolFormatTime(elapsed)))
    table.insert(lines, toolBuildReportLine("Map", toolGetMapName()))
    table.insert(lines, toolBuildReportLine("Role", toolGetCurrentRole()))
    table.insert(lines, toolBuildReportLine("Rounds", sessionStats.roundsSeen))
    table.insert(lines, toolBuildReportLine("Coins collected", sessionStats.coinsCollected))
    table.insert(lines, toolBuildReportLine("Observed deaths", sessionStats.deathsSeen))
    table.insert(lines, "")
    table.insert(lines, "ROLE TIME")
    table.insert(lines, toolBuildReportLine("Murderer", toolFormatTime(sessionStats.roleSeconds.Murderer or 0)))
    table.insert(lines, toolBuildReportLine("Sheriff", toolFormatTime(sessionStats.roleSeconds.Sheriff or 0)))
    table.insert(lines, toolBuildReportLine("Innocent", toolFormatTime(sessionStats.roleSeconds.Innocent or 0)))
    table.insert(lines, "")
    table.insert(lines, "RECENT EVENTS")
    for index = math.max(1, #sessionStats.events - 39), #sessionStats.events do
        local event = sessionStats.events[index]
        table.insert(lines, string.format("[%s] [%s] %s", event.clock, event.kind, event.message))
    end
    return table.concat(lines, "\n")
end

local function exportSessionReport()
    local report = buildSessionReport()
    local fileName = "MM2Hub_session_" .. os.date("%Y%m%d_%H%M%S") .. ".txt"
    local ok, err = toolWriteFile(fileName, report)
    if ok then
        setStatus(toolText("Отчёт сохранён: ", "Report saved: ") .. fileName, Color3.fromRGB(74, 200, 140))
    else
        local copied = toolCopy(report)
        if copied then
            setStatus(toolText("Файл недоступен — отчёт скопирован", "File unavailable — report copied"), Color3.fromRGB(232, 176, 78))
        else
            setStatus(toolText("Не удалось сохранить или скопировать отчёт", "Could not save or copy report"), Color3.fromRGB(228, 96, 106))
        end
    end
    return ok, err
end

local function getSessionDuration()
    return math.max(0, os.time() - (sessionStats.startedAt or os.time()))
end

local function getRoleDuration(role)
    return tonumber(sessionStats.roleSeconds[role]) or 0
end

local function getRecentSessionEvents(limit)
    local result = {}
    local count = #sessionStats.events
    local first = math.max(1, count - (limit or 20) + 1)
    for index = first, count do
        table.insert(result, sessionStats.events[index])
    end
    return result
end

local function countSessionEvents(kind)
    local count = 0
    for _, event in ipairs(sessionStats.events) do
        if event.kind == kind then
            count += 1
        end
    end
    return count
end

local function getSessionEventKinds()
    local kinds = {}
    for _, event in ipairs(sessionStats.events) do
        kinds[event.kind] = true
    end
    local result = {}
    for kind in pairs(kinds) do
        table.insert(result, kind)
    end
    table.sort(result)
    return result
end

local function getSessionRoleSummary()
    local result = {}
    for role, seconds in pairs(sessionStats.roleSeconds) do
        table.insert(result, {
            role = role,
            seconds = seconds,
            formatted = toolFormatTime(seconds),
        })
    end
    table.sort(result, function(first, second)
        return first.seconds > second.seconds
    end)
    return result
end

local function getSessionCoinRate()
    local elapsedMinutes = math.max(getSessionDuration() / 60, 1 / 60)
    return sessionStats.coinsCollected / elapsedMinutes
end

local function getSessionDeathRate()
    local elapsedMinutes = math.max(getSessionDuration() / 60, 1 / 60)
    return sessionStats.deathsSeen / elapsedMinutes
end

local function getSessionAverageRoundTime()
    if sessionStats.roundsSeen <= 0 then
        return 0
    end
    return getSessionDuration() / sessionStats.roundsSeen
end

local function getSessionSnapshot()
    return {
        startedAt = sessionStats.startedAt,
        duration = getSessionDuration(),
        rounds = sessionStats.roundsSeen,
        coins = sessionStats.coinsCollected,
        deaths = sessionStats.deathsSeen,
        roleSeconds = table.clone(sessionStats.roleSeconds),
        events = table.clone(sessionStats.events),
        currentMap = toolGetMapName(),
        currentRole = toolGetCurrentRole(),
    }
end

-- ───────────────────────────────────────────────────────────────────────────
-- 2. УВЕДОМЛЕНИЯ И ЛОКАЛЬНЫЙ ЖУРНАЛ
-- ───────────────────────────────────────────────────────────────────────────

local toolNotifications = {}
local notificationCounter = 0
local notificationLimit = 120
local notificationFilter = "All"
local notificationFrame
local notificationCountLabel
local notificationRows

local function addToolNotification(category, titleText, bodyText, quiet)
    notificationCounter += 1
    local item = {
        id = notificationCounter,
        time = os.time(),
        clock = toolGetServerTimeText(),
        category = category or "Info",
        title = tostring(titleText or "MM2 Hub"),
        body = tostring(bodyText or ""),
        read = false,
    }
    table.insert(toolNotifications, 1, item)
    while #toolNotifications > notificationLimit do
        table.remove(toolNotifications)
    end
    recordSessionEvent(item.category, item.title .. ": " .. item.body)
    if not quiet then
        setStatus(item.title .. " · " .. item.body, Color3.fromRGB(122, 174, 255))
    end
    return item
end

local function markAllNotificationsRead()
    for _, item in ipairs(toolNotifications) do
        item.read = true
    end
end

local function countUnreadNotifications()
    local count = 0
    for _, item in ipairs(toolNotifications) do
        if not item.read then
            count += 1
        end
    end
    return count
end

local function clearToolNotifications()
    table.clear(toolNotifications)
    if notificationRows then
        toolClearRows(notificationRows)
    end
end

local function filterNotifications(filterName)
    notificationFilter = filterName or "All"
    if not notificationRows then
        return
    end
    toolClearRows(notificationRows)
    local shown = 0
    for _, item in ipairs(toolNotifications) do
        local matches = notificationFilter == "All" or item.category == notificationFilter
        if matches then
            shown += 1
            local row = toolCreateCard(notificationRows, 50)
            local title = toolMakeLabel(row, "[" .. item.clock .. "] " .. item.title, 20, item.read and DIM or TEXT)
            title.Position = UDim2.new(0, 8, 0, 3)
            title.Size = UDim2.new(1, -16, 0, 19)
            local body = toolMakeLabel(row, item.body, 22, DIM)
            body.Position = UDim2.new(0, 8, 0, 23)
            body.Size = UDim2.new(1, -16, 0, 22)
            row.MouseEnter:Connect(function()
                item.read = true
                title.TextColor3 = DIM
            end)
        end
    end
    if shown == 0 then
        toolMakeLabel(notificationRows, toolText("Уведомлений нет", "No notifications"), 24, DIM)
    end
    if notificationCountLabel then
        notificationCountLabel.Text = toolText("Непрочитано: ", "Unread: ") .. countUnreadNotifications()
    end
end

local function exportNotificationLog()
    local lines = {"MM2 HUB NOTIFICATION LOG", string.rep("=", 42)}
    for _, item in ipairs(toolNotifications) do
        table.insert(lines, string.format("[%s] [%s] %s — %s", item.clock, item.category, item.title, item.body))
    end
    local text = table.concat(lines, "\n")
    local fileName = "MM2Hub_notifications_" .. os.date("%Y%m%d_%H%M%S") .. ".txt"
    local ok = toolWriteFile(fileName, text)
    if not ok then
        ok = toolCopy(text)
    end
    setStatus(ok and toolText("Журнал уведомлений экспортирован", "Notification log exported") or toolText("Экспорт недоступен", "Export unavailable"), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function getNotificationSummary()
    local summary = {
        total = #toolNotifications,
        unread = countUnreadNotifications(),
        categories = {},
    }
    for _, item in ipairs(toolNotifications) do
        summary.categories[item.category] = (summary.categories[item.category] or 0) + 1
    end
    return summary
end

local function getNotificationById(identifier)
    for _, item in ipairs(toolNotifications) do
        if item.id == identifier then
            return item
        end
    end
    return nil
end

local function removeNotification(identifier)
    for index, item in ipairs(toolNotifications) do
        if item.id == identifier then
            table.remove(toolNotifications, index)
            return true
        end
    end
    return false
end

local function setNotificationLimit(limit)
    notificationLimit = toolClamp(math.floor(limit), 20, 500)
    while #toolNotifications > notificationLimit do
        table.remove(toolNotifications)
    end
end

-- ───────────────────────────────────────────────────────────────────────────
-- 3. КОМПАКТНЫЙ HUD
-- ───────────────────────────────────────────────────────────────────────────

local hudVisible = false
local hudFrame
local hudLabels = {}
local hudDragging = false
local hudDragStart
local hudStartPosition
local hudLastUpdate = 0
local hudUpdateInterval = 0.35
local hudWorldCache = {
    map = "Loading",
    coins = 0,
    containers = 0,
    refreshedAt = 0,
}

local function createHudLabel(parent, key, positionY)
    local label = Instance.new("TextLabel")
    label.Name = "HUD_" .. key
    label.Size = UDim2.new(1, -16, 0, 19)
    label.Position = UDim2.new(0, 8, 0, positionY)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 11
    label.TextColor3 = TEXT
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = key .. ": —"
    label.Parent = parent
    hudLabels[key] = label
    return label
end

local function updateHud()
    if not hudVisible or not hudFrame or not hudFrame.Parent then
        return
    end
    local root = getHRP()
    local role = toolGetCurrentRole()
    if os.clock() - hudWorldCache.refreshedAt >= 2 then
        hudWorldCache.map = toolGetMapName()
        hudWorldCache.coins, hudWorldCache.containers = toolCountCoins()
        hudWorldCache.refreshedAt = os.clock()
    end
    local mapName = hudWorldCache.map
    local coinCount, containerCount = hudWorldCache.coins, hudWorldCache.containers
    local bagCurrent, bagMaximum = toolReadBag()
    local drop = toolGetGunDrop()
    local dropDistance = drop and root and (drop.Position - root.Position).Magnitude or nil
    local ping = toolGetCurrentPing()
    local aliveCount = toolCountAlivePlayers()
    local health = getHum()
    local healthText = health and string.format("%.0f%%", health.Health / math.max(health.MaxHealth, 1) * 100) or "—"
    local bagText = bagCurrent and (bagCurrent .. "/" .. bagMaximum) or "—"
    local roleText = toolGetRoleText(lp)
    local mapText = mapName
    local coinText = tostring(coinCount) .. " · " .. tostring(containerCount) .. " containers"
    local dropText = dropDistance and toolFormatDistance(dropDistance) or "—"
    local pingText = ping and string.format("%.0f ms", ping) or "—"
    local fpsText = info and info.Text ~= "" and info.Text or "—"
    toolSetLabel(hudLabels.Role, toolText("Роль: ", "Role: ") .. roleText)
    toolSetLabel(hudLabels.Map, toolText("Карта: ", "Map: ") .. mapText)
    toolSetLabel(hudLabels.Coins, toolText("Монеты: ", "Coins: ") .. coinText)
    toolSetLabel(hudLabels.Bag, toolText("Сумка: ", "Bag: ") .. bagText)
    toolSetLabel(hudLabels.Health, toolText("Здоровье: ", "Health: ") .. healthText)
    toolSetLabel(hudLabels.Players, toolText("Живых игроков: ", "Alive players: ") .. aliveCount)
    toolSetLabel(hudLabels.GunDrop, toolText("Пистолет: ", "Gun drop: ") .. dropText)
    toolSetLabel(hudLabels.Ping, "Ping: " .. pingText)
    toolSetLabel(hudLabels.FPS, "FPS: " .. fpsText)
    toolSetLabel(hudLabels.Session, toolText("Сессия: ", "Session: ") .. toolFormatTime(getSessionDuration()))
end

local function setHudVisible(visible)
    hudVisible = visible and true or false
    if hudFrame then
        hudFrame.Visible = hudVisible
    end
    if hudVisible then
        updateHud()
    end
end

local function toggleHud()
    setHudVisible(not hudVisible)
end

local function createHud()
    if hudFrame and hudFrame.Parent then
        return hudFrame
    end
    hudFrame = Instance.new("Frame")
    hudFrame.Name = "MM2HubLiveHUD"
    hudFrame.Size = UDim2.new(0, 230, 0, 232)
    hudFrame.Position = UDim2.new(0, 16, 0, 100)
    hudFrame.BackgroundColor3 = BG
    hudFrame.BackgroundTransparency = 0.12
    hudFrame.BorderSizePixel = 0
    hudFrame.Visible = false
    hudFrame.Parent = gui
    corner(hudFrame, 10)
    stroke(hudFrame, ACCENT, 1)
    local header = Instance.new("TextButton")
    header.Name = "DragHeader"
    header.Size = UDim2.new(1, 0, 0, 28)
    header.BackgroundColor3 = PANEL
    header.Text = "MM2 HUB · LIVE HUD"
    header.Font = Enum.Font.GothamBold
    header.TextSize = 11
    header.TextColor3 = TEXT
    header.Parent = hudFrame
    corner(header, 8)
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 22, 0, 22)
    close.Position = UDim2.new(1, -25, 0, 3)
    close.BackgroundColor3 = Color3.fromRGB(150, 55, 65)
    close.Text = "×"
    close.Font = Enum.Font.GothamBold
    close.TextSize = 14
    close.TextColor3 = TEXT
    close.Parent = header
    corner(close, 6)
    close.MouseButton1Click:Connect(function()
        setHudVisible(false)
    end)
    createHudLabel(hudFrame, "Role", 34)
    createHudLabel(hudFrame, "Map", 53)
    createHudLabel(hudFrame, "Coins", 72)
    createHudLabel(hudFrame, "Bag", 91)
    createHudLabel(hudFrame, "Health", 110)
    createHudLabel(hudFrame, "Players", 129)
    createHudLabel(hudFrame, "GunDrop", 148)
    createHudLabel(hudFrame, "Ping", 167)
    createHudLabel(hudFrame, "FPS", 186)
    createHudLabel(hudFrame, "Session", 205)
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            hudDragging = true
            hudDragStart = input.Position
            hudStartPosition = hudFrame.Position
        end
    end)
    table.insert(externalConnections, UserInputService.InputChanged:Connect(function(input)
        if hudDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - hudDragStart
            hudFrame.Position = UDim2.new(
                hudStartPosition.X.Scale,
                hudStartPosition.X.Offset + delta.X,
                hudStartPosition.Y.Scale,
                hudStartPosition.Y.Offset + delta.Y
            )
        end
    end))
    table.insert(externalConnections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            hudDragging = false
        end
    end))
    return hudFrame
end

createHud()

-- ───────────────────────────────────────────────────────────────────────────
-- 4. ОБЗОР ИГРОКОВ: ПОИСК, СОРТИРОВКА, ИЗБРАННОЕ И МАРКЕР
-- ───────────────────────────────────────────────────────────────────────────

local playerSearchText = ""
local playerRoleFilter = "All"
local playerSortMode = "Distance"
local playerAliveOnly = false
local playerHideFriends = false
local selectedToolPlayer = nil
local watchedPlayers = {}
local favoritePlayers = {}
local playerMarkers = {}
local friendStatusCache = {}
local playerRows
local playerCountLabel
local playerSelectedLabel
local playerSearchBox
local playerRoleButton
local playerSortButton
local playerAliveButton
local playerFriendsButton
local playerRefreshButton
local playerMarkerFolder = Instance.new("Folder")
playerMarkerFolder.Name = "MM2HubPlayerMarkers"
playerMarkerFolder.Parent = gui

local function toolIsFriend(player)
    if not player or player == lp then
        return false
    end
    local cached = friendStatusCache[player.UserId]
    if cached ~= nil then
        return cached
    end
    local ok, result = pcall(function()
        return lp:IsFriendsWith(player.UserId)
    end)
    local isFriend = ok and result == true
    friendStatusCache[player.UserId] = isFriend
    return isFriend
end

local function toolGetPlayerList()
    local list = {}
    local localRoot = getHRP()
    local origin = localRoot and localRoot.Position or Vector3.zero
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= lp then
            local role = roleOf(player)
            local humanoid = getHum(player)
            local alive = humanoid ~= nil and humanoid.Health > 0
            local matchesRole = playerRoleFilter == "All" or role == playerRoleFilter
            local matchesAlive = not playerAliveOnly or alive
            local matchesSearch = toolContains(player.Name, playerSearchText) or toolContains(player.DisplayName, playerSearchText)
            local matchesFriend = not playerHideFriends or not toolIsFriend(player)
            if matchesRole and matchesAlive and matchesSearch and matchesFriend then
                local root = getHRP(player)
                local distance = root and (root.Position - origin).Magnitude or math.huge
                table.insert(list, {
                    player = player,
                    role = role,
                    alive = alive,
                    health = humanoid and humanoid.Health or 0,
                    maxHealth = humanoid and humanoid.MaxHealth or 0,
                    distance = distance,
                    friend = toolIsFriend(player),
                    favorite = favoritePlayers[player.UserId] == true,
                    watched = watchedPlayers[player.UserId] == true,
                })
            end
        end
    end
    if playerSortMode == "Name" then
        table.sort(list, function(first, second)
            return first.player.Name:lower() < second.player.Name:lower()
        end)
    elseif playerSortMode == "Health" then
        table.sort(list, function(first, second)
            return first.health > second.health
        end)
    else
        table.sort(list, function(first, second)
            return first.distance < second.distance
        end)
    end
    return list
end

local function removePlayerMarker(player)
    local marker = playerMarkers[player]
    if not marker then
        return
    end
    toolSafeDestroy(marker.highlight)
    toolSafeDestroy(marker.label)
    playerMarkers[player] = nil
end

local function clearPlayerMarkers()
    for player in pairs(playerMarkers) do
        removePlayerMarker(player)
    end
end

local function addPlayerMarker(player)
    if not player or player == lp then
        return false
    end
    removePlayerMarker(player)
    local character = player.Character
    local head = character and character:FindFirstChild("Head")
    if not character or not head then
        return false
    end
    local highlight = Instance.new("Highlight")
    highlight.Name = "TrackedPlayerHighlight"
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillTransparency = 0.78
    highlight.OutlineTransparency = 0
    highlight.FillColor = Color3.fromRGB(122, 100, 255)
    highlight.OutlineColor = Color3.fromRGB(180, 160, 255)
    highlight.Adornee = character
    highlight.Parent = playerMarkerFolder
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "TrackedPlayerLabel"
    billboard.Size = UDim2.new(0, 160, 0, 38)
    billboard.StudsOffset = Vector3.new(0, 3.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = head
    billboard.Parent = gui
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextColor3 = Color3.fromRGB(210, 200, 255)
    label.TextStrokeTransparency = 0.25
    label.Text = player.DisplayName .. " · " .. toolGetRoleText(player)
    label.Parent = billboard
    playerMarkers[player] = {
        highlight = highlight,
        label = billboard,
        text = label,
    }
    return true
end

local function togglePlayerMarker(player)
    if playerMarkers[player] then
        removePlayerMarker(player)
        return false
    end
    return addPlayerMarker(player)
end

local function updatePlayerMarkerLabels()
    for player, marker in pairs(playerMarkers) do
        if not player.Parent or not player.Character then
            removePlayerMarker(player)
        else
            local humanoid = getHum(player)
            local health = humanoid and math.floor(humanoid.Health) or 0
            local role = toolGetRoleText(player)
            local distance = toolGetDistance(lp, player)
            if marker.text and marker.text.Parent then
                marker.text.Text = string.format("%s · %s · %d HP · %s", player.DisplayName, role, health, toolFormatDistance(distance))
            end
        end
    end
end

local function selectToolPlayer(player)
    selectedToolPlayer = player
    if playerSelectedLabel then
        if player then
            playerSelectedLabel.Text = toolText("Выбран: ", "Selected: ") .. player.DisplayName .. " (@" .. player.Name .. ")"
        else
            playerSelectedLabel.Text = toolText("Игрок не выбран", "No player selected")
        end
    end
end

local function toggleFavoritePlayer(player)
    if not player then
        return false
    end
    local userId = player.UserId
    favoritePlayers[userId] = not favoritePlayers[userId] or nil
    return favoritePlayers[userId] == true
end

local function toggleWatchPlayer(player)
    if not player then
        return false
    end
    local userId = player.UserId
    watchedPlayers[userId] = not watchedPlayers[userId] or nil
    if watchedPlayers[userId] then
        local humanoid = getHum(player)
        watchedPlayers[userId] = {
            role = roleOf(player),
            health = humanoid and humanoid.Health or 0,
            alive = humanoid ~= nil and humanoid.Health > 0,
        }
    end
    return watchedPlayers[userId] ~= nil
end

local function copySelectedPlayerName()
    if not selectedToolPlayer then
        setStatus(toolText("Сначала выбери игрока", "Select a player first"), Color3.fromRGB(232, 176, 78))
        return
    end
    local copied = toolCopy(selectedToolPlayer.Name)
    setStatus(copied and toolText("Ник скопирован", "Username copied") or toolText("Clipboard API недоступен", "Clipboard API unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function buildPlayerRow(entry, order)
    local player = entry.player
    local row = toolCreateCard(playerRows, 48)
    row.LayoutOrder = order
    local main = Instance.new("TextButton")
    main.Size = UDim2.new(1, -100, 1, 0)
    main.BackgroundTransparency = 1
    main.Text = ""
    main.Parent = row
    local name = toolMakeLabel(main, player.DisplayName .. "  (@" .. player.Name .. ")", 19, TEXT)
    name.Position = UDim2.new(0, 7, 0, 2)
    name.Size = UDim2.new(1, -8, 0, 18)
    local details = toolMakeLabel(main, toolGetRoleText(player) .. " · " .. string.format("%.0f HP", entry.health) .. " · " .. toolFormatDistance(entry.distance), 18, DIM)
    details.Position = UDim2.new(0, 7, 0, 23)
    details.Size = UDim2.new(1, -8, 0, 17)
    main.MouseButton1Click:Connect(function()
        selectToolPlayer(player)
    end)
    local markerButton = Instance.new("TextButton")
    markerButton.Size = UDim2.new(0, 30, 0, 28)
    markerButton.Position = UDim2.new(1, -94, 0.5, -14)
    markerButton.BackgroundColor3 = playerMarkers[player] and ACCENT or PANEL
    markerButton.Text = "◎"
    markerButton.Font = Enum.Font.GothamBold
    markerButton.TextSize = 15
    markerButton.TextColor3 = TEXT
    markerButton.Parent = row
    corner(markerButton, 6)
    markerButton.MouseButton1Click:Connect(function()
        local enabled = togglePlayerMarker(player)
        markerButton.BackgroundColor3 = enabled and ACCENT or PANEL
    end)
    local favoriteButton = Instance.new("TextButton")
    favoriteButton.Size = UDim2.new(0, 28, 0, 28)
    favoriteButton.Position = UDim2.new(1, -60, 0.5, -14)
    favoriteButton.BackgroundColor3 = entry.favorite and Color3.fromRGB(120, 95, 30) or PANEL
    favoriteButton.Text = entry.favorite and "★" or "☆"
    favoriteButton.Font = Enum.Font.GothamBold
    favoriteButton.TextSize = 14
    favoriteButton.TextColor3 = TEXT
    favoriteButton.Parent = row
    corner(favoriteButton, 6)
    favoriteButton.MouseButton1Click:Connect(function()
        local enabled = toggleFavoritePlayer(player)
        favoriteButton.Text = enabled and "★" or "☆"
        favoriteButton.BackgroundColor3 = enabled and Color3.fromRGB(120, 95, 30) or PANEL
    end)
    local watchButton = Instance.new("TextButton")
    watchButton.Size = UDim2.new(0, 28, 0, 28)
    watchButton.Position = UDim2.new(1, -28, 0.5, -14)
    watchButton.BackgroundColor3 = entry.watched and Color3.fromRGB(35, 105, 75) or PANEL
    watchButton.Text = entry.watched and "◉" or "○"
    watchButton.Font = Enum.Font.GothamBold
    watchButton.TextSize = 14
    watchButton.TextColor3 = TEXT
    watchButton.Parent = row
    corner(watchButton, 6)
    watchButton.MouseButton1Click:Connect(function()
        local enabled = toggleWatchPlayer(player)
        watchButton.Text = enabled and "◉" or "○"
        watchButton.BackgroundColor3 = enabled and Color3.fromRGB(35, 105, 75) or PANEL
    end)
end

local function refreshPlayerBrowser()
    if not playerRows then
        return
    end
    toolClearRows(playerRows)
    local entries = toolGetPlayerList()
    for index, entry in ipairs(entries) do
        buildPlayerRow(entry, index)
    end
    if playerCountLabel then
        playerCountLabel.Text = toolText("Игроков: ", "Players: ") .. #entries
    end
    if #entries == 0 then
        toolMakeLabel(playerRows, toolText("Нет игроков по фильтру", "No players match the filter"), 28, DIM)
    end
end

local function cyclePlayerRoleFilter()
    local order = {"All", "Murderer", "Sheriff", "Innocent"}
    local current = 1
    for index, value in ipairs(order) do
        if value == playerRoleFilter then
            current = index
            break
        end
    end
    current += 1
    if current > #order then
        current = 1
    end
    playerRoleFilter = order[current]
    if playerRoleButton then
        playerRoleButton.Text = toolText("Роль: ", "Role: ") .. playerRoleFilter
    end
    refreshPlayerBrowser()
end

local function cyclePlayerSortMode()
    local order = {"Distance", "Name", "Health"}
    local current = 1
    for index, value in ipairs(order) do
        if value == playerSortMode then
            current = index
            break
        end
    end
    current += 1
    if current > #order then
        current = 1
    end
    playerSortMode = order[current]
    if playerSortButton then
        playerSortButton.Text = toolText("Сортировка: ", "Sort: ") .. playerSortMode
    end
    refreshPlayerBrowser()
end

local function toggleAliveFilter()
    playerAliveOnly = not playerAliveOnly
    if playerAliveButton then
        playerAliveButton.Text = toolText("Только живые: ", "Alive only: ") .. (playerAliveOnly and "ON" or "OFF")
    end
    refreshPlayerBrowser()
end

local function toggleFriendsFilter()
    playerHideFriends = not playerHideFriends
    if playerFriendsButton then
        playerFriendsButton.Text = toolText("Скрыть друзей: ", "Hide friends: ") .. (playerHideFriends and "ON" or "OFF")
    end
    refreshPlayerBrowser()
end

local function getFavoritePlayers()
    local result = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if favoritePlayers[player.UserId] then
            table.insert(result, player)
        end
    end
    return result
end

local function getWatchedPlayers()
    local result = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if watchedPlayers[player.UserId] then
            table.insert(result, player)
        end
    end
    return result
end

local function exportPlayerList()
    local lines = {"MM2 HUB PLAYER LIST", string.rep("=", 36)}
    for _, entry in ipairs(toolGetPlayerList()) do
        table.insert(lines, string.format("%s (@%s) | %s | %s | %.0f HP", entry.player.DisplayName, entry.player.Name, entry.role, toolFormatDistance(entry.distance), entry.health))
    end
    local report = table.concat(lines, "\n")
    local copied = toolCopy(report)
    if not copied then
        copied = toolWriteFile("MM2Hub_players.txt", report)
    end
    setStatus(copied and toolText("Список игроков экспортирован", "Player list exported") or toolText("Экспорт недоступен", "Export unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

-- ───────────────────────────────────────────────────────────────────────────
-- 5. СКАНЕР КАРТЫ И ЛОКАЛЬНЫЕ МАРКЕРЫ ПРЕДМЕТОВ
-- ───────────────────────────────────────────────────────────────────────────

local lastWorldScan = nil
local worldMarkerEnabled = false
local worldMarkerFolder = Instance.new("Folder")
worldMarkerFolder.Name = "MM2HubWorldMarkers"
worldMarkerFolder.Parent = gui
local worldScanLabel
local worldMarkerButton

local function scanWorldObjects()
    local result = {
        map = toolGetMapName(),
        coinContainers = 0,
        coins = 0,
        gunDrops = 0,
        spawnLocations = 0,
        doors = 0,
        tools = 0,
        scannedAt = os.time(),
        namedObjects = {},
    }
    local containers = findCoinContainers()
    result.coinContainers = #containers
    for _, container in ipairs(containers) do
        for _, object in ipairs(container:GetDescendants()) do
            if object:IsA("BasePart") and object.Name == "Coin_Server" then
                result.coins += 1
            end
        end
    end
    for _, object in ipairs(workspace:GetDescendants()) do
        local name = object.Name:lower()
        if object:IsA("BasePart") and name == "gundrop" then
            result.gunDrops += 1
        end
        if object:IsA("SpawnLocation") then
            result.spawnLocations += 1
        end
        if object:IsA("BasePart") and name:find("door", 1, true) then
            result.doors += 1
        end
        if object:IsA("Tool") then
            result.tools += 1
        end
        if name == "coincontainer" or name == "gundrop" or name == "spawnlocation" then
            result.namedObjects[object:GetFullName()] = true
        end
    end
    lastWorldScan = result
    return result
end

local function formatWorldScan(result)
    result = result or lastWorldScan or scanWorldObjects()
    local lines = {
        "MM2 HUB — WORLD SCAN",
        string.rep("=", 40),
        toolBuildReportLine("Map", result.map),
        toolBuildReportLine("Coin containers", result.coinContainers),
        toolBuildReportLine("Coin_Server parts", result.coins),
        toolBuildReportLine("Gun drops", result.gunDrops),
        toolBuildReportLine("Spawn locations", result.spawnLocations),
        toolBuildReportLine("Door-like parts", result.doors),
        toolBuildReportLine("Tools in workspace", result.tools),
        toolBuildReportLine("Scanned at", os.date("%H:%M:%S", result.scannedAt)),
        "",
        "MATCHING OBJECT PATHS",
    }
    local paths = {}
    for path in pairs(result.namedObjects) do
        table.insert(paths, path)
    end
    table.sort(paths)
    for _, path in ipairs(paths) do
        table.insert(lines, path)
    end
    return table.concat(lines, "\n")
end

local function clearWorldMarkers()
    for _, child in ipairs(worldMarkerFolder:GetChildren()) do
        child:Destroy()
    end
end

local function makeWorldHighlight(object, color, title)
    if not object or not object.Parent then
        return nil
    end
    local highlight = Instance.new("Highlight")
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = color
    highlight.OutlineColor = color
    highlight.FillTransparency = 0.82
    highlight.OutlineTransparency = 0.05
    highlight.Adornee = object
    highlight.Parent = worldMarkerFolder
    if title and object:IsA("BasePart") then
        local billboard = Instance.new("BillboardGui")
        billboard.Size = UDim2.new(0, 120, 0, 24)
        billboard.StudsOffset = Vector3.new(0, 2, 0)
        billboard.AlwaysOnTop = true
        billboard.Adornee = object
        billboard.Parent = worldMarkerFolder
        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamBold
        label.TextSize = 11
        label.TextColor3 = color
        label.TextStrokeTransparency = 0.25
        label.Text = title
        label.Parent = billboard
    end
    return highlight
end

local function updateWorldMarkers()
    clearWorldMarkers()
    if not worldMarkerEnabled then
        return
    end
    local drop = toolGetGunDrop()
    if drop then
        makeWorldHighlight(drop, Color3.fromRGB(255, 210, 70), "GUN DROP")
    end
    local count = 0
    for _, container in ipairs(findCoinContainers()) do
        for _, coin in ipairs(container:GetDescendants()) do
            if coin:IsA("BasePart") and coin.Name == "Coin_Server" then
                count += 1
                if count <= 40 then
                    makeWorldHighlight(coin, Color3.fromRGB(80, 230, 150), "COIN")
                end
            end
        end
    end
end

local function toggleWorldMarkers()
    worldMarkerEnabled = not worldMarkerEnabled
    if worldMarkerButton then
        worldMarkerButton.Text = toolText("Маркеры предметов: ", "Item markers: ") .. (worldMarkerEnabled and "ON" or "OFF")
    end
    updateWorldMarkers()
end

local function refreshWorldScan()
    local result = scanWorldObjects()
    local report = formatWorldScan(result)
    if worldScanLabel then
        worldScanLabel.Text = toolText("Последнее сканирование: ", "Last scan: ") .. result.map
            .. "\n" .. toolText("Монет: ", "Coins: ") .. result.coins
            .. "\n" .. toolText("Контейнеров: ", "Containers: ") .. result.coinContainers
            .. "\n" .. toolText("GunDrop: ", "GunDrop: ") .. result.gunDrops
            .. "\n" .. toolText("Точки появления: ", "Spawn points: ") .. result.spawnLocations
            .. "\n" .. toolText("Двери: ", "Doors: ") .. result.doors
    end
    if worldMarkerEnabled then
        updateWorldMarkers()
    end
    recordSessionEvent("World scan", result.map .. " · coins=" .. result.coins)
    return report
end

local function exportWorldScan()
    local report = formatWorldScan(scanWorldObjects())
    local copied = toolCopy(report)
    if not copied then
        copied = toolWriteFile("MM2Hub_world_scan.txt", report)
    end
    setStatus(copied and toolText("Отчёт карты экспортирован", "World scan exported") or toolText("Не удалось экспортировать отчёт", "Could not export scan"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function countObjectsByName(name)
    local count = 0
    local normalized = tostring(name):lower()
    for _, object in ipairs(workspace:GetDescendants()) do
        if object.Name:lower() == normalized then
            count += 1
        end
    end
    return count
end

local function findObjectsByName(name, limit)
    local matches = {}
    local normalized = tostring(name):lower()
    for _, object in ipairs(workspace:GetDescendants()) do
        if object.Name:lower() == normalized then
            table.insert(matches, object)
            if #matches >= (limit or 100) then
                break
            end
        end
    end
    return matches
end

local function getNearestWorldCoin()
    local root = getHRP()
    if not root then
        return nil, math.huge
    end
    local best, bestDistance
    for _, container in ipairs(findCoinContainers()) do
        for _, coin in ipairs(container:GetDescendants()) do
            if coin:IsA("BasePart") and coin.Name == "Coin_Server" then
                local distance = (coin.Position - root.Position).Magnitude
                if not bestDistance or distance < bestDistance then
                    best = coin
                    bestDistance = distance
                end
            end
        end
    end
    return best, bestDistance or math.huge
end

local function getNearestPlayer()
    local root = getHRP()
    if not root then
        return nil, math.huge
    end
    local best, bestDistance
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= lp and toolIsAlive(player) then
            local targetRoot = getHRP(player)
            if targetRoot then
                local distance = (targetRoot.Position - root.Position).Magnitude
                if not bestDistance or distance < bestDistance then
                    best = player
                    bestDistance = distance
                end
            end
        end
    end
    return best, bestDistance or math.huge
end

-- ───────────────────────────────────────────────────────────────────────────
-- 6. ЗАКЛАДКИ / WAYPOINTS — СОХРАНЕНИЕ МЕСТ И ЛОКАЛЬНЫЕ МАРКЕРЫ
-- ───────────────────────────────────────────────────────────────────────────

local waypoints = {}
local selectedWaypoint = nil
local waypointMarkersVisible = true
local waypointFolder = Instance.new("Folder")
waypointFolder.Name = "MM2HubWaypoints"
waypointFolder.Parent = workspace
local waypointRows
local waypointNameBox
local waypointStatusLabel

local function isValidWaypointName(name)
    name = toolTrim(name)
    return #name >= 1 and #name <= 32
end

local function findWaypointByName(name)
    local normalized = toolLower(name)
    for _, waypoint in ipairs(waypoints) do
        if toolLower(waypoint.name) == normalized then
            return waypoint
        end
    end
    return nil
end

local function saveWaypoint(name)
    name = toolTrim(name)
    if not isValidWaypointName(name) then
        return false, toolText("Название должно быть от 1 до 32 символов", "Name must be 1–32 characters")
    end
    if findWaypointByName(name) then
        return false, toolText("Точка с таким названием уже есть", "A waypoint with that name already exists")
    end
    local root = getHRP()
    if not root then
        return false, toolText("Персонаж ещё не загружен", "Character is not ready")
    end
    local waypoint = {
        id = #waypoints + 1,
        name = name,
        position = root.Position,
        orientation = root.CFrame - root.Position,
        createdAt = os.time(),
        marker = nil,
    }
    table.insert(waypoints, waypoint)
    if waypointMarkersVisible then
        local marker = Instance.new("Part")
        marker.Name = "Waypoint_" .. toolMakeSafeFileName(name)
        marker.Shape = Enum.PartType.Ball
        marker.Size = Vector3.new(1.2, 1.2, 1.2)
        marker.Anchored = true
        marker.CanCollide = false
        marker.CanTouch = false
        marker.CanQuery = false
        marker.Material = Enum.Material.Neon
        marker.Color = ACCENT
        marker.Transparency = 0.12
        marker.Position = waypoint.position
        marker.Parent = waypointFolder
        local billboard = Instance.new("BillboardGui")
        billboard.Size = UDim2.new(0, 140, 0, 28)
        billboard.StudsOffset = Vector3.new(0, 1.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Adornee = marker
        billboard.Parent = gui
        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamBold
        label.TextSize = 11
        label.TextColor3 = TEXT
        label.TextStrokeTransparency = 0.2
        label.Text = name
        label.Parent = billboard
        waypoint.marker = marker
        waypoint.billboard = billboard
    end
    recordSessionEvent("Waypoint", "Saved " .. name)
    return true, waypoint
end

local function removeWaypoint(name)
    local normalized = toolLower(name)
    for index, waypoint in ipairs(waypoints) do
        if toolLower(waypoint.name) == normalized then
            toolSafeDestroy(waypoint.marker)
            toolSafeDestroy(waypoint.billboard)
            table.remove(waypoints, index)
            if selectedWaypoint == waypoint then
                selectedWaypoint = nil
            end
            return true
        end
    end
    return false
end

local function clearWaypoints()
    for _, waypoint in ipairs(waypoints) do
        toolSafeDestroy(waypoint.marker)
        toolSafeDestroy(waypoint.billboard)
    end
    table.clear(waypoints)
    selectedWaypoint = nil
end

local function selectWaypoint(waypoint)
    selectedWaypoint = waypoint
    if waypointStatusLabel then
        if waypoint then
            local root = getHRP()
            local distance = root and (waypoint.position - root.Position).Magnitude or math.huge
            waypointStatusLabel.Text = waypoint.name .. " · " .. toolFormatDistance(distance)
        else
            waypointStatusLabel.Text = toolText("Точка не выбрана", "No waypoint selected")
        end
    end
end

local function toggleWaypointMarkers()
    waypointMarkersVisible = not waypointMarkersVisible
    for _, waypoint in ipairs(waypoints) do
        if waypoint.marker then
            waypoint.marker.Transparency = waypointMarkersVisible and 0.12 or 1
        end
        if waypoint.billboard then
            waypoint.billboard.Enabled = waypointMarkersVisible
        end
    end
    return waypointMarkersVisible
end

local function refreshWaypointRows()
    if not waypointRows then
        return
    end
    toolClearRows(waypointRows)
    for index, waypoint in ipairs(waypoints) do
        local row = toolCreateCard(waypointRows, 38)
        row.LayoutOrder = index
        local selectButton = Instance.new("TextButton")
        selectButton.Size = UDim2.new(1, -42, 1, 0)
        selectButton.BackgroundTransparency = 1
        selectButton.Text = waypoint.name
        selectButton.Font = Enum.Font.GothamMedium
        selectButton.TextSize = 12
        selectButton.TextColor3 = TEXT
        selectButton.TextXAlignment = Enum.TextXAlignment.Left
        selectButton.Parent = row
        selectButton.MouseButton1Click:Connect(function()
            selectWaypoint(waypoint)
        end)
        local deleteButton = Instance.new("TextButton")
        deleteButton.Size = UDim2.new(0, 34, 0, 28)
        deleteButton.Position = UDim2.new(1, -38, 0.5, -14)
        deleteButton.BackgroundColor3 = Color3.fromRGB(145, 55, 65)
        deleteButton.Text = "×"
        deleteButton.Font = Enum.Font.GothamBold
        deleteButton.TextSize = 15
        deleteButton.TextColor3 = TEXT
        deleteButton.Parent = row
        corner(deleteButton, 6)
        deleteButton.MouseButton1Click:Connect(function()
            removeWaypoint(waypoint.name)
            refreshWaypointRows()
        end)
    end
    if #waypoints == 0 then
        toolMakeLabel(waypointRows, toolText("Сохранённых точек пока нет", "No saved waypoints"), 24, DIM)
    end
end

local function exportWaypoints()
    local data = {}
    for _, waypoint in ipairs(waypoints) do
        table.insert(data, {
            name = waypoint.name,
            position = {waypoint.position.X, waypoint.position.Y, waypoint.position.Z},
        })
    end
    local encoded, encodeError = toolSafeJsonEncode(data)
    if not encoded then
        setStatus(tostring(encodeError), Color3.fromRGB(228, 96, 106))
        return false
    end
    local fileName = "MM2Hub_waypoints.json"
    local ok = toolWriteFile(fileName, encoded)
    if not ok then
        ok = toolCopy(encoded)
    end
    setStatus(ok and toolText("Точки экспортированы", "Waypoints exported") or toolText("Экспорт недоступен", "Export unavailable"), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
    return ok
end

local function importWaypoints()
    local contents = toolReadFile("MM2Hub_waypoints.json")
    if not contents then
        setStatus(toolText("Файл точек не найден", "Waypoint file not found"), Color3.fromRGB(232, 176, 78))
        return false
    end
    local decoded, decodeError = toolSafeJsonDecode(contents)
    if type(decoded) ~= "table" then
        setStatus(tostring(decodeError or "Invalid JSON"), Color3.fromRGB(228, 96, 106))
        return false
    end
    clearWaypoints()
    for _, item in ipairs(decoded) do
        if type(item) == "table" and type(item.name) == "string" and type(item.position) == "table" then
            local x = tonumber(item.position[1])
            local y = tonumber(item.position[2])
            local z = tonumber(item.position[3])
            if x and y and z and isValidWaypointName(item.name) and not findWaypointByName(item.name) then
                local waypoint = {
                    id = #waypoints + 1,
                    name = item.name,
                    position = Vector3.new(x, y, z),
                    orientation = CFrame.identity,
                    createdAt = os.time(),
                }
                table.insert(waypoints, waypoint)
            end
        end
    end
    refreshWaypointRows()
    setStatus(toolText("Точки импортированы", "Waypoints imported"), Color3.fromRGB(74, 200, 140))
    return true
end

-- ───────────────────────────────────────────────────────────────────────────
-- 7. ПРОФИЛИ НАСТРОЕК
-- ───────────────────────────────────────────────────────────────────────────

local profileSlots = 5
local activeProfileSlot = 1
local profileNameBox
local profileStatusLabel
local profileButtons = {}
local PROFILE_PREFIX = "MM2Hub_profile_"

local function profileFile(slot)
    return PROFILE_PREFIX .. tostring(slot) .. ".json"
end

local function makeProfileSnapshot()
    local configCopy = {}
    for key, value in pairs(cfg) do
        if type(value) == "number" or type(value) == "string" or type(value) == "boolean" then
            configCopy[key] = value
        elseif type(value) == "table" then
            local copied = {}
            for index, item in ipairs(value) do
                if type(item) == "string" or type(item) == "number" or type(item) == "boolean" then
                    table.insert(copied, item)
                end
            end
            configCopy[key] = copied
        end
    end
    return {
        version = 4,
        savedAt = os.time(),
        language = LANGUAGE,
        config = configCopy,
        farmOffsetMode = farmOffsetMode,
        profileName = profileNameBox and toolTrim(profileNameBox.Text) or "Profile " .. activeProfileSlot,
    }
end

local function validateProfile(profile)
    if type(profile) ~= "table" then
        return false, "profile is not a table"
    end
    if type(profile.config) ~= "table" then
        return false, "config section is missing"
    end
    for key, value in pairs(profile.config) do
        if cfg[key] ~= nil and type(cfg[key]) ~= type(value) then
            return false, "wrong type for " .. tostring(key)
        end
    end
    if profile.farmOffsetMode ~= nil and profile.farmOffsetMode ~= "Y-4" and profile.farmOffsetMode ~= "Z+4" then
        return false, "invalid farm offset"
    end
    return true
end

local function saveProfile(slot)
    slot = toolClamp(math.floor(tonumber(slot) or 1), 1, profileSlots)
    local snapshot = makeProfileSnapshot()
    local encoded, encodeError = toolSafeJsonEncode(snapshot)
    if not encoded then
        return false, tostring(encodeError)
    end
    local ok, err = toolWriteFile(profileFile(slot), encoded)
    if ok then
        activeProfileSlot = slot
        if profileStatusLabel then
            profileStatusLabel.Text = toolText("Сохранён профиль ", "Saved profile ") .. slot
        end
        recordSessionEvent("Profile", "Saved profile " .. slot)
        return true
    end
    return false, tostring(err)
end

local function applyProfile(profile)
    local valid, reason = validateProfile(profile)
    if not valid then
        return false, reason
    end
    for key, value in pairs(profile.config) do
        if cfg[key] ~= nil and type(cfg[key]) == type(value) then
            cfg[key] = value
        end
    end
    if profile.farmOffsetMode == "Y-4" or profile.farmOffsetMode == "Z+4" then
        farmOffsetMode = profile.farmOffsetMode
    end
    if profileNameBox and type(profile.profileName) == "string" then
        profileNameBox.Text = profile.profileName
    end
    refreshFarmOffsetButtons()
    recordSessionEvent("Profile", "Loaded " .. tostring(profile.profileName or "profile"))
    return true
end

local function loadProfile(slot)
    slot = toolClamp(math.floor(tonumber(slot) or 1), 1, profileSlots)
    local contents, readError = toolReadFile(profileFile(slot))
    if not contents then
        return false, tostring(readError)
    end
    local decoded, decodeError = toolSafeJsonDecode(contents)
    if type(decoded) ~= "table" then
        return false, tostring(decodeError or "invalid JSON")
    end
    local ok, reason = applyProfile(decoded)
    if ok then
        activeProfileSlot = slot
        if profileStatusLabel then
            profileStatusLabel.Text = toolText("Загружен профиль ", "Loaded profile ") .. slot
        end
    end
    return ok, reason
end

local function deleteProfile(slot)
    slot = toolClamp(math.floor(tonumber(slot) or 1), 1, profileSlots)
    if type(delfile) ~= "function" or type(isfile) ~= "function" then
        return false, "delete API unavailable"
    end
    local exists = false
    pcall(function()
        exists = isfile(profileFile(slot))
    end)
    if not exists then
        return false, "profile does not exist"
    end
    local ok, err = pcall(delfile, profileFile(slot))
    return ok, err
end

local function exportCurrentProfile()
    local encoded, err = toolSafeJsonEncode(makeProfileSnapshot())
    if not encoded then
        setStatus(tostring(err), Color3.fromRGB(228, 96, 106))
        return
    end
    local copied = toolCopy(encoded)
    if not copied then
        local ok = toolWriteFile("MM2Hub_profile_export.json", encoded)
        copied = ok
    end
    setStatus(copied and toolText("Профиль экспортирован", "Profile exported") or toolText("Экспорт недоступен", "Export unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function importCurrentProfile()
    local contents = toolReadFile("MM2Hub_profile_export.json")
    if not contents then
        setStatus(toolText("Файл импорта не найден", "Import file not found"), Color3.fromRGB(232, 176, 78))
        return
    end
    local profile, err = toolSafeJsonDecode(contents)
    if type(profile) ~= "table" then
        setStatus(tostring(err or "Invalid JSON"), Color3.fromRGB(228, 96, 106))
        return
    end
    local ok, reason = applyProfile(profile)
    setStatus(ok and toolText("Профиль импортирован", "Profile imported") or tostring(reason), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function refreshProfileButtons()
    for slot, button in pairs(profileButtons) do
        if button and button.Parent then
            button.BackgroundColor3 = slot == activeProfileSlot and ACCENT or ITEM
        end
    end
end

-- ───────────────────────────────────────────────────────────────────────────
-- 8. ГОРЯЧИЕ КЛАВИШИ С ПЕРЕНАЗНАЧЕНИЕМ
-- ───────────────────────────────────────────────────────────────────────────

local hotkeyBindings = {
    Farm = "F6",
    Fly = "F7",
    Noclip = "F8",
    ESP = "F9",
    KillAura = "F10",
    HUD = "F11",
}
local hotkeyCaptureAction = nil
local hotkeyButtons = {}
local refreshHotkeyButtons
local hotkeyActionOrder = {"Farm", "Fly", "Noclip", "ESP", "KillAura", "HUD"}

local function hotkeyKeyCode(name)
    if type(name) ~= "string" then
        return nil
    end
    local ok, result = pcall(function()
        return Enum.KeyCode[name]
    end)
    return ok and result or nil
end

local function findHotkeyConflict(action, keyName)
    for otherAction, otherKey in pairs(hotkeyBindings) do
        if otherAction ~= action and otherKey == keyName then
            return otherAction
        end
    end
    return nil
end

local function setHotkey(action, keyName)
    if hotkeyBindings[action] == nil then
        return false, "unknown action"
    end
    if not hotkeyKeyCode(keyName) then
        return false, "unknown key"
    end
    if keyName == "RightShift" then
        return false, "RightShift is reserved for menu visibility"
    end
    local conflict = findHotkeyConflict(action, keyName)
    if conflict then
        return false, "key already used by " .. conflict
    end
    hotkeyBindings[action] = keyName
    if hotkeyButtons[action] then
        hotkeyButtons[action].Text = action .. " — " .. keyName
    end
    return true
end

local function executeHotkey(action)
    if hubClosed then
        return
    end
    if action == "Farm" and setFarmUI then
        setFarmUI(not state.farm)
        return
    end
    if action == "Fly" and setFlyUI then
        setFlyUI(not state.fly)
        return
    end
    if action == "Noclip" and setNoclipUI then
        setNoclipUI(not state.noclip)
        return
    end
    if action == "ESP" then
        state.esp = not state.esp
        if not state.esp then
            clearAllESP()
        end
        addToolNotification("Hotkey", "ESP", state.esp and "Enabled" or "Disabled", true)
        return
    end
    if action == "KillAura" then
        state.killAura = not state.killAura
        addToolNotification("Hotkey", "Kill Aura", state.killAura and "Enabled" or "Disabled", true)
        return
    end
    if action == "HUD" then
        toggleHud()
        return
    end
end

local function saveHotkeys()
    local encoded, err = toolSafeJsonEncode(hotkeyBindings)
    if not encoded then
        return false, err
    end
    return toolWriteFile("MM2Hub_hotkeys.json", encoded)
end

local function loadHotkeys()
    local contents = toolReadFile("MM2Hub_hotkeys.json")
    if not contents then
        return false
    end
    local decoded = toolSafeJsonDecode(contents)
    if type(decoded) ~= "table" then
        return false
    end
    for action, keyName in pairs(decoded) do
        if hotkeyBindings[action] ~= nil and type(keyName) == "string" and hotkeyKeyCode(keyName) then
            local conflict = findHotkeyConflict(action, keyName)
            if not conflict then
                hotkeyBindings[action] = keyName
            end
        end
    end
    return true
end

local function cancelHotkeyCapture()
    hotkeyCaptureAction = nil
end

local function beginHotkeyCapture(action)
    hotkeyCaptureAction = action
    if hotkeyButtons[action] then
        hotkeyButtons[action].Text = action .. " — " .. toolText("нажми клавишу...", "press a key...")
    end
end

local function handleHotkeyInput(input, processed)
    if processed or hubClosed or toolIsTextInputFocused() then
        return
    end
    if hotkeyCaptureAction then
        if input.KeyCode == Enum.KeyCode.Escape then
            cancelHotkeyCapture()
            refreshHotkeyButtons()
            return
        end
        if input.KeyCode ~= Enum.KeyCode.Unknown then
            local action = hotkeyCaptureAction
            local keyName = input.KeyCode.Name
            local ok, reason = setHotkey(action, keyName)
            hotkeyCaptureAction = nil
            refreshHotkeyButtons()
            setStatus(ok and toolText("Клавиша назначена", "Key assigned") or tostring(reason), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
        end
        return
    end
    for action, keyName in pairs(hotkeyBindings) do
        if input.KeyCode == hotkeyKeyCode(keyName) then
            executeHotkey(action)
            return
        end
    end
end

refreshHotkeyButtons = function()
    for action, button in pairs(hotkeyButtons) do
        if button and button.Parent and hotkeyCaptureAction ~= action then
            button.Text = action .. " — " .. tostring(hotkeyBindings[action])
        end
    end
end

-- ───────────────────────────────────────────────────────────────────────────
-- 9. ТЕМЫ И МАСШТАБ ИНТЕРФЕЙСА
-- ───────────────────────────────────────────────────────────────────────────

local themePresets = {
    {
        name = "Violet",
        accent = Color3.fromRGB(122, 100, 255),
        panel = Color3.fromRGB(30, 30, 41),
        item = Color3.fromRGB(40, 40, 54),
        background = Color3.fromRGB(22, 22, 30),
    },
    {
        name = "Ocean",
        accent = Color3.fromRGB(55, 170, 220),
        panel = Color3.fromRGB(23, 34, 48),
        item = Color3.fromRGB(32, 48, 65),
        background = Color3.fromRGB(12, 22, 34),
    },
    {
        name = "Emerald",
        accent = Color3.fromRGB(65, 205, 145),
        panel = Color3.fromRGB(24, 40, 36),
        item = Color3.fromRGB(34, 55, 48),
        background = Color3.fromRGB(14, 25, 23),
    },
    {
        name = "Rose",
        accent = Color3.fromRGB(235, 105, 150),
        panel = Color3.fromRGB(45, 29, 42),
        item = Color3.fromRGB(60, 38, 55),
        background = Color3.fromRGB(26, 16, 26),
    },
    {
        name = "Amber",
        accent = Color3.fromRGB(230, 175, 70),
        panel = Color3.fromRGB(43, 37, 27),
        item = Color3.fromRGB(58, 49, 35),
        background = Color3.fromRGB(25, 21, 15),
    },
    {
        name = "Mono",
        accent = Color3.fromRGB(180, 190, 205),
        panel = Color3.fromRGB(35, 37, 42),
        item = Color3.fromRGB(48, 50, 57),
        background = Color3.fromRGB(19, 20, 23),
    },
}
local activeThemeIndex = 1
local themeButtons = {}

local function applyTheme(index)
    index = toolClamp(math.floor(tonumber(index) or 1), 1, #themePresets)
    local theme = themePresets[index]
    local oldAccent = ACCENT
    ACCENT = theme.accent
    PANEL = theme.panel
    ITEM = theme.item
    BG = theme.background
    activeThemeIndex = index
    win.BackgroundColor3 = Color3.new(1, 1, 1)
    if winGrad then
        winGrad.Color = ColorSequence.new(theme.panel, theme.background)
    end
    for _, object in ipairs(gui:GetDescendants()) do
        if object:IsA("UIStroke") then
            object.Color = theme.accent
        elseif object:IsA("ScrollingFrame") then
            object.ScrollBarImageColor3 = theme.accent
        elseif object:IsA("TextButton") then
            if object.BackgroundColor3 == oldAccent then
                object.BackgroundColor3 = theme.accent
            end
        end
    end
    for indexValue, button in pairs(themeButtons) do
        if button and button.Parent then
            button.BackgroundColor3 = indexValue == index and theme.accent or ITEM
        end
    end
    if profileButtons then
        refreshProfileButtons()
    end
    return true
end

local function cycleTheme()
    local nextIndex = activeThemeIndex + 1
    if nextIndex > #themePresets then
        nextIndex = 1
    end
    applyTheme(nextIndex)
    return nextIndex
end

local function getThemeSnapshot()
    local theme = themePresets[activeThemeIndex]
    return {
        index = activeThemeIndex,
        name = theme and theme.name or "Unknown",
        accent = theme and theme.accent or ACCENT,
    }
end

local function setWindowScale(value)
    value = toolClamp(tonumber(value) or 1, 0.65, 1.25)
    if menuScale then
        menuScale.Scale = value
    end
    return value
end

local function setWindowOpacity(value)
    value = toolClamp(tonumber(value) or 22, 0, 60)
    win.BackgroundTransparency = value / 100
    return value
end

local function setWindowBlur(value)
    value = toolClamp(math.floor(tonumber(value) or 14), 0, 40)
    cfg.blur = value
    if blur and not hidden then
        blur.Size = value
    end
    return value
end

-- ───────────────────────────────────────────────────────────────────────────
-- 10. ПРОИЗВОДИТЕЛЬНОСТЬ И АВТО-ОПТИМИЗАЦИЯ ОБНОВЛЕНИЙ
-- ───────────────────────────────────────────────────────────────────────────

local performanceState = {
    enabled = false,
    autoOptimize = false,
    sampleInterval = 1,
    fps = 0,
    ping = 0,
    memory = 0,
    frameSamples = {},
    pingSamples = {},
    lastSample = os.clock(),
    lowFpsSamples = 0,
    highFpsSamples = 0,
    mode = "Normal",
}

local function addRollingSample(list, value, maximum)
    table.insert(list, tonumber(value) or 0)
    while #list > (maximum or 30) do
        table.remove(list, 1)
    end
end

local function averageSamples(list)
    if #list == 0 then
        return 0
    end
    local total = 0
    for _, value in ipairs(list) do
        total += value
    end
    return total / #list
end

local function minSample(list)
    if #list == 0 then
        return 0
    end
    local result = math.huge
    for _, value in ipairs(list) do
        result = math.min(result, value)
    end
    return result
end

local function maxSample(list)
    if #list == 0 then
        return 0
    end
    local result = -math.huge
    for _, value in ipairs(list) do
        result = math.max(result, value)
    end
    return result
end

local function medianSample(list)
    if #list == 0 then
        return 0
    end
    local copy = table.clone(list)
    table.sort(copy)
    local middle = math.floor((#copy + 1) / 2)
    if #copy % 2 == 1 then
        return copy[middle]
    end
    return (copy[middle] + copy[middle + 1]) / 2
end

local function samplePerformance(dt)
    if dt and dt > 0 then
        addRollingSample(performanceState.frameSamples, 1 / dt, 60)
    end
    local now = os.clock()
    if now - performanceState.lastSample < performanceState.sampleInterval then
        return
    end
    performanceState.lastSample = now
    performanceState.fps = averageSamples(performanceState.frameSamples)
    performanceState.ping = toolGetCurrentPing() or 0
    performanceState.memory = toolGetMemoryUsage() or 0
    addRollingSample(performanceState.pingSamples, performanceState.ping, 60)
    if performanceState.fps < 25 then
        performanceState.lowFpsSamples += 1
        performanceState.highFpsSamples = 0
    elseif performanceState.fps > 50 then
        performanceState.highFpsSamples += 1
        performanceState.lowFpsSamples = 0
    else
        performanceState.lowFpsSamples = 0
        performanceState.highFpsSamples = 0
    end
    if performanceState.autoOptimize then
        if performanceState.lowFpsSamples >= 3 and performanceState.mode ~= "Reduced" then
            performanceState.mode = "Reduced"
            performanceState.sampleInterval = 2
            hudUpdateInterval = 1
            if worldMarkerEnabled then
                updateWorldMarkers()
            end
            addToolNotification("Performance", "Low FPS", "HUD and world scan refresh slowed", true)
        elseif performanceState.highFpsSamples >= 5 and performanceState.mode ~= "Normal" then
            performanceState.mode = "Normal"
            performanceState.sampleInterval = 1
            hudUpdateInterval = 0.35
            addToolNotification("Performance", "FPS recovered", "Normal refresh restored", true)
        end
    end
end

local function getPerformanceSnapshot()
    return {
        fpsAverage = toolRound(performanceState.fps, 1),
        fpsMinimum = toolRound(minSample(performanceState.frameSamples), 1),
        fpsMaximum = toolRound(maxSample(performanceState.frameSamples), 1),
        ping = toolRound(performanceState.ping, 1),
        pingMedian = toolRound(medianSample(performanceState.pingSamples), 1),
        memory = toolRound(performanceState.memory, 1),
        mode = performanceState.mode,
        autoOptimize = performanceState.autoOptimize,
    }
end

local function setAutoOptimize(enabled)
    performanceState.autoOptimize = enabled and true or false
    if not enabled then
        performanceState.mode = "Normal"
        performanceState.sampleInterval = 1
        hudUpdateInterval = 0.35
    end
    return performanceState.autoOptimize
end

local function exportPerformanceReport()
    local snapshot = getPerformanceSnapshot()
    local lines = {
        "MM2 HUB PERFORMANCE REPORT",
        toolBuildReportLine("Average FPS", snapshot.fpsAverage),
        toolBuildReportLine("Minimum FPS", snapshot.fpsMinimum),
        toolBuildReportLine("Maximum FPS", snapshot.fpsMaximum),
        toolBuildReportLine("Ping", snapshot.ping),
        toolBuildReportLine("Median ping", snapshot.pingMedian),
        toolBuildReportLine("Memory MB", snapshot.memory),
        toolBuildReportLine("Mode", snapshot.mode),
    }
    local report = table.concat(lines, "\n")
    local copied = toolCopy(report)
    if not copied then
        copied = toolWriteFile("MM2Hub_performance.txt", report)
    end
    setStatus(copied and toolText("Отчёт производительности готов", "Performance report ready") or toolText("Экспорт недоступен", "Export unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

-- ───────────────────────────────────────────────────────────────────────────
-- 11. ДИАГНОСТИКА ВОЗМОЖНОСТЕЙ И СОСТОЯНИЯ ХАБА
-- ───────────────────────────────────────────────────────────────────────────

local diagnosticRows
local diagnosticSummary
local lastDiagnosticReport = ""

local function capabilityStatus(name, value)
    local available = type(value) == "function"
    return {
        name = name,
        available = available,
        state = available and "AVAILABLE" or "MISSING",
    }
end

local function runDiagnostics()
    local checks = {
        capabilityStatus("firetouchinterest", firetouchinterest),
        capabilityStatus("writefile", writefile),
        capabilityStatus("readfile", readfile),
        capabilityStatus("isfile", isfile),
        capabilityStatus("delfile", delfile),
        capabilityStatus("setclipboard", setclipboard),
        capabilityStatus("gethui", gethui),
        capabilityStatus("getcustomasset", getcustomasset),
        capabilityStatus("hookmetamethod", hookmetamethod),
        capabilityStatus("getconnections", getconnections),
        capabilityStatus("firesignal", firesignal),
    }
    local root = getHRP()
    local humanoid = getHum()
    table.insert(checks, {
        name = "Character root",
        available = root ~= nil,
        state = root and "READY" or "MISSING",
    })
    table.insert(checks, {
        name = "Humanoid",
        available = humanoid ~= nil,
        state = humanoid and "READY" or "MISSING",
    })
    table.insert(checks, {
        name = "Coin containers",
        available = #findCoinContainers() > 0,
        state = #findCoinContainers() > 0 and "FOUND" or "NOT FOUND",
    })
    table.insert(checks, {
        name = "GunDrop",
        available = toolGetGunDrop() ~= nil,
        state = toolGetGunDrop() and "FOUND" or "NOT FOUND",
    })
    table.insert(checks, {
        name = "GUI parent",
        available = gui.Parent ~= nil,
        state = gui.Parent and "READY" or "MISSING",
    })
    local lines = {"MM2 HUB DIAGNOSTICS", string.rep("=", 42)}
    local availableCount = 0
    for _, check in ipairs(checks) do
        if check.available then
            availableCount += 1
        end
        table.insert(lines, string.format("[%s] %s", check.state, check.name))
    end
    table.insert(lines, "")
    table.insert(lines, string.format("Available: %d/%d", availableCount, #checks))
    table.insert(lines, toolBuildReportLine("PlaceId", game.PlaceId))
    table.insert(lines, toolBuildReportLine("Map", toolGetMapName()))
    table.insert(lines, toolBuildReportLine("Role", toolGetCurrentRole()))
    lastDiagnosticReport = table.concat(lines, "\n")
    if diagnosticSummary then
        diagnosticSummary.Text = toolText("Доступно функций: ", "Available functions: ") .. availableCount .. "/" .. #checks
    end
    if diagnosticRows then
        toolClearRows(diagnosticRows)
        for _, check in ipairs(checks) do
            local color = check.available and Color3.fromRGB(100, 220, 155) or Color3.fromRGB(230, 130, 115)
            toolMakeLabel(diagnosticRows, "[" .. check.state .. "] " .. check.name, 22, color)
        end
    end
    recordSessionEvent("Diagnostics", availableCount .. "/" .. #checks .. " capabilities available")
    return checks
end

local function exportDiagnostics()
    if lastDiagnosticReport == "" then
        runDiagnostics()
    end
    local copied = toolCopy(lastDiagnosticReport)
    if not copied then
        copied = toolWriteFile("MM2Hub_diagnostics.txt", lastDiagnosticReport)
    end
    setStatus(copied and toolText("Диагностика экспортирована", "Diagnostics exported") or toolText("Не удалось экспортировать", "Export failed"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function testFileAccess()
    local path = "MM2Hub_file_test.tmp"
    if type(writefile) ~= "function" or type(readfile) ~= "function" then
        return false, "file API incomplete"
    end
    local token = "MM2Hub test " .. tostring(os.clock())
    local writeOk = pcall(writefile, path, token)
    if not writeOk then
        return false, "write failed"
    end
    local readOk, contents = pcall(readfile, path)
    if not readOk or contents ~= token then
        if type(delfile) == "function" then
            pcall(delfile, path)
        end
        return false, "read verification failed"
    end
    if type(delfile) == "function" then
        pcall(delfile, path)
    end
    return true, "read/write verified"
end

local function testClipboardAccess()
    if type(setclipboard) ~= "function" then
        return false, "clipboard API missing"
    end
    local ok = pcall(setclipboard, "MM2 Hub clipboard test")
    return ok, ok and "clipboard call passed" or "clipboard call failed"
end

-- ───────────────────────────────────────────────────────────────────────────
-- 12. СИСТЕМА СЛЕЖЕНИЯ ЗА СОСТОЯНИЕМ РАУНДА И ИГРОКАМИ
-- ───────────────────────────────────────────────────────────────────────────

local roundMonitor = {
    map = nil,
    role = nil,
    murderer = nil,
    sheriff = nil,
    alive = 0,
    coinContainers = 0,
    lastUpdate = 0,
    playerHealth = {},
    playerRoles = {},
}

local function updateRoundMonitor()
    local now = os.clock()
    local mapName = toolGetMapName()
    local role = toolGetCurrentRole()
    local aliveCount = toolCountAlivePlayers()
    local containers = findCoinContainers()
    if roundMonitor.map ~= mapName then
        if roundMonitor.map and mapName ~= toolText("Ожидание карты", "Waiting for map") then
            sessionStats.roundsSeen += 1
            addToolNotification("Round", toolText("Новая карта", "New map"), mapName, true)
        end
        roundMonitor.map = mapName
        sessionStats.lastMap = mapName
    end
    if roundMonitor.role ~= role then
        if roundMonitor.role ~= nil then
            addToolNotification("Role", toolText("Роль изменилась", "Role changed"), role, true)
        end
        roundMonitor.role = role
        sessionStats.lastRole = role
    end
    if roundMonitor.alive ~= aliveCount then
        roundMonitor.alive = aliveCount
    end
    roundMonitor.coinContainers = #containers
    roundMonitor.lastUpdate = now
    local murderer = findByRole("Murderer")
    local sheriff = findByRole("Sheriff")
    roundMonitor.murderer = murderer and murderer.Name or nil
    roundMonitor.sheriff = sheriff and sheriff.Name or nil
    for _, player in ipairs(Players:GetPlayers()) do
        local humanoid = getHum(player)
        local health = humanoid and humanoid.Health or 0
        local previousHealth = roundMonitor.playerHealth[player.UserId]
        if previousHealth and previousHealth > 0 and health <= 0 then
            addToolNotification("Death", player.Name .. " died", "Observed character health reached zero", true)
        end
        roundMonitor.playerHealth[player.UserId] = health
        local currentRole = roleOf(player)
        local previousRole = roundMonitor.playerRoles[player.UserId]
        if previousRole and previousRole ~= currentRole then
            addToolNotification("Role", player.Name .. " role changed", previousRole .. " → " .. currentRole, true)
        end
        roundMonitor.playerRoles[player.UserId] = currentRole
        local watch = watchedPlayers[player.UserId]
        if watch then
            if watch.role ~= currentRole then
                addToolNotification("Watch", player.Name .. " role", watch.role .. " → " .. currentRole, true)
                watch.role = currentRole
            end
            if watch.alive and health <= 0 then
                addToolNotification("Watch", player.Name .. " eliminated", "Health reached zero", true)
            end
            watch.alive = health > 0
            watch.health = health
        end
    end
    local currentRoleSeconds = sessionStats.roleSeconds[role]
    if currentRoleSeconds ~= nil then
        sessionStats.roleSeconds[role] = currentRoleSeconds + 1
    end
end

local function clearRoundMonitor()
    table.clear(roundMonitor.playerHealth)
    table.clear(roundMonitor.playerRoles)
    roundMonitor.map = toolGetMapName()
    roundMonitor.role = toolGetCurrentRole()
    roundMonitor.alive = toolCountAlivePlayers()
    roundMonitor.coinContainers = #findCoinContainers()
    roundMonitor.lastUpdate = os.clock()
end

local function getRoundMonitorSnapshot()
    return {
        map = roundMonitor.map or toolGetMapName(),
        role = roundMonitor.role or toolGetCurrentRole(),
        murderer = roundMonitor.murderer,
        sheriff = roundMonitor.sheriff,
        alive = roundMonitor.alive,
        coinContainers = roundMonitor.coinContainers,
        lastUpdate = roundMonitor.lastUpdate,
    }
end

local function buildRoundSummary()
    local snapshot = getRoundMonitorSnapshot()
    local murderer = snapshot.murderer or "—"
    local sheriff = snapshot.sheriff or "—"
    return table.concat({
        "MM2 ROUND SUMMARY",
        toolBuildReportLine("Map", snapshot.map),
        toolBuildReportLine("Your role", snapshot.role),
        toolBuildReportLine("Murderer", murderer),
        toolBuildReportLine("Sheriff", sheriff),
        toolBuildReportLine("Alive players", snapshot.alive),
        toolBuildReportLine("Coin containers", snapshot.coinContainers),
    }, "\n")
end

local function exportRoundSummary()
    local report = buildRoundSummary()
    local copied = toolCopy(report)
    if not copied then
        copied = toolWriteFile("MM2Hub_round_summary.txt", report)
    end
    setStatus(copied and toolText("Сводка раунда экспортирована", "Round summary exported") or toolText("Экспорт недоступен", "Export unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

-- ───────────────────────────────────────────────────────────────────────────
-- 13. ИНВЕНТАРЬ И ИНФОРМАЦИЯ О ПРЕДМЕТАХ
-- ───────────────────────────────────────────────────────────────────────────

local inventoryRows
local inventorySummaryLabel

local function getPlayerTools(player)
    local result = {}
    local character = player.Character
    local backpack = player:FindFirstChildOfClass("Backpack")
    local function append(container, location)
        if not container then
            return
        end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") then
                table.insert(result, {
                    name = child.Name,
                    location = location,
                    tool = child,
                    equipped = location == "Character",
                })
            end
        end
    end
    append(character, "Character")
    append(backpack, "Backpack")
    table.sort(result, function(first, second)
        return first.name:lower() < second.name:lower()
    end)
    return result
end

local function formatInventory(player)
    local lines = {"MM2 HUB INVENTORY", toolBuildReportLine("Player", player.Name)}
    for _, entry in ipairs(getPlayerTools(player)) do
        table.insert(lines, string.format("[%s] %s", entry.location, entry.name))
    end
    if #lines == 2 then
        table.insert(lines, "No tools found")
    end
    return table.concat(lines, "\n")
end

local function refreshInventoryPanel()
    if not inventoryRows then
        return
    end
    toolClearRows(inventoryRows)
    local entries = getPlayerTools(lp)
    for index, entry in ipairs(entries) do
        local row = toolMakeLabel(inventoryRows, string.format("%d. %s · %s", index, entry.name, entry.location), 22, TEXT)
        row.BackgroundTransparency = 0.2
    end
    if inventorySummaryLabel then
        inventorySummaryLabel.Text = toolText("Предметов: ", "Tools: ") .. #entries
    end
    if #entries == 0 then
        toolMakeLabel(inventoryRows, toolText("Инвентарь пуст", "Inventory is empty"), 22, DIM)
    end
end

local function exportInventory()
    local report = formatInventory(lp)
    local copied = toolCopy(report)
    if not copied then
        copied = toolWriteFile("MM2Hub_inventory.txt", report)
    end
    setStatus(copied and toolText("Инвентарь экспортирован", "Inventory exported") or toolText("Экспорт недоступен", "Export unavailable"), copied and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end

local function countPlayerToolsByName(player, name)
    local count = 0
    for _, entry in ipairs(getPlayerTools(player)) do
        if entry.name == name then
            count += 1
        end
    end
    return count
end

local function hasPlayerTool(player, name)
    return countPlayerToolsByName(player, name) > 0
end

-- ───────────────────────────────────────────────────────────────────────────
-- 14. UI: СОБИРАЕМ НОВЫЕ ИНСТРУМЕНТЫ В ОТДЕЛЬНОЙ ВКЛАДКЕ
-- ───────────────────────────────────────────────────────────────────────────

addSection(pTools, toolText("Панель состояния", "Live status"))
local hudToggleButton = addButton(pTools, toolText("Показать / скрыть Live HUD", "Show / hide Live HUD"), toggleHud, ACCENT)
addButton(pTools, toolText("Обновить HUD сейчас", "Refresh HUD now"), updateHud)

addSection(pTools, toolText("Обзор игроков", "Player browser"))
playerSearchBox = toolMakeInput(pTools, toolText("Поиск по нику или DisplayName", "Search username or display name"), "")
playerSearchBox.FocusLost:Connect(function()
    playerSearchText = toolTrim(playerSearchBox.Text)
    refreshPlayerBrowser()
end)
playerCountLabel = toolMakeLabel(pTools, toolText("Игроков: 0", "Players: 0"), 20, DIM)
playerSelectedLabel = toolMakeLabel(pTools, toolText("Игрок не выбран", "No player selected"), 22, TEXT)
local playerFilterRow = Instance.new("Frame")
playerFilterRow.Size = UDim2.new(1, 0, 0, 32)
playerFilterRow.BackgroundTransparency = 1
playerFilterRow.Parent = pTools
local playerFilterLayout = Instance.new("UIListLayout")
playerFilterLayout.FillDirection = Enum.FillDirection.Horizontal
playerFilterLayout.Padding = UDim.new(0, 4)
playerFilterLayout.Parent = playerFilterRow
playerRoleButton = Instance.new("TextButton")
playerRoleButton.Size = UDim2.new(0.32, -3, 1, 0)
playerRoleButton.BackgroundColor3 = ITEM
playerRoleButton.Text = "Role: All"
playerRoleButton.Font = Enum.Font.GothamMedium
playerRoleButton.TextSize = 10
playerRoleButton.TextColor3 = TEXT
playerRoleButton.Parent = playerFilterRow
corner(playerRoleButton, 6)
playerRoleButton.MouseButton1Click:Connect(cyclePlayerRoleFilter)
playerSortButton = Instance.new("TextButton")
playerSortButton.Size = UDim2.new(0.34, -3, 1, 0)
playerSortButton.BackgroundColor3 = ITEM
playerSortButton.Text = "Sort: Distance"
playerSortButton.Font = Enum.Font.GothamMedium
playerSortButton.TextSize = 10
playerSortButton.TextColor3 = TEXT
playerSortButton.Parent = playerFilterRow
corner(playerSortButton, 6)
playerSortButton.MouseButton1Click:Connect(cyclePlayerSortMode)
playerRefreshButton = Instance.new("TextButton")
playerRefreshButton.Size = UDim2.new(0.34, -3, 1, 0)
playerRefreshButton.BackgroundColor3 = ITEM
playerRefreshButton.Text = toolText("Обновить", "Refresh")
playerRefreshButton.Font = Enum.Font.GothamMedium
playerRefreshButton.TextSize = 10
playerRefreshButton.TextColor3 = TEXT
playerRefreshButton.Parent = playerFilterRow
corner(playerRefreshButton, 6)
playerRefreshButton.MouseButton1Click:Connect(refreshPlayerBrowser)
local playerFilterRow2 = Instance.new("Frame")
playerFilterRow2.Size = UDim2.new(1, 0, 0, 30)
playerFilterRow2.BackgroundTransparency = 1
playerFilterRow2.Parent = pTools
local playerFilterLayout2 = Instance.new("UIListLayout")
playerFilterLayout2.FillDirection = Enum.FillDirection.Horizontal
playerFilterLayout2.Padding = UDim.new(0, 4)
playerFilterLayout2.Parent = playerFilterRow2
playerAliveButton = Instance.new("TextButton")
playerAliveButton.Size = UDim2.new(0.5, -2, 1, 0)
playerAliveButton.BackgroundColor3 = ITEM
playerAliveButton.Text = toolText("Только живые: OFF", "Alive only: OFF")
playerAliveButton.Font = Enum.Font.GothamMedium
playerAliveButton.TextSize = 10
playerAliveButton.TextColor3 = TEXT
playerAliveButton.Parent = playerFilterRow2
corner(playerAliveButton, 6)
playerAliveButton.MouseButton1Click:Connect(toggleAliveFilter)
playerFriendsButton = Instance.new("TextButton")
playerFriendsButton.Size = UDim2.new(0.5, -2, 1, 0)
playerFriendsButton.BackgroundColor3 = ITEM
playerFriendsButton.Text = toolText("Скрыть друзей: OFF", "Hide friends: OFF")
playerFriendsButton.Font = Enum.Font.GothamMedium
playerFriendsButton.TextSize = 10
playerFriendsButton.TextColor3 = TEXT
playerFriendsButton.Parent = playerFilterRow2
corner(playerFriendsButton, 6)
playerFriendsButton.MouseButton1Click:Connect(toggleFriendsFilter)
playerRows = toolMakeScroll(pTools, 190)
addButton(pTools, toolText("Скопировать ник выбранного игрока", "Copy selected username"), copySelectedPlayerName)
addButton(pTools, toolText("Экспорт списка игроков", "Export player list"), exportPlayerList)
addButton(pTools, toolText("Снять все маркеры игроков", "Clear all player markers"), clearPlayerMarkers)

addSection(pTools, toolText("Сканер карты", "World scanner"))
worldScanLabel = toolMakeLabel(pTools, toolText("Нажми «Сканировать карту»", "Press Scan World"), 90, DIM)
addButton(pTools, toolText("Сканировать карту", "Scan world"), refreshWorldScan, ACCENT)
worldMarkerButton = addButton(pTools, toolText("Маркеры предметов: OFF", "Item markers: OFF"), toggleWorldMarkers)
addButton(pTools, toolText("Экспорт отчёта карты", "Export world scan"), exportWorldScan)

addSection(pTools, toolText("Точки интереса", "Waypoints"))
waypointNameBox = toolMakeInput(pTools, toolText("Название новой точки", "New waypoint name"), "")
waypointStatusLabel = toolMakeLabel(pTools, toolText("Точка не выбрана", "No waypoint selected"), 20, DIM)
addButton(pTools, toolText("Сохранить мою позицию", "Save my position"), function()
    local ok, result = saveWaypoint(waypointNameBox.Text)
    if ok then
        waypointNameBox.Text = ""
        refreshWaypointRows()
        setStatus(toolText("Точка сохранена", "Waypoint saved"), Color3.fromRGB(74, 200, 140))
    else
        setStatus(tostring(result), Color3.fromRGB(228, 96, 106))
    end
end, ACCENT)
local waypointMarkerButton = addButton(pTools, toolText("Маркеры точек: ON", "Waypoint markers: ON"), function()
    local enabled = toggleWaypointMarkers()
    waypointMarkerButton.Text = toolText("Маркеры точек: ", "Waypoint markers: ") .. (enabled and "ON" or "OFF")
end)
waypointRows = toolMakeScroll(pTools, 120)
addButton(pTools, toolText("Экспорт точек", "Export waypoints"), exportWaypoints)
addButton(pTools, toolText("Импорт точек", "Import waypoints"), function()
    if importWaypoints() then
        refreshWaypointRows()
    end
end)
addButton(pTools, toolText("Удалить все точки", "Delete all waypoints"), function()
    clearWaypoints()
    refreshWaypointRows()
end, Color3.fromRGB(145, 55, 65))

addSection(pTools, toolText("Инвентарь", "Inventory"))
inventorySummaryLabel = toolMakeLabel(pTools, toolText("Предметов: 0", "Tools: 0"), 20, DIM)
inventoryRows = toolMakeScroll(pTools, 92)
addButton(pTools, toolText("Обновить инвентарь", "Refresh inventory"), refreshInventoryPanel)
addButton(pTools, toolText("Экспорт инвентаря", "Export inventory"), exportInventory)

addSection(pTools, toolText("Статистика сессии", "Session statistics"))
local sessionSummaryLabel = toolMakeLabel(pTools, "", 96, TEXT)
local function refreshSessionSummary()
    local roles = getSessionRoleSummary()
    local roleLines = {}
    for _, item in ipairs(roles) do
        table.insert(roleLines, item.role .. ": " .. item.formatted)
    end
    sessionSummaryLabel.Text = table.concat({
        toolText("Время: ", "Time: ") .. toolFormatTime(getSessionDuration()),
        toolText("Раунды: ", "Rounds: ") .. sessionStats.roundsSeen,
        toolText("Монеты собрано: ", "Coins collected: ") .. sessionStats.coinsCollected,
        toolText("Смерти игроков: ", "Observed deaths: ") .. sessionStats.deathsSeen,
        table.concat(roleLines, "\n"),
    }, "\n")
end
addButton(pTools, toolText("Экспорт отчёта сессии", "Export session report"), exportSessionReport)
addButton(pTools, toolText("Сбросить статистику", "Reset statistics"), function()
    resetSessionStats()
    refreshSessionSummary()
end)

addSection(pTools, toolText("Уведомления", "Notifications"))
notificationCountLabel = toolMakeLabel(pTools, toolText("Непрочитано: 0", "Unread: 0"), 20, DIM)
notificationRows = toolMakeScroll(pTools, 160)
local notificationButtons = Instance.new("Frame")
notificationButtons.Size = UDim2.new(1, 0, 0, 32)
notificationButtons.BackgroundTransparency = 1
notificationButtons.Parent = pTools
local notificationButtonsLayout = Instance.new("UIListLayout")
notificationButtonsLayout.FillDirection = Enum.FillDirection.Horizontal
notificationButtonsLayout.Padding = UDim.new(0, 4)
notificationButtonsLayout.Parent = notificationButtons
local notificationRefreshButton = Instance.new("TextButton")
notificationRefreshButton.Size = UDim2.new(0.34, -3, 1, 0)
notificationRefreshButton.BackgroundColor3 = ITEM
notificationRefreshButton.Text = toolText("Обновить", "Refresh")
notificationRefreshButton.Font = Enum.Font.GothamMedium
notificationRefreshButton.TextSize = 10
notificationRefreshButton.TextColor3 = TEXT
notificationRefreshButton.Parent = notificationButtons
corner(notificationRefreshButton, 6)
notificationRefreshButton.MouseButton1Click:Connect(function()
    markAllNotificationsRead()
    filterNotifications(notificationFilter)
end)
local notificationClearButton = Instance.new("TextButton")
notificationClearButton.Size = UDim2.new(0.32, -3, 1, 0)
notificationClearButton.BackgroundColor3 = ITEM
notificationClearButton.Text = toolText("Очистить", "Clear")
notificationClearButton.Font = Enum.Font.GothamMedium
notificationClearButton.TextSize = 10
notificationClearButton.TextColor3 = TEXT
notificationClearButton.Parent = notificationButtons
corner(notificationClearButton, 6)
notificationClearButton.MouseButton1Click:Connect(function()
    clearToolNotifications()
    filterNotifications("All")
end)
local notificationExportButton = Instance.new("TextButton")
notificationExportButton.Size = UDim2.new(0.34, -3, 1, 0)
notificationExportButton.BackgroundColor3 = ITEM
notificationExportButton.Text = toolText("Экспорт", "Export")
notificationExportButton.Font = Enum.Font.GothamMedium
notificationExportButton.TextSize = 10
notificationExportButton.TextColor3 = TEXT
notificationExportButton.Parent = notificationButtons
corner(notificationExportButton, 6)
notificationExportButton.MouseButton1Click:Connect(exportNotificationLog)

addSection(pTools, toolText("Профили настроек", "Settings profiles"))
profileNameBox = toolMakeInput(pTools, toolText("Название профиля", "Profile name"), "MM2 Profile")
profileStatusLabel = toolMakeLabel(pTools, toolText("Активный профиль: 1", "Active profile: 1"), 20, DIM)
for slot = 1, profileSlots do
    local currentSlot = slot
    local button = addButton(pTools, toolText("Профиль ", "Profile ") .. slot, function()
        activeProfileSlot = currentSlot
        refreshProfileButtons()
        local ok, reason = loadProfile(currentSlot)
        setStatus(ok and toolText("Профиль загружен", "Profile loaded") or toolText("Не удалось загрузить профиль: ", "Could not load profile: ") .. tostring(reason), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
    end)
    profileButtons[currentSlot] = button
end
addButton(pTools, toolText("Сохранить выбранный профиль", "Save selected profile"), function()
    local ok, reason = saveProfile(activeProfileSlot)
    setStatus(ok and toolText("Профиль сохранён", "Profile saved") or tostring(reason), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
    refreshProfileButtons()
end, ACCENT)
addButton(pTools, toolText("Удалить выбранный профиль", "Delete selected profile"), function()
    local ok, reason = deleteProfile(activeProfileSlot)
    setStatus(ok and toolText("Профиль удалён", "Profile deleted") or tostring(reason), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(232, 176, 78))
end, Color3.fromRGB(145, 55, 65))
addButton(pTools, toolText("Экспорт профиля в JSON", "Export profile as JSON"), exportCurrentProfile)
addButton(pTools, toolText("Импорт JSON из файла", "Import JSON from file"), importCurrentProfile)

addSection(pTools, toolText("Горячие клавиши", "Hotkeys"))
local hotkeyHint = toolMakeLabel(pTools, toolText("Нажми кнопку рядом с действием, затем нужную клавишу. Esc отменяет.", "Click an action, then press a key. Esc cancels."), 34, DIM)
for _, action in ipairs(hotkeyActionOrder) do
    local button = addButton(pTools, action .. " — " .. hotkeyBindings[action], function()
        beginHotkeyCapture(action)
    end)
    hotkeyButtons[action] = button
end
addButton(pTools, toolText("Сохранить горячие клавиши", "Save hotkeys"), function()
    local ok, err = saveHotkeys()
    setStatus(ok and toolText("Горячие клавиши сохранены", "Hotkeys saved") or tostring(err), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(228, 96, 106))
end)
addButton(pTools, toolText("Загрузить горячие клавиши", "Load hotkeys"), function()
    local ok = loadHotkeys()
    refreshHotkeyButtons()
    setStatus(ok and toolText("Горячие клавиши загружены", "Hotkeys loaded") or toolText("Файл клавиш не найден", "Hotkey file not found"), ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(232, 176, 78))
end)

addSection(pTools, toolText("Темы интерфейса", "Interface themes"))
for index, theme in ipairs(themePresets) do
    local themeIndex = index
    local button = addButton(pTools, "🎨  " .. theme.name, function()
        applyTheme(themeIndex)
    end)
    themeButtons[themeIndex] = button
end
addButton(pTools, toolText("Следующая тема", "Next theme"), cycleTheme)
addSlider(pTools, toolText("Масштаб окна (%)", "Window scale (%)"), 65, 125, 100, function(value)
    setWindowScale(value / 100)
end)
addSlider(pTools, toolText("Прозрачность окна (%)", "Window transparency (%)"), 0, 60, 22, function(value)
    setWindowOpacity(value)
end)

addSection(pTools, toolText("Производительность", "Performance"))
local performanceSummaryLabel = toolMakeLabel(pTools, "", 72, TEXT)
local function refreshPerformanceSummary()
    local snapshot = getPerformanceSnapshot()
    performanceSummaryLabel.Text = string.format(
        "FPS: %.1f (min %.1f / max %.1f)\nPing: %.0f ms · median %.0f ms\nMemory: %.1f MB\nMode: %s",
        snapshot.fpsAverage,
        snapshot.fpsMinimum,
        snapshot.fpsMaximum,
        snapshot.ping,
        snapshot.pingMedian,
        snapshot.memory,
        snapshot.mode
    )
end
addToggle(pTools, toolText("Авто-оптимизация обновлений", "Auto-optimize refresh"), false, function(value)
    setAutoOptimize(value)
end)
addButton(pTools, toolText("Обновить показатели", "Refresh performance"), function()
    refreshPerformanceSummary()
end)
addButton(pTools, toolText("Экспорт отчёта производительности", "Export performance report"), exportPerformanceReport)

addSection(pTools, toolText("Диагностика", "Diagnostics"))
diagnosticSummary = toolMakeLabel(pTools, toolText("Диагностика ещё не запускалась", "Diagnostics have not run yet"), 22, DIM)
diagnosticRows = toolMakeScroll(pTools, 150)
addButton(pTools, toolText("Проверить возможности Solara", "Check Solara capabilities"), runDiagnostics, ACCENT)
addButton(pTools, toolText("Тест записи / чтения файла", "Test file read / write"), function()
    local ok, message = testFileAccess()
    setStatus(message, ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(232, 176, 78))
end)
addButton(pTools, toolText("Тест буфера обмена", "Test clipboard"), function()
    local ok, message = testClipboardAccess()
    setStatus(message, ok and Color3.fromRGB(74, 200, 140) or Color3.fromRGB(232, 176, 78))
end)
addButton(pTools, toolText("Экспорт диагностики", "Export diagnostics"), exportDiagnostics)
addButton(pTools, toolText("Экспорт сводки раунда", "Export round summary"), exportRoundSummary)

-- ───────────────────────────────────────────────────────────────────────────
-- 15. ОБНОВЛЕНИЕ И СОБЫТИЯ НОВОГО МОДУЛЯ
-- ───────────────────────────────────────────────────────────────────────────

local toolsLastPlayerRefresh = 0
local toolsPlayerRefreshInterval = 1.25
local toolsLastMonitorTick = os.clock()
local toolsMonitorAccumulator = 0
local toolsLastNotificationRender = 0
local toolsLastInventoryRefresh = 0
local toolsLastMapRefresh = 0

local toolPlayerConnections = {}
local function onPlayerCharacterAdded(player, character)
    if hubClosed then return end
    task.spawn(function()
        local humanoid = character:WaitForChild("Humanoid", 10)
        if humanoid and not hubClosed then
            local deathConnection = humanoid.Died:Connect(function()
                if hubClosed then return end
                sessionStats.deathsSeen += 1
                addToolNotification("Death", player.Name .. " died", "Character.Died event", true)
            end)
            table.insert(externalConnections, deathConnection)
        end
        if playerMarkers[player] then
            task.wait(0.25)
            addPlayerMarker(player)
        end
    end)
end

local function onPlayerAdded(player)
    addToolNotification("Player", player.Name .. " joined", "PlayerAdded event", true)
    if player.Character then
        onPlayerCharacterAdded(player, player.Character)
    end
    if toolPlayerConnections[player] then
        pcall(function() toolPlayerConnections[player]:Disconnect() end)
    end
    toolPlayerConnections[player] = player.CharacterAdded:Connect(function(character)
        onPlayerCharacterAdded(player, character)
    end)
    refreshPlayerBrowser()
end

local function onPlayerRemoving(player)
    if toolPlayerConnections[player] then
        pcall(function() toolPlayerConnections[player]:Disconnect() end)
        toolPlayerConnections[player] = nil
    end
    addToolNotification("Player", player.Name .. " left", "PlayerRemoving event", true)
    removePlayerMarker(player)
    watchedPlayers[player.UserId] = nil
    favoritePlayers[player.UserId] = nil
    friendStatusCache[player.UserId] = nil
    roundMonitor.playerHealth[player.UserId] = nil
    roundMonitor.playerRoles[player.UserId] = nil
    if selectedToolPlayer == player then
        selectToolPlayer(nil)
    end
    refreshPlayerBrowser()
end

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= lp then
        if player.Character then
            onPlayerCharacterAdded(player, player.Character)
        end
        toolPlayerConnections[player] = player.CharacterAdded:Connect(function(character)
            onPlayerCharacterAdded(player, character)
        end)
    end
end

conns.toolsPlayerAdded = Players.PlayerAdded:Connect(onPlayerAdded)
conns.toolsPlayerRemoving = Players.PlayerRemoving:Connect(onPlayerRemoving)
conns.toolsHotkeys = UserInputService.InputBegan:Connect(handleHotkeyInput)

conns.toolsUpdate = RunService.Heartbeat:Connect(function(dt)
    if hubClosed then
        return
    end
    samplePerformance(dt)
    toolsMonitorAccumulator += dt
    if toolsMonitorAccumulator >= 1 then
        toolsMonitorAccumulator = 0
        updateRoundMonitor()
        if hudVisible then
            if os.clock() - hudLastUpdate >= hudUpdateInterval then
                hudLastUpdate = os.clock()
                updateHud()
            end
        end
        if worldMarkerEnabled and os.clock() - toolsLastMapRefresh >= (performanceState.mode == "Reduced" and 5 or 2) then
            toolsLastMapRefresh = os.clock()
            updateWorldMarkers()
        end
        if os.clock() - toolsLastPlayerRefresh >= toolsPlayerRefreshInterval then
            toolsLastPlayerRefresh = os.clock()
            if tabs["Инструменты"] and tabs["Инструменты"].page.Visible then
                refreshPlayerBrowser()
                updatePlayerMarkerLabels()
            end
        end
        if tabs["Инструменты"] and tabs["Инструменты"].page.Visible then
            refreshSessionSummary()
            if os.clock() - toolsLastNotificationRender >= 2 then
                toolsLastNotificationRender = os.clock()
                filterNotifications(notificationFilter)
            end
            if os.clock() - toolsLastInventoryRefresh >= 3 then
                toolsLastInventoryRefresh = os.clock()
                refreshInventoryPanel()
            end
            refreshPerformanceSummary()
        end
    end
end)

conns.toolsGuiDestroying = gui.Destroying:Connect(function()
    clearPlayerMarkers()
    clearWorldMarkers()
    clearWaypoints()
    toolSafeDestroy(waypointFolder)
    toolSafeDestroy(playerMarkerFolder)
    toolSafeDestroy(worldMarkerFolder)
end)

local baseShutdownHub = shutdownHub
shutdownHub = function()
    if baseShutdownHub then
        baseShutdownHub()
    end
    for player, connection in pairs(toolPlayerConnections) do
        pcall(function() connection:Disconnect() end)
        toolPlayerConnections[player] = nil
    end
    toolSafeDestroy(waypointFolder)
end

-- Первоначальные значения и локальные уведомления.
clearRoundMonitor()
refreshPlayerBrowser()
refreshWaypointRows()
refreshInventoryPanel()
refreshSessionSummary()
filterNotifications("All")
refreshHotkeyButtons()
refreshProfileButtons()
recordSessionEvent("Hub", "Extended toolkit initialized")
addToolNotification("Hub", "MM2 Hub v4", toolText("Дополнительные инструменты загружены", "Extended tools loaded"), true)
runDiagnostics()

-- Перехват события сбора монеты в основном цикле обновляет эту статистику.
-- Значение увеличивается только при исчезновении выбранного объекта Coin_Server.

tabs["Combat"].page.Visible = true
tabs["Combat"].btn.BackgroundTransparency = 0.3
tabs["Combat"].btn.TextColor3 = TEXT

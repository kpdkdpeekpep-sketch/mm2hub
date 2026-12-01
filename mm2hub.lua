-- MM2 HUB COMBINED EDITION
-- Combines the original mm2hub.lua with the loader's startup diagnostics.
-- This is the full standalone hub: run this complete file directly in the executor.
-- No second loader.lua file is needed when running the complete file.
do
local function startupReport(message)
local line = "[MM2 Hub] " .. tostring(message)
if type(warn) == "function" then
warn(line)
elseif type(print) == "function" then
print(line)
end
end
local ok, err = pcall(function()
assert(game ~= nil, "Roblox game context is unavailable")
assert(type(game.GetService) == "function", "game:GetService is unavailable")
local players = game:GetService("Players")
assert(players ~= nil, "Players service is unavailable")
assert(players.LocalPlayer ~= nil, "LocalPlayer is unavailable; run from a client executor")
assert(workspace ~= nil, "Workspace is unavailable")
end)
if not ok then
startupReport("startup check failed: " .. tostring(err))
return
end
startupReport("startup checks passed; starting standalone hub")
end
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local lp = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local TOUCH_DEVICE = UserInputService.TouchEnabled
local function currentViewport()
local camera = workspace.CurrentCamera
return camera and camera.ViewportSize or Vector2.new(1280, 720)
end
local COMPAT = (function()
local function getValue(name)
local value
if type(getgenv) == "function" then
local ok, env = pcall(getgenv)
if ok and type(env) == "table" then pcall(function() value = env[name] end) end
end
if value == nil then pcall(function() value = _G[name] end) end
return value
end
local function getFunction(name)
local value = getValue(name)
return type(value) == "function" and value or nil
end
local function getNested(rootName, key)
local root = getValue(rootName)
if type(root) == "table" and type(root[key]) == "function" then
return root[key], root
end
return nil, root
end
local requestFn = getFunction("request") or getFunction("http_request")
local requestOwner
if not requestFn then requestFn, requestOwner = getNested("syn", "request") end
if not requestFn then requestFn, requestOwner = getNested("http", "request") end
if not requestFn then requestFn, requestOwner = getNested("fluxus", "request") end
local api = {
writefile = getFunction("writefile"),
readfile = getFunction("readfile"),
isfile = getFunction("isfile"),
getcustomasset = getFunction("getcustomasset") or getFunction("getsynasset"),
gethui = getFunction("gethui"),
loadstring = getFunction("loadstring"),
hookmetamethod = getFunction("hookmetamethod"),
getnamecallmethod = getFunction("getnamecallmethod"),
firesignal = getFunction("firesignal"),
getconnections = getFunction("getconnections"),
setclipboard = getFunction("setclipboard") or getFunction("toclipboard") or getFunction("set_clipboard"),
isMobile = UserInputService.TouchEnabled and (not UserInputService.KeyboardEnabled or math.min(currentViewport().X, currentViewport().Y) <= 900),
hasTouch = UserInputService.TouchEnabled,
requestAvailable = requestFn ~= nil,
}
local rawFireTouch = getFunction("firetouchinterest") or getFunction("fireTouchInterest")
if rawFireTouch then
api.firetouchinterest = function(partA, partB, stateValue)
local ok = pcall(rawFireTouch, partA, partB, stateValue)
return ok
end
end
api.executorName = "Unknown"
api.executorVersion = ""
for _, detectorName in ipairs({"identifyexecutor", "getexecutorname"}) do
local detector = getFunction(detectorName)
if detector then
local ok, name, ver = pcall(detector)
if ok and type(name) == "string" and name ~= "" then
api.executorName = name
if type(ver) == "string" then api.executorVersion = ver end
break
end
end
end
local memStore
do
local holder = getValue("MM2HubMem")
if type(holder) ~= "table" then
holder = {}
if type(getgenv) == "function" then
pcall(function() getgenv().MM2HubMem = holder end)
end
pcall(function() _G.MM2HubMem = holder end)
end
memStore = holder
end
api.persistent = api.writefile ~= nil and api.readfile ~= nil
function api.fsWrite(path, data)
memStore[path] = data
if api.writefile then
return (pcall(api.writefile, path, data))
end
return false
end
function api.fsRead(path)
if memStore[path] ~= nil then return memStore[path] end
if api.readfile then
local okExists, exists = true, true
if api.isfile then okExists, exists = pcall(api.isfile, path) end
if okExists and exists then
local ok, data = pcall(api.readfile, path)
if ok and type(data) == "string" and data ~= "" then return data end
end
end
return nil
end
function api.fsDelete(path)
memStore[path] = nil
local del = getFunction("delfile")
if del then pcall(del, path) end
end
function api.httpGet(url)
local requestError
if requestFn then
local options = {Url = url, Method = "GET"}
local ok, response = pcall(requestFn, options)
if not ok and requestOwner then
ok, response = pcall(requestFn, requestOwner, options)
end
if ok then
if type(response) == "string" then return true, response end
if type(response) == "table" then
local body = response.Body or response.body or response.ResponseBody
local code = tonumber(response.StatusCode or response.Status or response.status_code)
if type(body) == "string" and (not code or code < 400)
and response.Success ~= false then
return true, body
end
requestError = "HTTP " .. tostring(code or "error")
else
requestError = "empty HTTP response"
end
else
requestError = tostring(response)
end
end
local ok, body = pcall(function() return game:HttpGet(url) end)
if ok then return true, body end
return false, requestError or tostring(body)
end
function api.report()
local httpMode = api.requestAvailable and "request" or "GameHttpGet fallback"
local function mark(value) return value and "OK" or "N/A" end
return string.format("%s | HTTP:%s T:%s F:%s A:%s H:%s",
api.executorName, httpMode, mark(api.firetouchinterest ~= nil),
mark(api.writefile ~= nil and api.readfile ~= nil),
mark(api.writefile ~= nil and api.getcustomasset ~= nil),
mark(api.hookmetamethod ~= nil and api.getnamecallmethod ~= nil))
end
return api
end)()
COMPAT.phoneLayoutActive = function()
if not TOUCH_DEVICE then return false end
local viewport = currentViewport()
return not UserInputService.KeyboardEnabled or math.min(viewport.X, viewport.Y) <= 900
end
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
["Совместимость"] = "Compatibility", ["Проверить executor / API"] = "Check executor / API",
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
["Совместимость"] = "Kompatibilität", ["Проверить executor / API"] = "Executor / API prüfen",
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
do
local extraEN = {
["Тач"] = "Touch", ["Тач-флинг"] = "Touch fling",
["Тач-флинг (касайся игроков)"] = "Touch fling (walk into players)",
["Авто-смерть"] = "Auto-death",
["Умирать, когда монеты больше не собрать"] = "Die when no more coins can be collected",
["Авто-смерть: умираю (больше не собрать монеты)"] = "Auto-death: dying (can't collect more coins)",
["Авто-смерть: жду следующий раунд"] = "Auto-death: waiting for next round",
["✔ Тач-флинг включён — касайся игроков"] = "✔ Touch fling on — bump into players",
["Тач-флинг выключен"] = "Touch fling off",
}
local extraDE = {
["Тач"] = "Touch", ["Тач-флинг"] = "Touch-Fling",
["Тач-флинг (касайся игроков)"] = "Touch-Fling (Spieler berühren)",
["Авто-смерть"] = "Auto-Tod",
["Умирать, когда монеты больше не собрать"] = "Sterben, wenn keine Münzen mehr einsammelbar sind",
["Авто-смерть: умираю (больше не собрать монеты)"] = "Auto-Tod: sterbe (keine Münzen mehr einsammelbar)",
["Авто-смерть: жду следующий раунд"] = "Auto-Tod: warte auf nächste Runde",
["✔ Тач-флинг включён — касайся игроков"] = "✔ Touch-Fling an — Spieler berühren",
["Тач-флинг выключен"] = "Touch-Fling aus",
}
for k, v in pairs(extraEN) do TRANSLATIONS.EN[k] = v end
for k, v in pairs(extraDE) do TRANSLATIONS.DE[k] = v end
end
do
local en = {
["Поиск игрока…"] = "Search player…", ["Флинг"] = "Fling",
["🎯  Флинг выбранного"] = "🎯  Fling selected", ["Луп-флинг выбранного"] = "Loop-fling selected",
["Сила флинга"] = "Fling power", ["Размер меню (%)"] = "Menu size (%)",
["Прозрачность меню (%)"] = "Menu opacity (%)",
["✖ Сначала выбери игрока в списке"] = "✖ Select a player in the list first",
}
local de = {
["Поиск игрока…"] = "Spieler suchen…", ["Флинг"] = "Fling",
["🎯  Флинг выбранного"] = "🎯  Ausgewählten wegschleudern", ["Луп-флинг выбранного"] = "Dauer-Fling auf Auswahl",
["Сила флинга"] = "Fling-Stärke", ["Размер меню (%)"] = "Menügröße (%)",
["Прозрачность меню (%)"] = "Menütransparenz (%)",
["✖ Сначала выбери игрока в списке"] = "✖ Zuerst einen Spieler in der Liste wählen",
}
for k, v in pairs(en) do TRANSLATIONS.EN[k] = v end
for k, v in pairs(de) do TRANSLATIONS.DE[k] = v end
end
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
local showPrefix = "Показывать: "
if value:sub(1, #showPrefix) == showPrefix then
local translatedPrefix = LANGUAGE == "EN" and "Show: " or "Anzeigen: "
return translatedPrefix .. tr(value:sub(#showPrefix + 1))
end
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
local LOADER_URL = ""
local cfg = {
killRange = 12,
flySpeed  = 60,
walkSpeed = 16,
jumpPower = 50,
flingTime = 1.2,
flingPower = 10,
flingRadius = 1.8,
flingLift   = 0.8,
flingOrbit  = 1.0,
uiScale    = 100,
uiAlpha    = 22,
dockSize   = 60,
dockPos    = {},
dockSide   = "RIGHT",
dockGap    = 8,
dockAlpha  = 25,
dockCompact = false,
dockHidden = {},
fov        = 200,
smooth     = 35,
predict    = 8,
shootDelay = 0.6,
farmSpeed  = 40,
sgSpeed    = 60,
animSpeed  = 10,
trollSpeed = 1000,
trollAnim  = 1000000,
blur       = 14,
voteRandom = false,
voteWords  = {"vote", "голос", "Голос"},
bgGradient = 1,
bgAlpha    = 45,
bgUrl      = "",
autoDie    = true,
}
local function fetchWithTimeout(url, timeout)
local done, ok, result = false, false, nil
task.spawn(function()
ok, result = COMPAT.httpGet(url)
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
COMPAT.getHRP = function(p)
local c = (p or lp).Character
return c and c:FindFirstChild("HumanoidRootPart")
end
COMPAT.getHum = function(p)
local c = (p or lp).Character
return c and c:FindFirstChildOfClass("Humanoid")
end
COMPAT.findTool = function(p, name)
local c, bp = p.Character, p:FindFirstChild("Backpack")
return (c and c:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
end
COMPAT.roleOf = function(p)
if COMPAT.findTool(p, "Knife") then return "Murderer" end
if COMPAT.findTool(p, "Gun") then return "Sheriff" end
return "Innocent"
end
COMPAT.findByRole = function(role)
for _, p in ipairs(Players:GetPlayers()) do
if p ~= lp and COMPAT.roleOf(p) == role and COMPAT.getHRP(p) then return p end
end
end
local HttpService = game:GetService("HttpService")
local SAVE_FILE = "MM2Hub_settings.json"
COMPAT.saveSettings = function()
if not COMPAT.writefile then return false end
local ok = pcall(function() COMPAT.writefile(SAVE_FILE, HttpService:JSONEncode(cfg)) end)
return ok
end
COMPAT.loadSettings = function()
if not (COMPAT.isfile and COMPAT.readfile) then return end
local existsOK, exists = pcall(COMPAT.isfile, SAVE_FILE)
if not existsOK or not exists then return end
pcall(function()
local data = HttpService:JSONDecode(COMPAT.readfile(SAVE_FILE))
for k, v in pairs(data) do
if cfg[k] ~= nil and type(cfg[k]) == type(v) then cfg[k] = v end
end
end)
end
COMPAT.loadSettings()
if type(cfg.dockHidden) ~= "table" then cfg.dockHidden = {} end
local FEATURE = {}
local FARM_ROTATION = CFrame.Angles(math.rad(90), 0, 0)
local farmOffsetMode = "Y-4"
COMPAT.getFarmOffset = function()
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
antiFling=false, antiKick=false, antiAfk=false, autoVote=false, touchFling=false, loopFling=false,
godlyVisual=false,
coinESP=false, coinEspDistance=true, roleTracers=false, aimFovCircle=false,
autoKnife=false, autoEquipGun=false, killAuraOnlyMurderer=false,
freezePosition=false, antiSit=false, lowGravity=false, hideLocalEffects=false,
loopRandomFling=false, flingBatchStop=false,
}
FEATURE.equipNamedTool = function(name)
local tool = COMPAT.findTool(lp, name)
local hum = COMPAT.getHum()
if not tool or not hum then return false end
if tool.Parent ~= lp.Character then
local ok = pcall(function() hum:EquipTool(tool) end)
return ok
end
return true
end
FEATURE.autoEquipTick = function()
if state.autoKnife then FEATURE.equipNamedTool("Knife") end
if state.autoEquipGun then FEATURE.equipNamedTool("Gun") end
end
local conns, flyObjs = {}, {}
local flinging = false
local shutdownHub
local hubClosed = false
local externalConnections = {}
COMPAT.keepConnection = function(connection)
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
gui.Name = "MM2HubV4"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local guiParent
if COMPAT.gethui then
local ok, result = pcall(COMPAT.gethui)
if ok then guiParent = result end
end
if not guiParent then
local ok, result = pcall(function() return game:GetService("CoreGui") end)
if ok then guiParent = result end
end
COMPAT.removePreviousHub = function(container)
if not container then return end
pcall(function()
for _, oldGui in ipairs(container:GetChildren()) do
if oldGui:IsA("ScreenGui") and (oldGui.Name == "MM2HubV3" or oldGui.Name == "MM2HubV4" or oldGui.Name == "MM2HubUltimate") then
oldGui:Destroy()
end
end
end)
end
COMPAT.removePreviousHub(guiParent)
local playerGui = lp:FindFirstChildOfClass("PlayerGui")
if playerGui ~= guiParent then COMPAT.removePreviousHub(playerGui) end
local parentOK = false
if guiParent then parentOK = pcall(function() gui.Parent = guiParent end) end
if not parentOK then
gui.Parent = lp:WaitForChild("PlayerGui")
end
gui.DisplayOrder = 9999
local espFolder = Instance.new("Folder")
espFolder.Name = "ESP"
espFolder.Parent = gui
COMPAT.corner = function(o, r)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, r or 8)
c.Parent = o
end
COMPAT.stroke = function(o, col, t)
if not o then return nil end
local ok, s = pcall(Instance.new, "UIStroke")
if not ok or not s then return nil end
local configured = pcall(function()
s.Color = col or Color3.fromRGB(60, 60, 80)
s.Thickness = t or 1
s.Parent = o
end)
if not configured then pcall(function() s:Destroy() end); return nil end
return s
end
COMPAT.tween = function(o, t, props)
if not o or type(props) ~= "table" then return nil end
local ok, animation = pcall(function()
return TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad), props)
end)
if ok and animation then pcall(function() animation:Play() end); return animation end
return nil
end
local REG = {toggles = {}, sliders = {}}
local languageChosen = false
local startupCancelled = false
do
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
langCard.Size = TOUCH_DEVICE and UDim2.new(0.94, 0, 0, 205) or UDim2.new(0, 430, 0, 215)
langCard.BackgroundColor3 = Color3.fromRGB(28, 28, 42)
langCard.BorderSizePixel = 0
langCard.ZIndex = 101
langCard.Parent = langScreen
COMPAT.corner(langCard, 14)
COMPAT.stroke(langCard, Color3.fromRGB(122, 100, 255), 1.5)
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
COMPAT.corner(langClose, 7)
langClose.MouseButton1Click:Connect(function()
startupCancelled = true
languageChosen = true
gui:Destroy()
end)
local flagSpecs = {
RU = {label = "РУССКИЙ · RU", image = "rbxassetid://133934946697167", x = TOUCH_DEVICE and 0.06 or 45},
EN = {label = "USA · ENGLISH", image = "rbxassetid://138400992166065", x = TOUCH_DEVICE and 0.52 or 245},
}
local function makeFlagChoice(code)
local spec = flagSpecs[code]
local hit = Instance.new("TextButton")
hit.Size = TOUCH_DEVICE and UDim2.new(0.42, 0, 0, 122) or UDim2.new(0, 140, 0, 130)
hit.Position = TOUCH_DEVICE and UDim2.new(spec.x, 0, 0, 65) or UDim2.new(0, spec.x, 0, 65)
hit.BackgroundColor3 = Color3.fromRGB(40, 40, 58)
hit.BackgroundTransparency = 0.25
hit.Text = ""
hit.AutoButtonColor = true
hit.ZIndex = 104
hit.Parent = langCard
COMPAT.corner(hit, 10)
COMPAT.stroke(hit, Color3.fromRGB(75, 75, 105), 1)
local flag = Instance.new("ImageLabel")
flag.AnchorPoint = Vector2.new(0.5, 0)
flag.Position = UDim2.new(0.5, 0, 0, 12)
flag.Size = TOUCH_DEVICE and UDim2.new(0.82, 0, 0, 58) or UDim2.new(0, 100, 0, 65)
flag.BackgroundTransparency = 1
flag.Image = spec.image
flag.ScaleType = Enum.ScaleType.Fit
flag.ZIndex = 105
flag.Parent = hit
local caption = Instance.new("TextLabel")
caption.Size = UDim2.new(1, -8, 0, 28)
caption.Position = UDim2.new(0, 4, 0, TOUCH_DEVICE and 82 or 88)
caption.BackgroundTransparency = 1
caption.Font = Enum.Font.GothamBold
caption.TextSize = TOUCH_DEVICE and 11 or 12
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
end
while not languageChosen do task.wait() end
if startupCancelled then return end
do
local RU = LANGUAGE == "RU"
local steps = RU and {
"Инициализация…", "Проверка executor…", "Подготовка интерфейса…", "Загрузка модулей…", "Почти готово…",
} or {
"Initializing…", "Checking executor…", "Preparing interface…", "Loading modules…", "Almost ready…",
}
local CYAN = Color3.fromRGB(90, 220, 255)
local screen = Instance.new("Frame")
screen.Name = "Loading"
screen.Size = UDim2.fromScale(1, 1)
screen.BackgroundColor3 = Color3.new(1, 1, 1)
screen.BorderSizePixel = 0
screen.ZIndex = 200
screen.Parent = gui
local bgGrad = Instance.new("UIGradient")
bgGrad.Rotation = 60
bgGrad.Color = ColorSequence.new(Color3.fromRGB(36, 26, 78), Color3.fromRGB(6, 6, 14))
bgGrad.Parent = screen
local card = Instance.new("Frame")
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.fromScale(0.5, 0.5)
card.Size = UDim2.new(0, 320, 0, 240)
card.BackgroundTransparency = 1
card.ZIndex = 201
card.Parent = screen
local cardScale = Instance.new("UIScale")
cardScale.Scale = 0.88
cardScale.Parent = card
COMPAT.tween(cardScale, 0.45, {Scale = 1})
local ring = Instance.new("Frame")
ring.AnchorPoint = Vector2.new(0.5, 0)
ring.Position = UDim2.new(0.5, 0, 0, 0)
ring.Size = UDim2.new(0, 112, 0, 112)
ring.BackgroundTransparency = 1
ring.ZIndex = 202
ring.Parent = card
COMPAT.corner(ring, 56)
local ringStroke = Instance.new("UIStroke")
ringStroke.Thickness = 3
ringStroke.Color = Color3.new(1, 1, 1)
ringStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
ringStroke.Parent = ring
local ringGrad = Instance.new("UIGradient")
ringGrad.Color = ColorSequence.new(ACCENT, CYAN)
ringGrad.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(0.55, 0.15),
NumberSequenceKeypoint.new(0.75, 1),
NumberSequenceKeypoint.new(1, 1),
})
ringGrad.Parent = ringStroke
local logo = Instance.new("ImageLabel")
logo.AnchorPoint = Vector2.new(0.5, 0.5)
logo.Position = UDim2.new(0.5, 0, 0, 56)
logo.Size = UDim2.new(0, 64, 0, 64)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://116847077757992"
logo.ScaleType = Enum.ScaleType.Fit
logo.ZIndex = 203
logo.Parent = card
local logoScale = Instance.new("UIScale")
logoScale.Parent = logo
TweenService:Create(logoScale,
TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{Scale = 1.1}):Play()
local ttl = Instance.new("TextLabel")
ttl.Position = UDim2.new(0, 0, 0, 128)
ttl.Size = UDim2.new(1, 0, 0, 34)
ttl.BackgroundTransparency = 1
ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 26
ttl.TextColor3 = Color3.fromRGB(245, 245, 255)
ttl.RichText = true
ttl.Text = "MM2 HUB  <font color='#c6a9ff'>V4</font>"
ttl.ZIndex = 203
ttl.Parent = card
local status = Instance.new("TextLabel")
status.Position = UDim2.new(0, 0, 0, 166)
status.Size = UDim2.new(1, 0, 0, 18)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextColor3 = DIM
status.Text = steps[1]
status.ZIndex = 203
status.Parent = card
local track = Instance.new("Frame")
track.AnchorPoint = Vector2.new(0.5, 0)
track.Position = UDim2.new(0.5, 0, 0, 198)
track.Size = UDim2.new(0, 280, 0, 6)
track.BackgroundColor3 = Color3.fromRGB(52, 48, 84)
track.BorderSizePixel = 0
track.ZIndex = 203
track.Parent = card
COMPAT.corner(track, 3)
local fillBar = Instance.new("Frame")
fillBar.Size = UDim2.new(0, 0, 1, 0)
fillBar.BackgroundColor3 = Color3.new(1, 1, 1)
fillBar.BorderSizePixel = 0
fillBar.ZIndex = 204
fillBar.Parent = track
COMPAT.corner(fillBar, 3)
local fillGrad = Instance.new("UIGradient")
fillGrad.Color = ColorSequence.new(ACCENT, CYAN)
fillGrad.Parent = fillBar
local pct = Instance.new("TextLabel")
pct.Position = UDim2.new(0, 0, 0, 212)
pct.Size = UDim2.new(1, 0, 0, 18)
pct.BackgroundTransparency = 1
pct.Font = Enum.Font.GothamBold
pct.TextSize = 12
pct.TextColor3 = ACCENT
pct.Text = "0%"
pct.ZIndex = 203
pct.Parent = card
local spin = RunService.RenderStepped:Connect(function()
ringGrad.Rotation = (os.clock() * 260) % 360
end)
local t0, dur = os.clock(), 2.4
while true do
local a = math.clamp((os.clock() - t0) / dur, 0, 1)
local e = a * a * (3 - 2 * a)
fillBar.Size = UDim2.new(e, 0, 1, 0)
pct.Text = math.floor(e * 100) .. "%"
status.Text = steps[math.min(#steps, 1 + math.floor(e * #steps))]
if a >= 1 then break end
RunService.RenderStepped:Wait()
end
pct.Text = "100%"
task.wait(0.25)
local fadeInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quad)
for _, d in ipairs(screen:GetDescendants()) do
local props
if d:IsA("TextLabel") then props = {TextTransparency = 1}
elseif d:IsA("ImageLabel") then props = {ImageTransparency = 1}
elseif d:IsA("UIStroke") then props = {Transparency = 1}
elseif d:IsA("Frame") then props = {BackgroundTransparency = 1} end
if props then TweenService:Create(d, fadeInfo, props):Play() end
end
TweenService:Create(screen, fadeInfo, {BackgroundTransparency = 1}):Play()
task.wait(0.5)
spin:Disconnect()
screen:Destroy()
end
local win = Instance.new("Frame")
win.Size = UDim2.new(0, 520, 0, 380)
win.Position = UDim2.new(0.5, -260, 0.5, -190)
win.BackgroundColor3 = Color3.fromRGB(18, 17, 29)
win.BackgroundTransparency = math.clamp((tonumber(cfg.uiAlpha) or 22) / 100, 0, 0.72)
win.BorderSizePixel = 0
win.ClipsDescendants = true
win.Visible = false
win.ZIndex = 1
win.Parent = gui
COMPAT.corner(win, 15)
do
local windowStroke = COMPAT.stroke(win, Color3.fromRGB(108, 91, 190), 1.35)
if windowStroke then windowStroke.Transparency = 0.22 end
local windowGradient = Instance.new("UIGradient")
windowGradient.Rotation = 125
windowGradient.Color = ColorSequence.new(Color3.fromRGB(28, 24, 45), Color3.fromRGB(16, 17, 27))
windowGradient.Parent = win
end
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 38)
top.BackgroundColor3 = Color3.fromRGB(37, 31, 62)
top.BorderSizePixel = 0
top.ZIndex = 3
top.Parent = win
COMPAT.corner(top, 15)
do
local topGradient = Instance.new("UIGradient")
topGradient.Rotation = 0
topGradient.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(69, 48, 122)), ColorSequenceKeypoint.new(0.52, Color3.fromRGB(42, 37, 78)), ColorSequenceKeypoint.new(1, Color3.fromRGB(27, 31, 49))})
topGradient.Parent = top
end
local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 12)
topFix.Position = UDim2.new(0, 0, 1, -12)
topFix.BackgroundColor3 = PANEL
topFix.BorderSizePixel = 0
topFix.Parent = top
do
local topAccent = Instance.new("Frame")
topAccent.Name = "AccentLine"
topAccent.Position = UDim2.new(0, 0, 1, -2)
topAccent.Size = UDim2.new(1, 0, 0, 2)
topAccent.BackgroundColor3 = Color3.fromRGB(164, 129, 255)
topAccent.BorderSizePixel = 0
topAccent.Parent = top
local topAccentGradient = Instance.new("UIGradient")
topAccentGradient.Color = ColorSequence.new(Color3.fromRGB(104, 87, 255), Color3.fromRGB(72, 221, 255))
topAccentGradient.Parent = topAccent
end
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = TEXT
title.Text = "MM2 HUB  <font color='#c6a9ff'>V4</font>"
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
COMPAT.corner(b, 7)
return b
end
local closeBtn = headBtn("✕", -34, Color3.fromRGB(200, 70, 80))
local hideBtn  = headBtn("–", -66, ITEM)
do
local dragging, startPos, startMouse
top.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch then
dragging, startMouse, startPos = true, i.Position, win.Position
end
end)
COMPAT.keepConnection(UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - startMouse
win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end))
COMPAT.keepConnection(UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end))
end
local side = Instance.new("ScrollingFrame")
side.ScrollBarThickness = TOUCH_DEVICE and 3 or 0
side.Active = true
side.ZIndex = 2
side.AutomaticCanvasSize = Enum.AutomaticSize.Y
side.CanvasSize = UDim2.new()
side.Size = UDim2.new(0, 120, 1, -50)
side.Position = UDim2.new(0, 8, 0, 44)
side.BackgroundColor3 = PANEL
side.BorderSizePixel = 0
side.Parent = win
COMPAT.corner(side, 11)
do
local sideGradient = Instance.new("UIGradient")
sideGradient.Rotation = 90
sideGradient.Color = ColorSequence.new(Color3.fromRGB(35, 32, 54), Color3.fromRGB(24, 25, 38))
sideGradient.Parent = side
local sideStroke = Instance.new("UIStroke")
sideStroke.Color = Color3.fromRGB(100, 88, 143)
sideStroke.Transparency = 0.82
sideStroke.Thickness = 1
sideStroke.Parent = side
end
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
content.ZIndex = 2
content.Parent = win
local tabs = {}
local function createTab(name, icon)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, 0, 0, TOUCH_DEVICE and 42 or 32)
btn.BackgroundColor3 = ITEM
btn.BackgroundTransparency = 1
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = TOUCH_DEVICE and 11 or 13
btn.TextColor3 = DIM
btn.TextTruncate = Enum.TextTruncate.AtEnd
btn.Text = icon .. "  " .. tr(name)
btn.TextXAlignment = Enum.TextXAlignment.Left
btn.TextYAlignment = Enum.TextYAlignment.Center
btn.AutoButtonColor = false
btn.Parent = side
COMPAT.corner(btn, 8)
local pad = Instance.new("UIPadding", btn)
pad.PaddingLeft = UDim.new(0, 10)
local page = Instance.new("ScrollingFrame")
page.Size = UDim2.new(1, 0, 1, 0)
page.BackgroundTransparency = 1
page.BorderSizePixel = 0
page.ScrollBarThickness = TOUCH_DEVICE and 5 or 3
page.ScrollBarImageColor3 = ACCENT
page.Active = true
page.AutomaticCanvasSize = Enum.AutomaticSize.Y
page.CanvasSize = UDim2.new()
page.Visible = false
page.Parent = content
local l = Instance.new("UIListLayout", page)
l.Padding = UDim.new(0, 6)
local pp = Instance.new("UIPadding", page)
pp.PaddingTop = UDim.new(0, 3)
pp.PaddingBottom = UDim.new(0, 8)
pp.PaddingLeft = UDim.new(0, 2)
pp.PaddingRight = UDim.new(0, 7)
local bar = Instance.new("Frame")
bar.AnchorPoint = Vector2.new(0, 0.5)
bar.Position = UDim2.new(0, -8, 0.5, 0)
bar.Size = UDim2.new(0, 3, 0.55, 0)
bar.BackgroundColor3 = ACCENT
bar.BackgroundTransparency = 1
bar.BorderSizePixel = 0
bar.Parent = btn
COMPAT.corner(bar, 2)
tabs[name] = {btn = btn, page = page, bar = bar}
btn.MouseEnter:Connect(function()
if not page.Visible then COMPAT.tween(btn, 0.12, {BackgroundTransparency = 0.75}) end
end)
btn.MouseLeave:Connect(function()
if not page.Visible then COMPAT.tween(btn, 0.12, {BackgroundTransparency = 1}) end
end)
btn.MouseButton1Click:Connect(function()
for _, t in pairs(tabs) do
t.page.Visible = false
COMPAT.tween(t.btn, 0.15, {BackgroundTransparency = 1, TextColor3 = DIM})
COMPAT.tween(t.bar, 0.15, {BackgroundTransparency = 1})
end
page.Visible = true
COMPAT.tween(btn, 0.15, {BackgroundTransparency = 0.3, TextColor3 = TEXT})
COMPAT.tween(bar, 0.15, {BackgroundTransparency = 0})
end)
return page
end
COMPAT.addSection = function(page, text)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1, 0, 0, 24)
holder.BackgroundTransparency = 1
holder.Parent = page
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, 0, 0, 20)
l.BackgroundTransparency = 1
l.Font = Enum.Font.GothamBold
l.TextSize = 11
l.TextColor3 = Color3.fromRGB(177, 154, 255)
l.TextXAlignment = Enum.TextXAlignment.Left
l.Text = string.upper(tr(text))
l.Parent = holder
local line = Instance.new("Frame")
line.Position = UDim2.new(0, 0, 1, -2)
line.Size = UDim2.new(1, 0, 0, 1)
line.BackgroundColor3 = ACCENT
line.BackgroundTransparency = 0.65
line.BorderSizePixel = 0
line.Parent = holder
local lg = Instance.new("UIGradient")
lg.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 1),
})
lg.Parent = line
end
COMPAT.addToggle = function(page, text, default, callback)
local row = Instance.new("TextButton")
row.Size = UDim2.new(1, 0, 0, TOUCH_DEVICE and 44 or 36)
row.BackgroundColor3 = ITEM
row.Text = ""
row.AutoButtonColor = false
row.Parent = page
COMPAT.corner(row, 9)
local rowStroke = Instance.new("UIStroke")
rowStroke.Color = Color3.fromRGB(112, 101, 156)
rowStroke.Thickness = 1
rowStroke.Transparency = 0.86
rowStroke.Parent = row
row.MouseEnter:Connect(function() if not TOUCH_DEVICE then COMPAT.tween(rowStroke, 0.12, {Transparency = 0.56}) end end)
row.MouseLeave:Connect(function() COMPAT.tween(rowStroke, 0.12, {Transparency = 0.86}) end)
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1, -60, 1, 0)
lbl.Position = UDim2.new(0, 12, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = TOUCH_DEVICE and 12 or 13
lbl.TextColor3 = TEXT
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.TextTruncate = Enum.TextTruncate.AtEnd
lbl.Text = tr(text)
lbl.Parent = row
local pill = Instance.new("Frame")
pill.Size = UDim2.new(0, 38, 0, 20)
pill.Position = UDim2.new(1, -50, 0.5, -10)
pill.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
pill.Parent = row
COMPAT.corner(pill, 10)
local knob = Instance.new("Frame")
knob.Size = UDim2.new(0, 16, 0, 16)
knob.Position = UDim2.new(0, 2, 0.5, -8)
knob.BackgroundColor3 = Color3.new(1, 1, 1)
knob.Parent = pill
COMPAT.corner(knob, 8)
local on = false
local function set(v, silent)
on = v
COMPAT.tween(pill, 0.15, {BackgroundColor3 = on and ACCENT or Color3.fromRGB(70, 70, 90)})
COMPAT.tween(knob, 0.15, {Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)})
COMPAT.tween(lbl, 0.15, {TextColor3 = on and Color3.fromRGB(196, 184, 255) or TEXT})
if not silent then callback(on) end
end
row.Activated:Connect(function() set(not on) end)
if default then set(true) end
REG.toggles[text] = {set = set, get = function() return on end}
return set
end
COMPAT.addSlider = function(page, text, min, max, default, callback)
local row = Instance.new("Frame")
row.Size = UDim2.new(1, 0, 0, TOUCH_DEVICE and 58 or 50)
row.BackgroundColor3 = ITEM
row.Parent = page
COMPAT.corner(row, 8)
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1, -70, 0, 24)
lbl.Position = UDim2.new(0, 12, 0, 2)
lbl.BackgroundTransparency = 1
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = TOUCH_DEVICE and 12 or 13
lbl.TextColor3 = TEXT
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.TextTruncate = Enum.TextTruncate.AtEnd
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
bar.Size = UDim2.new(1, -24, 0, TOUCH_DEVICE and 8 or 6)
bar.Position = UDim2.new(0, 12, 0, TOUCH_DEVICE and 40 or 34)
bar.Active = true
bar.BackgroundColor3 = Color3.fromRGB(65, 65, 85)
bar.Parent = row
COMPAT.corner(bar, 3)
local fill = Instance.new("Frame")
fill.BackgroundColor3 = ACCENT
fill.Size = UDim2.new(0, 0, 1, 0)
fill.Parent = bar
COMPAT.corner(fill, 3)
local current = default
local knob = Instance.new("Frame")
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Size = TOUCH_DEVICE and UDim2.new(0, 18, 0, 18) or UDim2.new(0, 12, 0, 12)
knob.BackgroundColor3 = Color3.new(1, 1, 1)
knob.BorderSizePixel = 0
knob.ZIndex = 2
knob.Parent = bar
COMPAT.corner(knob, 6)
local function setValue(v)
v = math.clamp(math.floor(v + 0.5), min, max)
val.Text = tostring(v)
local rel = (v - min) / (max - min)
fill.Size = UDim2.new(rel, 0, 1, 0)
knob.Position = UDim2.new(rel, 0, 0.5, 0)
current = v
callback(v)
end
setValue(default)
REG.sliders[text] = {set = setValue, get = function() return current end}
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
COMPAT.keepConnection(UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
or i.UserInputType == Enum.UserInputType.Touch) then fromInput(i.Position.X) end
end))
COMPAT.keepConnection(UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end))
return setValue
end
COMPAT.addButton = function(page, text, callback, color)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, 0, 0, TOUCH_DEVICE and 44 or 34)
b.BackgroundColor3 = color or ITEM
b.Font = Enum.Font.GothamSemibold
b.TextSize = TOUCH_DEVICE and 12 or 13
b.TextColor3 = TEXT
b.Text = tr(text)
b.AutoButtonColor = true
b.Parent = page
COMPAT.corner(b, 9)
local buttonStroke = Instance.new("UIStroke")
buttonStroke.Color = color or Color3.fromRGB(105, 94, 151)
buttonStroke.Thickness = 1
buttonStroke.Transparency = 0.76
buttonStroke.Parent = b
b.MouseEnter:Connect(function() if not TOUCH_DEVICE then COMPAT.tween(buttonStroke, 0.12, {Transparency = 0.3}) end end)
b.MouseLeave:Connect(function() COMPAT.tween(buttonStroke, 0.12, {Transparency = 0.76}) end)
local pressScale = Instance.new("UIScale")
pressScale.Parent = b
b.MouseButton1Down:Connect(function() COMPAT.tween(pressScale, 0.08, {Scale = 0.96}) end)
b.MouseButton1Up:Connect(function() COMPAT.tween(pressScale, 0.12, {Scale = 1}) end)
b.MouseLeave:Connect(function() COMPAT.tween(pressScale, 0.12, {Scale = 1}) end)
b.Activated:Connect(function() callback(b) end)
return b
end
local function killAuraTick()
local myHRP, hum = COMPAT.getHRP(), COMPAT.getHum()
if not myHRP or not hum then return end
local character = lp.Character
local knife = character and character:FindFirstChild("Knife")
if not knife then
local backpack = lp:FindFirstChildOfClass("Backpack") or lp:FindFirstChild("Backpack")
local bpKnife = backpack and backpack:FindFirstChild("Knife")
if bpKnife then pcall(function() hum:EquipTool(bpKnife) end); knife = bpKnife end
end
if not knife then return end
for _, p in ipairs(Players:GetPlayers()) do
local h, t = COMPAT.getHum(p), COMPAT.getHRP(p)
if p ~= lp and h and t and h.Health > 0
and (not state.killAuraOnlyMurderer or COMPAT.roleOf(p) == "Murderer")
and (t.Position - myHRP.Position).Magnitude <= cfg.killRange then
knife:Activate()
local handle = knife:FindFirstChild("Handle")
if COMPAT.firetouchinterest and handle then
COMPAT.firetouchinterest(t, handle, 0)
COMPAT.firetouchinterest(t, handle, 1)
end
end
end
end
local function autoGunTick()
local myHRP = COMPAT.getHRP()
local drop = workspace:FindFirstChild("GunDrop", true)
if not (myHRP and drop and drop:IsA("BasePart")) then return end
if COMPAT.firetouchinterest then
COMPAT.firetouchinterest(myHRP, drop, 0)
COMPAT.firetouchinterest(myHRP, drop, 1)
elseif not COMPAT.gunBusy and not COMPAT.findTool(lp, "Gun") then
COMPAT.gunBusy = true
task.spawn(function()
local back = myHRP.CFrame
myHRP.CFrame = drop.CFrame
task.wait(0.25)
local h = COMPAT.getHRP()
if h then h.CFrame = back end
task.wait(1.5)
COMPAT.gunBusy = false
end)
end
end
COMPAT.setNoclip = function(v)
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
COMPAT.cleanFly = function()
for _, o in ipairs(flyObjs) do if o.Parent then o:Destroy() end end
flyObjs = {}
if conns.fly then conns.fly:Disconnect(); conns.fly = nil end
local hum = COMPAT.getHum()
if hum then hum.PlatformStand = false end
end
COMPAT.setFly = function(v)
state.fly = v
COMPAT.cleanFly()
local myHRP = COMPAT.getHRP()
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
local cam, hum = workspace.CurrentCamera, COMPAT.getHum()
if not cam or not myHRP or not myHRP.Parent then return end
if hum then hum.PlatformStand = not TOUCH_DEVICE end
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
local hum = COMPAT.getHum()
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
local hum = COMPAT.getHum(p)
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
local role = COMPAT.roleOf(p)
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
COMPAT.keepConnection(Players.PlayerRemoving:Connect(clearESP))
local function flingPlayer(target, duration)
if not target or target == lp or not target.Parent then return false, "invalid target" end
if hubClosed then return false, "hub closed" end
local character = lp.Character
local myHRP = character and character:FindFirstChild("HumanoidRootPart")
local myHum = character and character:FindFirstChildOfClass("Humanoid")
local targetCharacter = target.Character
local targetHRP = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
local targetHum = targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
if not (character and myHRP and myHum and myHum.Health > 0 and targetHRP and targetHum and targetHum.Health > 0) then
return false, "character unavailable"
end
local originCF = myHRP.CFrame
local originVelocity = myHRP.AssemblyLinearVelocity
local originAngular = myHRP.AssemblyAngularVelocity
local oldPlatformStand = myHum.PlatformStand
local oldAutoRotate = myHum.AutoRotate
local oldPhysical = myHRP.CustomPhysicalProperties
local oldNoclip = state.noclip
local partStates = {}
local cancelled = false
local cleaned = false
local started = os.clock()
local maxDuration = math.clamp(tonumber(duration) or tonumber(cfg.flingTime) or 1.2, 0.25, 4.0)
local power = math.clamp(tonumber(cfg.flingPower) or 10, 1, 50)
local orbitSpeed = math.clamp(power * 1.85 * math.max(0.5, tonumber(cfg.flingOrbit) or 1), 10, 72)
local spin = math.clamp(power * 125, 500, 6200)
local push = math.clamp(power * 72, 450, 3900)
local radius = math.clamp(tonumber(cfg.flingRadius) or 1.8, 1.0, 4.5)
local lift = math.clamp(tonumber(cfg.flingLift) or 0.8, 0, 3.0)
local stopFunction = function() cancelled = true end
local function cleanup()
if cleaned then return end
cleaned = true
if activeFlingStop == stopFunction then activeFlingStop = nil end
for part, saved in pairs(partStates) do
if part and part.Parent then
pcall(function()
part.CanCollide = saved.canCollide
part.CustomPhysicalProperties = saved.physical
end)
end
end
if myHRP and myHRP.Parent then
pcall(function()
myHRP.CustomPhysicalProperties = oldPhysical
myHRP.AssemblyAngularVelocity = originAngular
myHRP.AssemblyLinearVelocity = originVelocity
myHRP.CFrame = originCF
end)
end
if myHum and myHum.Parent then
pcall(function()
myHum.PlatformStand = oldPlatformStand
myHum.AutoRotate = oldAutoRotate
if not oldPlatformStand then myHum:ChangeState(Enum.HumanoidStateType.GettingUp) end
end)
end
if oldNoclip and not hubClosed then pcall(COMPAT.setNoclip, true) end
end
activeFlingStop = stopFunction
local setupOk, setupErr = pcall(function()
if oldNoclip then COMPAT.setNoclip(false) end
for _, part in ipairs(character:GetDescendants()) do
if part:IsA("BasePart") then
partStates[part] = {canCollide = part.CanCollide, physical = part.CustomPhysicalProperties}
if part.Name ~= "HumanoidRootPart" then part.CanCollide = true end
end
end
myHRP.CustomPhysicalProperties = PhysicalProperties.new(35, 0.15, 0.85, 1, 1)
myHum.PlatformStand = true
myHum.AutoRotate = false
myHum:ChangeState(Enum.HumanoidStateType.Physics)
end)
if not setupOk then
pcall(cleanup)
return false, tostring(setupErr)
end
local ok, err = xpcall(function()
while not cancelled and not hubClosed and os.clock() - started < maxDuration do
if lp.Character ~= character or not character.Parent or not myHRP.Parent or not myHum.Parent or myHum.Health <= 0 then break end
if target.Parent ~= Players or target.Character ~= targetCharacter then break end
if not targetHRP.Parent or not targetHum.Parent or targetHum.Health <= 0 then break end
local elapsed = os.clock() - started
local angle = elapsed * orbitSpeed
local bob = math.sin(angle * 2.4) * math.min(0.45, lift * 0.2)
local offset = Vector3.new(math.cos(angle) * radius, 0.35 + lift * 0.25 + bob, math.sin(angle) * radius)
local targetPosition = targetHRP.Position
local nextPosition = targetPosition + offset
myHRP.CFrame = CFrame.lookAt(nextPosition, targetPosition, Vector3.yAxis)
local tangent = Vector3.new(-math.sin(angle), 0.12, math.cos(angle)) * push
local radial = Vector3.new(math.cos(angle), 0, math.sin(angle)) * (push * 0.12)
local vertical = Vector3.new(0, push * (0.10 + lift * 0.035), 0)
myHRP.AssemblyLinearVelocity = targetHRP.AssemblyLinearVelocity * 0.35 + tangent + radial + vertical
myHRP.AssemblyAngularVelocity = Vector3.new(spin * 0.32, spin, spin * 0.24)
RunService.Heartbeat:Wait()
end
end, function(message)
if debug and type(debug.traceback) == "function" then return debug.traceback(tostring(message), 2) end
return tostring(message)
end)
pcall(cleanup)
if not ok then
warn("[MM2Hub] fling error: " .. tostring(err))
return false, tostring(err)
end
return not cancelled and not hubClosed, cancelled and "stopped" or "completed"
end
local function safeFling(getTarget, label, setStatusFn)
if hubClosed then return false end
if flinging then
if type(setStatusFn) == "function" then setStatusFn("Флинг уже выполняется", Color3.fromRGB(232, 176, 78)) end
return false
end
if type(getTarget) ~= "function" then
if type(setStatusFn) == "function" then setStatusFn("✖ Некорректный выбор цели", Color3.fromRGB(228, 96, 106)) end
return false
end
flinging = true
task.spawn(function()
local success, message = xpcall(function()
local target = getTarget()
if hubClosed then return end
if not (target and target.Parent == Players and target ~= lp) then
if type(setStatusFn) == "function" then setStatusFn("✖ " .. tostring(label) .. ": цель не найдена", Color3.fromRGB(232, 176, 78)) end
return
end
if type(setStatusFn) == "function" then setStatusFn("Флинг → " .. target.Name, ACCENT) end
local didFling, reason = flingPlayer(target, cfg.flingTime)
if not hubClosed and type(setStatusFn) == "function" then
if didFling then
setStatusFn("✔ Флинг завершён · " .. target.Name, Color3.fromRGB(74, 200, 140))
else
setStatusFn("Флинг остановлен · " .. tostring(reason or "нет результата"), Color3.fromRGB(232, 176, 78))
end
end
end, function(message)
if debug and type(debug.traceback) == "function" then return debug.traceback(tostring(message), 2) end
return tostring(message)
end)
flinging = false
if not success then activeFlingStop = nil; warn("[MM2Hub] safeFling error: " .. tostring(message)) end
end)
return true
end
FEATURE.closestPlayer = function()
local root = COMPAT.getHRP()
if not root then return nil end
local best, bestDistance
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp then
local targetRoot, hum = COMPAT.getHRP(player), COMPAT.getHum(player)
if targetRoot and hum and hum.Health > 0 then
local distance = (targetRoot.Position - root.Position).Magnitude
if not bestDistance or distance < bestDistance then best, bestDistance = player, distance end
end
end
end
return best
end
FEATURE.healthTarget = function(lowest)
local best, bestHealth
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp then
local hum, root = COMPAT.getHum(player), COMPAT.getHRP(player)
if hum and root and hum.Health > 0 then
if bestHealth == nil or (lowest and hum.Health < bestHealth) or (not lowest and hum.Health > bestHealth) then
best, bestHealth = player, hum.Health
end
end
end
end
return best
end
local function myGun()
local c, bp = lp.Character, lp:FindFirstChild("Backpack")
return (c and c:FindFirstChild("Gun")) or (bp and bp:FindFirstChild("Gun"))
end
local function getTarget()
local camera = workspace.CurrentCamera or Camera
if not camera then return nil end
Camera = camera
local center = camera.ViewportSize / 2
local best, bestDist
for _, p in ipairs(Players:GetPlayers()) do
if p ~= lp then
local hum = COMPAT.getHum(p)
local head = p.Character and p.Character:FindFirstChild("Head")
if hum and head and hum.Health > 0
and (not state.aimKillerOnly or COMPAT.roleOf(p) == "Murderer") then
local sp, onScreen = camera:WorldToViewportPoint(head.Position)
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
local character = p and p.Character
local head = character and character:FindFirstChild("Head")
if not head then return nil end
local hrp = COMPAT.getHRP(p)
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
local myHRP = COMPAT.getHRP()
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
or COMPAT.isMobile
local gun = myGun()
local target = (gun or state.wallbang) and getTarget() or nil
if target and gun then
local pos = aimPoint(target)
if pos and state.aim and holding then
local goal = CFrame.new(Camera.CFrame.Position, pos)
Camera.CFrame = Camera.CFrame:Lerp(goal, math.clamp(cfg.smooth / 100, 0.01, 1))
end
if pos and state.autoShoot and os.clock() - lastShot >= cfg.shootDelay then
local hum = COMPAT.getHum()
if hum and gun.Parent ~= lp.Character then hum:EquipTool(gun) end
if gun.Parent == lp.Character
and (state.wallbang or hasLineOfSight(pos)) then
lastShot = os.clock()
if not shootRemote(pos) then
COMPAT.setStatus("✖ Не нашёл remote выстрела — включи шпион (Misc)", Color3.fromRGB(228, 96, 106))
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
do
local coinESPObjects = {}
FEATURE.clearCoinESP = function()
for coin, objects in pairs(coinESPObjects) do
if objects.highlight then pcall(function() objects.highlight:Destroy() end) end
if objects.billboard then pcall(function() objects.billboard:Destroy() end) end
coinESPObjects[coin] = nil
end
end
FEATURE.updateCoinESP = function()
if not state.coinESP then
if next(coinESPObjects) then FEATURE.clearCoinESP() end
return
end
local root = COMPAT.getHRP()
local origin = root and root.Position or (workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position) or Vector3.zero
local seen = {}
for _, container in ipairs(findCoinContainers()) do
for _, coin in ipairs(container:GetDescendants()) do
if coin:IsA("BasePart") and coin.Name == "Coin_Server" and coin.Parent then
seen[coin] = true
local objects = coinESPObjects[coin]
if not objects or not objects.highlight or not objects.highlight.Parent then
if objects then
if objects.highlight then objects.highlight:Destroy() end
if objects.billboard then objects.billboard:Destroy() end
end
local highlight = Instance.new("Highlight")
highlight.Name = "MM2HubCoinHighlight"
highlight.Adornee = coin
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.FillColor = Color3.fromRGB(255, 205, 70)
highlight.OutlineColor = Color3.fromRGB(255, 245, 180)
highlight.FillTransparency = 0.48
highlight.OutlineTransparency = 0
highlight.Parent = espFolder
local billboard = Instance.new("BillboardGui")
billboard.Name = "MM2HubCoinLabel"
billboard.Adornee = coin
billboard.Size = UDim2.fromOffset(118, 24)
billboard.StudsOffset = Vector3.new(0, 1.2, 0)
billboard.AlwaysOnTop = true
billboard.MaxDistance = 400
billboard.Parent = espFolder
local label = Instance.new("TextLabel")
label.Size = UDim2.fromScale(1, 1)
label.BackgroundColor3 = Color3.fromRGB(28, 24, 12)
label.BackgroundTransparency = 0.18
label.Font = Enum.Font.GothamBold
label.TextSize = 11
label.TextColor3 = Color3.fromRGB(255, 225, 125)
label.TextStrokeTransparency = 0.65
label.Text = "COIN_SERVER"
label.Parent = billboard
COMPAT.corner(label, 6)
objects = {highlight = highlight, billboard = billboard, label = label}
coinESPObjects[coin] = objects
end
local distance = math.floor((coin.Position - origin).Magnitude)
objects.label.Text = state.coinEspDistance and ("COIN_SERVER · " .. distance .. "m") or "COIN_SERVER"
end
end
end
for coin, objects in pairs(coinESPObjects) do
if not seen[coin] or not coin.Parent then
if objects.highlight then pcall(function() objects.highlight:Destroy() end) end
if objects.billboard then pcall(function() objects.billboard:Destroy() end) end
coinESPObjects[coin] = nil
end
end
end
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
if type(COMPAT.firetouchinterest) ~= "function" then return false end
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
COMPAT.firetouchinterest(part, coin, 0)
COMPAT.firetouchinterest(part, coin, 1)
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
local diedThisRound = false
local function enableFarmNoclip()
if not state.noclip then
COMPAT.setNoclip(true)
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
and type(COMPAT.firetouchinterest) == "function" then
pcall(function()
COMPAT.firetouchinterest(hrp, drop, 0)
COMPAT.firetouchinterest(hrp, drop, 1)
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
COMPAT.setStatus("Фарм завершён: жду выпавший пистолет", Color3.fromRGB(232, 176, 78))
task.wait(0.2)
return
end
local murderer = COMPAT.findByRole("Murderer")
local targetRoot = murderer and COMPAT.getHRP(murderer)
local head = murderer and murderer.Character and murderer.Character:FindFirstChild("Head")
if not murderer or not targetRoot or not head then
COMPAT.setStatus("Пистолет получен: ищу убийцу", Color3.fromRGB(232, 176, 78))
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
targetRoot = COMPAT.getHRP(murderer)
head = murderer.Character and murderer.Character:FindFirstChild("Head")
if targetRoot and head and gun.Parent == lp.Character
and os.clock() - lastRoleAction >= math.max(cfg.shootDelay, 0.25) then
lastRoleAction = os.clock()
local predicted = head.Position + targetRoot.AssemblyLinearVelocity * (cfg.predict / 100)
if shootRemote(predicted) then
COMPAT.setStatus("Пистолет: лечу к убийце и стреляю", Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("Пистолет: не найден remote выстрела", Color3.fromRGB(228, 96, 106))
end
end
task.wait(0.05)
end
local function murdererKillAura(hrp, hum)
local knife = COMPAT.findTool(lp, "Knife")
if not knife then
COMPAT.setStatus("Убийца: ожидаю нож", Color3.fromRGB(232, 176, 78))
task.wait(0.15)
return
end
enableFarmNoclip()
hum.PlatformStand = true
if knife.Parent ~= lp.Character then pcall(function() hum:EquipTool(knife) end) end
local nearest, nearestDistance
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp then
local targetHum, targetRoot = COMPAT.getHum(player), COMPAT.getHRP(player)
if targetHum and targetRoot and targetHum.Health > 0 then
local distance = (targetRoot.Position - hrp.Position).Magnitude
if not nearestDistance or distance < nearestDistance then
nearest, nearestDistance = player, distance
end
end
end
end
if nearest and nearestDistance > 6 then
local targetRoot = COMPAT.getHRP(nearest)
if targetRoot then
local approach = targetRoot.Position - targetRoot.CFrame.LookVector * 3
travelFarmTarget(hrp, hum, approach, targetRoot.Position,
math.max(cfg.farmSpeed * 2, 90), thisRun, FARM_ROTATION)
end
end
if state.farm and farmRunId == thisRun and knife.Parent == lp.Character then
killAuraTick()
if nearest then
COMPAT.setStatus("Убийца: Kill Aura · " .. nearest.Name, Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("Убийца: живых целей не найдено", Color3.fromRGB(74, 200, 140))
end
end
task.wait(0.06)
end
while state.farm and farmRunId == thisRun and not hubClosed do
local hrp, hum = COMPAT.getHRP(), COMPAT.getHum()
if not hrp or not hum or hum.Health <= 0 then
COMPAT.setStatus("Фарм: персонаж загружается — жду", Color3.fromRGB(232, 176, 78))
task.wait(0.15)
else
local myRole = COMPAT.roleOf(lp)
if myRole == "Murderer" then
murdererKillAura(hrp, hum)
else
local coin, totalCoins, container, containerCount, availableCoins =
nearestCoin(hrp.Position, ignoredUntil)
if containerCount == 0 then
sawCoinsThisRound = false
noCoinsSince = nil
combatAfterFarm = false
diedThisRound = false
COMPAT.setStatus("Фарм: нет активной карты — жду раунд", Color3.fromRGB(232, 176, 78))
task.wait(0.2)
else
local bagFull, bagCurrent, bagMaximum = isCoinBagFull()
if totalCoins > 0 then sawCoinsThisRound = true end
if not combatAfterFarm and bagFull then
combatAfterFarm = true
COMPAT.setStatus("Монеты собраны: сумка полная — перехожу за пистолетом", Color3.fromRGB(232, 176, 78))
end
if not combatAfterFarm and coin and container then
noCoinsSince = nil
enableFarmNoclip()
hum.PlatformStand = true
local approachPosition = coin.Position + COMPAT.getFarmOffset()
COMPAT.setStatus("Фарм: подлетаю к Coin_Server · найдено " .. totalCoins .. " · X=90° · " .. farmOffsetMode, Color3.fromRGB(74, 200, 140))
local arrived = travelFarmTarget(hrp, hum, approachPosition, nil,
math.max(cfg.farmSpeed, 1), thisRun, FARM_ROTATION)
if arrived and state.farm and farmRunId == thisRun and coin.Parent
and container.Parent and coin:IsDescendantOf(container) then
hrp.CFrame = CFrame.new(coin.Position + COMPAT.getFarmOffset()) * FARM_ROTATION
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
hrp.CFrame = CFrame.new(coin.Position + COMPAT.getFarmOffset()) * FARM_ROTATION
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
ignoredUntil[coin] = os.clock() + 30
failedAttempts[coin] = nil
COMPAT.setStatus("Фарм: монета подобрана ✓ · осталось " .. math.max(totalCoins - 1, 0), Color3.fromRGB(74, 200, 140))
else
failedAttempts[coin] = (failedAttempts[coin] or 0) + 1
local failures = failedAttempts[coin]
ignoredUntil[coin] = os.clock() + (failures >= 2 and 20 or 3)
COMPAT.setStatus("Фарм: монета не сработала — пропускаю (попытка " .. failures .. ")", Color3.fromRGB(232, 176, 78))
end
elseif coin and coin.Parent then
ignoredUntil[coin] = os.clock() + 2
end
elseif not combatAfterFarm and sawCoinsThisRound then
if availableCoins == 0 then
noCoinsSince = noCoinsSince or os.clock()
if os.clock() - noCoinsSince >= 1.5 then
combatAfterFarm = true
COMPAT.setStatus("Монеты закончились — беру пистолет и лечу к убийце", Color3.fromRGB(232, 176, 78))
else
COMPAT.setStatus("Фарм: проверяю, остались ли монеты", Color3.fromRGB(232, 176, 78))
task.wait(0.1)
end
else
noCoinsSince = nil
COMPAT.setStatus("Фарм: ищу доступную монету", Color3.fromRGB(232, 176, 78))
task.wait(0.1)
end
elseif not combatAfterFarm then
COMPAT.setStatus("Фарм: жду появления Coin_Server на карте", Color3.fromRGB(232, 176, 78))
task.wait(0.15)
end
if combatAfterFarm and state.farm and farmRunId == thisRun then
if cfg.autoDie then
if not diedThisRound then
diedThisRound = true
COMPAT.setStatus("Авто-смерть: умираю (больше не собрать монеты)", Color3.fromRGB(228, 96, 106))
hum.PlatformStand = false
pcall(function() hum.Health = 0 end)
pcall(function()
if lp.Character then lp.Character:BreakJoints() end
end)
task.wait(0.3)
else
COMPAT.setStatus("Авто-смерть: жду следующий раунд", Color3.fromRGB(232, 176, 78))
task.wait(0.3)
end
else
attackMurdererAsSheriff(hrp, hum)
end
end
end
end
end
end
local currentHum = COMPAT.getHum()
if currentHum then currentHum.PlatformStand = state.fly end
if farmEnabledNoclip and not originallyNoclipped and state.noclip then COMPAT.setNoclip(false) end
end)
end
COMPAT.speedGlitchTick = function()
local hum, hrp = COMPAT.getHum(), COMPAT.getHRP()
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
COMPAT.stopAnim = function()
if animTrack then
pcall(function() animTrack:Stop(); animTrack:Destroy() end)
animTrack = nil
end
end
COMPAT.playAnim = function(id)
local hum = COMPAT.getHum()
if not hum or not id then return end
COMPAT.stopAnim()
local animator = hum:FindFirstChildOfClass("Animator")
if not animator then
animator = Instance.new("Animator")
animator.Parent = hum
end
local a = Instance.new("Animation")
a.AnimationId = "rbxassetid://" .. tostring(id)
local ok, track = pcall(function() return animator:LoadAnimation(a) end)
if not ok or not track then
COMPAT.setStatus("✖ Анимация не загрузилась", Color3.fromRGB(228, 96, 106))
return
end
track.Priority = Enum.AnimationPriority.Action
track.Looped = true
track:Play()
track:AdjustSpeed(cfg.animSpeed / 10)
animTrack = track
COMPAT.setStatus("▶ Анимация " .. tostring(id), Color3.fromRGB(74, 200, 140))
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
local h = COMPAT.getHum()
return h ~= nil and h.RigType == Enum.HumanoidRigType.R15
end
COMPAT.grabGunOnce = function()
local hrp = COMPAT.getHRP()
local drop = workspace:FindFirstChild("GunDrop", true)
if not hrp or not drop or not drop:IsA("BasePart") then
COMPAT.setStatus("✖ Пистолет не выпал (шериф ещё жив)", Color3.fromRGB(232, 176, 78))
return
end
local back = hrp.CFrame
if COMPAT.firetouchinterest then
COMPAT.firetouchinterest(hrp, drop, 0)
COMPAT.firetouchinterest(hrp, drop, 1)
end
task.wait(0.2)
if not COMPAT.findTool(lp, "Gun") then
hrp.CFrame = drop.CFrame
task.wait(0.3)
local h2 = COMPAT.getHRP()
if h2 then h2.CFrame = back end
end
if COMPAT.findTool(lp, "Gun") then
COMPAT.setStatus("✔ Пистолет подобран", Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("✖ Не получилось подобрать", Color3.fromRGB(228, 96, 106))
end
end
COMPAT.shootMurderer = function()
local murderer = COMPAT.findByRole("Murderer")
if not murderer then
COMPAT.setStatus("✖ Убийца не найден (виден только с ножом в руках)", Color3.fromRGB(232, 176, 78))
return
end
local gun = myGun()
if not gun then
COMPAT.setStatus("✖ У тебя нет пистолета", Color3.fromRGB(232, 176, 78))
return
end
local hum = COMPAT.getHum()
if hum and gun.Parent ~= lp.Character then
hum:EquipTool(gun)
task.wait(0.2)
end
local head = murderer.Character and murderer.Character:FindFirstChild("Head")
local hrp = COMPAT.getHRP(murderer)
if not head then return end
local vel = hrp and hrp.AssemblyLinearVelocity or Vector3.zero
local pos = head.Position + vel * (cfg.predict / 100)
if shootRemote(pos) then
COMPAT.setStatus("🎯 Выстрел в " .. murderer.Name, Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("✖ Не нашёл remote выстрела — включи шпион (Misc)", Color3.fromRGB(228, 96, 106))
end
end
local PAGE = {}
PAGE.combat = createTab("Combat",   "⚔")
PAGE.farm   = createTab("Farm",     "💰")
PAGE.anim   = createTab("Anim",     "🎭")
PAGE.troll  = createTab("Троллинг", "🤡")
local function resetTroll()
local hum = COMPAT.getHum()
if not hum then return end
hum.WalkSpeed = 16
local animator = hum:FindFirstChildOfClass("Animator")
if animator then
for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:AdjustSpeed(1) end
end
end
local function trollTick()
local hum = COMPAT.getHum()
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
local hrp = COMPAT.getHRP()
if not hrp then return end
local own = state.fly or state.troll or state.speedGlitch or state.farm or flinging or state.touchFling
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
if not (COMPAT.hookmetamethod and COMPAT.getnamecallmethod) then
state.antiKick = false
COMPAT.setStatus("✖ Executor не поддерживает hookmetamethod", Color3.fromRGB(228, 96, 106))
return
end
if kickHooked then return end
local old
local ok, result = pcall(function()
return COMPAT.hookmetamethod(game, "__namecall", function(self, ...)
if state.antiKick and self == lp and COMPAT.getnamecallmethod():lower() == "kick" then
return
end
return old(self, ...)
end)
end)
if not ok or type(result) ~= "function" then
state.antiKick = false
COMPAT.setStatus("✖ Не удалось установить anti-kick hook", Color3.fromRGB(228, 96, 106))
return
end
old, kickHooked = result, true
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
local touchFlingRun = 0
local function setTouchFling(v)
state.touchFling = v
touchFlingRun += 1
local thisRun = touchFlingRun
if not v then return end
task.spawn(function()
while state.touchFling and touchFlingRun == thisRun and not hubClosed do
RunService.Heartbeat:Wait()
local hrp = COMPAT.getHRP()
if hrp then
local vel = hrp.AssemblyLinearVelocity
hrp.AssemblyLinearVelocity = vel * 1e4 + Vector3.new(0, 1e4, 0)
RunService.RenderStepped:Wait()
if hrp.Parent then hrp.AssemblyLinearVelocity = vel end
RunService.Stepped:Wait()
if hrp.Parent then hrp.AssemblyLinearVelocity = vel + Vector3.new(0, 0.1, 0) end
end
end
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
if COMPAT.firesignal then
ok = pcall(COMPAT.firesignal, btn.MouseButton1Click)
pcall(COMPAT.firesignal, btn.Activated)
end
if not ok and COMPAT.getconnections then
local got, connections = pcall(COMPAT.getconnections, btn.MouseButton1Click)
if got and type(connections) == "table" then
for _, c in ipairs(connections) do
pcall(function() c:Fire() end)
end
ok = #connections > 0
end
end
return ok
end
local function setAutoVote(v)
state.autoVote = v
if not v then return end
if not (COMPAT.firesignal or COMPAT.getconnections) then
state.autoVote = false
local r = REG.toggles["Авто-голосование"]
if r then r.set(false, true) end
COMPAT.setStatus("✖ Авто-голосование: нет firesignal / getconnections в " .. COMPAT.executorName,
Color3.fromRGB(228, 96, 106))
return
end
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
COMPAT.setStatus("🗳 Голос: " .. btn.Name, Color3.fromRGB(74, 200, 140))
end
end
task.wait(1.5)
end
end)
end
do
local roleTracerObjects = {}
FEATURE.clearRoleTracers = function()
for player, objects in pairs(roleTracerObjects) do
for _, object in ipairs(objects) do
if object and object.Parent then pcall(function() object:Destroy() end) end
end
roleTracerObjects[player] = nil
end
end
FEATURE.updateRoleTracers = function()
if not state.roleTracers then
if next(roleTracerObjects) then FEATURE.clearRoleTracers() end
return
end
local myRoot = COMPAT.getHRP()
if not myRoot then FEATURE.clearRoleTracers(); return end
local seen = {}
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp then
local targetRoot, hum = COMPAT.getHRP(player), COMPAT.getHum(player)
if targetRoot and hum and hum.Health > 0 then
seen[player] = true
local objects = roleTracerObjects[player]
if not objects or objects.root ~= targetRoot or objects.localRoot ~= myRoot then
if objects then
for _, object in ipairs(objects.items) do if object and object.Parent then object:Destroy() end end
end
local a0 = Instance.new("Attachment")
a0.Name = "MM2HubTracer0"
a0.Parent = myRoot
local a1 = Instance.new("Attachment")
a1.Name = "MM2HubTracer1"
a1.Parent = targetRoot
local beam = Instance.new("Beam")
beam.Name = "MM2HubRoleTracer"
beam.Attachment0 = a0
beam.Attachment1 = a1
beam.FaceCamera = true
beam.Width0 = 0.055
beam.Width1 = 0.025
beam.LightEmission = 0.8
beam.Transparency = NumberSequence.new(0.12)
beam.Parent = espFolder
objects = {root = targetRoot, localRoot = myRoot, items = {a0, a1, beam}, beam = beam}
roleTracerObjects[player] = objects
end
local col = ROLE_COLORS[COMPAT.roleOf(player)] or Color3.new(1, 1, 1)
objects.beam.Color = ColorSequence.new(col)
end
end
end
for player, objects in pairs(roleTracerObjects) do
if not seen[player] then
for _, object in ipairs(objects.items) do if object and object.Parent then object:Destroy() end end
roleTracerObjects[player] = nil
end
end
end
local aimCircle = Instance.new("Frame")
aimCircle.Name = "MM2HubAimFOV"
aimCircle.AnchorPoint = Vector2.new(0.5, 0.5)
aimCircle.BackgroundTransparency = 1
aimCircle.Visible = false
aimCircle.ZIndex = 20
aimCircle.Parent = gui
local aimCircleCorner = Instance.new("UICorner")
aimCircleCorner.CornerRadius = UDim.new(1, 0)
aimCircleCorner.Parent = aimCircle
local aimCircleStroke = Instance.new("UIStroke")
aimCircleStroke.Color = ACCENT
aimCircleStroke.Thickness = 1.5
aimCircleStroke.Transparency = 0.08
aimCircleStroke.Parent = aimCircle
FEATURE.updateAimCircle = function()
local camera = workspace.CurrentCamera
if not camera then aimCircle.Visible = false; return end
aimCircle.Visible = state.aimFovCircle
if not state.aimFovCircle then return end
local vp = camera.ViewportSize
local diameter = math.clamp(cfg.fov * 2, 24, math.max(24, math.min(vp.X, vp.Y) * 1.5))
aimCircle.Size = UDim2.fromOffset(diameter, diameter)
aimCircle.Position = UDim2.fromOffset(vp.X * 0.5, vp.Y * 0.5)
end
FEATURE.setFreezePosition = function(value)
state.freezePosition = value
local root = COMPAT.getHRP()
if root then
if value then
if root:GetAttribute("MM2HubWasAnchored") == nil then root:SetAttribute("MM2HubWasAnchored", root.Anchored) end
root.Anchored = true
else
local previous = root:GetAttribute("MM2HubWasAnchored")
root.Anchored = previous == true
root:SetAttribute("MM2HubWasAnchored", nil)
end
end
end
local savedGravity
FEATURE.setLowGravity = function(value)
state.lowGravity = value
local world = workspace
if value then
if savedGravity == nil then savedGravity = world.Gravity end
world.Gravity = 80
else
if savedGravity ~= nil then world.Gravity = savedGravity; savedGravity = nil end
end
end
local effectStates = {}
FEATURE.setLocalEffectsHidden = function(value)
state.hideLocalEffects = value
if not value then
for effect, wasEnabled in pairs(effectStates) do
if effect and effect.Parent then pcall(function() effect.Enabled = wasEnabled end) end
end
table.clear(effectStates)
return
end
for _, object in ipairs(workspace:GetDescendants()) do
if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
or object:IsA("Fire") or object:IsA("Smoke") or object:IsA("Sparkles") then
if effectStates[object] == nil then effectStates[object] = object.Enabled end
object.Enabled = false
end
end
end
end
PAGE.visual = createTab("Visuals",  "👁")
PAGE.move   = createTab("Movement", "🏃")
PAGE.fling  = createTab("Fling",    "🌀")
PAGE.misc   = createTab("Misc",     "⚙")
REG.statusPill = Instance.new("Frame")
REG.statusPill.Name = "StatusPill"
REG.statusPill.Position = UDim2.new(0, 136, 1, -29)
REG.statusPill.Size = UDim2.new(1, -150, 0, 22)
REG.statusPill.BackgroundColor3 = Color3.fromRGB(31, 29, 45)
REG.statusPill.BackgroundTransparency = 0.12
REG.statusPill.BorderSizePixel = 0
REG.statusPill.Parent = win
COMPAT.corner(REG.statusPill, 8)
REG.statusDot = Instance.new("Frame")
REG.statusDot.Size = UDim2.fromOffset(6, 6)
REG.statusDot.Position = UDim2.new(0, 8, 0.5, -3)
REG.statusDot.BackgroundColor3 = Color3.fromRGB(93, 220, 159)
REG.statusDot.BorderSizePixel = 0
REG.statusDot.Parent = REG.statusPill
COMPAT.corner(REG.statusDot, 3)
REG.statusPill.ZIndex = 3
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -24, 1, 0)
statusLbl.Position = UDim2.new(0, 19, 0, 0)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamMedium
statusLbl.TextSize = 10
statusLbl.TextColor3 = DIM
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Text = tr("Готово")
statusLbl.Parent = REG.statusPill
COMPAT.setStatus = function(t, c)
if hubClosed then return end
statusLbl.Text = tr(t)
statusLbl.TextColor3 = c or DIM
REG.statusDot.BackgroundColor3 = c or Color3.fromRGB(93, 220, 159)
end
COMPAT.addSection(PAGE.combat, "Убийца")
COMPAT.addToggle(PAGE.combat, "Kill Aura (нужен нож)", false, function(v) state.killAura = v end)
COMPAT.addSlider(PAGE.combat, "Радиус Kill Aura", 5, 500, cfg.killRange, function(v) cfg.killRange = v end)
COMPAT.addSection(PAGE.combat, "Шериф")
COMPAT.addToggle(PAGE.combat, "Авто подбор пистолета", false, function(v) state.autoGun = v end)
COMPAT.addSection(PAGE.combat, "Аим и стрельба")
COMPAT.addToggle(PAGE.combat, "Аимбот (камера → цель)", false, function(v) state.aim = v end)
COMPAT.addToggle(PAGE.combat, "Аим только по ПКМ",      false, function(v) state.aimHold = v end)
COMPAT.addToggle(PAGE.combat, "Цель: только убийца",    true,  function(v) state.aimKillerOnly = v end)
COMPAT.addToggle(PAGE.combat, "Авто-выстрел",           false, function(v) state.autoShoot = v end)
COMPAT.addToggle(PAGE.combat, "Выстрел сквозь стены",   false, function(v)
state.wallbang = v
if not v then restoreWalls(true) end
end)
COMPAT.addSlider(PAGE.combat, "FOV захвата (px)",    50, 600, cfg.fov,     function(v) cfg.fov = v end)
COMPAT.addSlider(PAGE.combat, "Плавность аима",       1, 100, cfg.smooth,  function(v) cfg.smooth = v end)
COMPAT.addSlider(PAGE.combat, "Упреждение (×0.01 c)", 0,  30, cfg.predict, function(v) cfg.predict = v end)
COMPAT.addSlider(PAGE.combat, "Пауза выстрела (×0.1 c)", 3, 20, math.floor(cfg.shootDelay * 10),
function(v) cfg.shootDelay = v / 10 end)
COMPAT.addSection(PAGE.farm, tr("Сначала монеты → затем пистолет и бой · Убийца → Kill Aura"))
COMPAT.addSection(PAGE.farm, "Монеты")
local setFarmUI = COMPAT.addToggle(PAGE.farm, "Авто-фарм монет", false, function(v)
state.farm = v
if v then
startFarm()
else
farmRunId += 1
end
end)
COMPAT.addSection(PAGE.farm, "Авто-смерть")
COMPAT.addToggle(PAGE.farm, "Умирать, когда монеты больше не собрать", cfg.autoDie, function(v) cfg.autoDie = v end)
COMPAT.addSection(PAGE.farm, "Положение персонажа")
COMPAT.addSection(PAGE.farm, "Фиксированная поза: X = 90° · Y = 0° · Z = 0°")
COMPAT.addSection(PAGE.farm, "Смещение при сборе монеты")
local farmOffsetYButton, farmOffsetZButton
local function refreshFarmOffsetButtons()
if farmOffsetYButton then farmOffsetYButton.BackgroundColor3 = farmOffsetMode == "Y-4" and ACCENT or ITEM end
if farmOffsetZButton then farmOffsetZButton.BackgroundColor3 = farmOffsetMode == "Z+4" and ACCENT or ITEM end
end
local function chooseFarmOffset(mode)
farmOffsetMode = mode
refreshFarmOffsetButtons()
COMPAT.setStatus(mode == "Z+4" and "Фарм: выбрано смещение Z = +4" or "Фарм: выбрано смещение Y = -4", Color3.fromRGB(74, 200, 140))
end
farmOffsetYButton = COMPAT.addButton(PAGE.farm, "⬇  Опускаться: Y = -4", function() chooseFarmOffset("Y-4") end, ITEM)
farmOffsetZButton = COMPAT.addButton(PAGE.farm, "↗  Смещение: Z = +4", function() chooseFarmOffset("Z+4") end, ITEM)
refreshFarmOffsetButtons()
COMPAT.addSection(PAGE.farm, "После монет: автоматически беру GunDrop и лечу к убийце")
COMPAT.addSection(PAGE.farm, "За убийцу: постоянная Kill Aura")
COMPAT.addSection(PAGE.farm, "Скорость")
COMPAT.addSlider(PAGE.farm, "Скорость перелёта", 15, 300, cfg.farmSpeed, function(v) cfg.farmSpeed = v end)
COMPAT.addSection(PAGE.troll, "Медленный бег")
local setTrollUI = COMPAT.addToggle(PAGE.troll, "«Медленный» бег на скорости 1000", false, function(v)
state.troll = v
if not v then resetTroll() end
end)
COMPAT.addSlider(PAGE.troll, "Реальная скорость (WalkSpeed)", 16, 1000, cfg.trollSpeed, function(v) cfg.trollSpeed = v end)
COMPAT.addSlider(PAGE.troll, "Скорость анимации ног (%)", 1, 1000000, cfg.trollAnim, function(v) cfg.trollAnim = v end)
COMPAT.addSection(PAGE.anim, "Эмоции Roblox (R15 / R6 подбираются сами)")
for _, e in ipairs(EMOTES) do
COMPAT.addButton(PAGE.anim, "🎭  " .. tr(e[1]), function()
COMPAT.playAnim(isR15() and e[2] or e[3])
end)
end
COMPAT.addSlider(PAGE.anim, "Скорость (×0.1)", 1, 30, cfg.animSpeed, function(v)
cfg.animSpeed = v
if animTrack then animTrack:AdjustSpeed(v / 10) end
end)
COMPAT.addButton(PAGE.anim, "⏹  Остановить анимацию", function() COMPAT.stopAnim() end, Color3.fromRGB(150, 60, 80))
COMPAT.addSection(PAGE.anim, "Свой ID из каталога")
do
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
animBox.Parent = PAGE.anim
COMPAT.corner(animBox, 8)
COMPAT.addButton(PAGE.anim, "▶  Играть свой ID", function()
local id = animBox.Text:match("%d+")
if id then
COMPAT.playAnim(id)
else
COMPAT.setStatus("✖ Введи числовой ID анимации", Color3.fromRGB(232, 176, 78))
end
end, ACCENT)
end
local godlyFxTool, godlyFxObjects = nil, {}
local function clearGodlyVisual()
for _, object in ipairs(godlyFxObjects) do
if object and object.Parent then pcall(function() object:Destroy() end) end
end
table.clear(godlyFxObjects)
godlyFxTool = nil
end
local function updateGodlyVisual()
if not state.godlyVisual then
if godlyFxTool then clearGodlyVisual() end
return
end
local character = lp.Character
local knife = character and character:FindFirstChild("Knife")
local handle = knife and knife:FindFirstChild("Handle")
if not knife or not handle or not handle:IsA("BasePart") then
if godlyFxTool then clearGodlyVisual() end
return
end
if godlyFxTool == knife and #godlyFxObjects > 0 then return end
clearGodlyVisual()
godlyFxTool = knife
local highlight = Instance.new("Highlight")
highlight.Name = "MM2HubGodlyHighlight"
highlight.Adornee = handle
highlight.FillColor = Color3.fromRGB(143, 87, 255)
highlight.OutlineColor = Color3.fromRGB(255, 218, 112)
highlight.FillTransparency = 0.72
highlight.OutlineTransparency = 0.04
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.Parent = espFolder
table.insert(godlyFxObjects, highlight)
local light = Instance.new("PointLight")
light.Name = "MM2HubGodlyLight"
light.Color = Color3.fromRGB(255, 205, 105)
light.Brightness = 1.6
light.Range = 9
light.Shadows = false
light.Parent = handle
table.insert(godlyFxObjects, light)
local attachment = Instance.new("Attachment")
attachment.Name = "MM2HubGodlyAttachment"
attachment.Parent = handle
table.insert(godlyFxObjects, attachment)
local particles = Instance.new("ParticleEmitter")
particles.Name = "MM2HubGodlySparkles"
particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
particles.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 222, 125)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(174, 105, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 222, 125)),
})
particles.LightEmission = 1
particles.Rate = 10
particles.Lifetime = NumberRange.new(0.55, 1.0)
particles.Speed = NumberRange.new(0.12, 0.55)
particles.SpreadAngle = Vector2.new(180, 180)
particles.RotSpeed = NumberRange.new(-65, 65)
particles.Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.12),
NumberSequenceKeypoint.new(0.5, 0.27),
NumberSequenceKeypoint.new(1, 0),
})
particles.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.12),
NumberSequenceKeypoint.new(1, 1),
})
particles.Parent = attachment
table.insert(godlyFxObjects, particles)
local billboard = Instance.new("BillboardGui")
billboard.Name = "MM2HubGodlyLabel"
billboard.Adornee = handle
billboard.Size = UDim2.fromOffset(112, 26)
billboard.StudsOffset = Vector3.new(0, 1.25, 0)
billboard.AlwaysOnTop = true
billboard.MaxDistance = 65
billboard.Parent = gui
table.insert(godlyFxObjects, billboard)
local label = Instance.new("TextLabel")
label.Size = UDim2.fromScale(1, 1)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamBlack
label.Text = "✦ GODLY ✦"
label.TextSize = 14
label.TextColor3 = Color3.fromRGB(255, 220, 125)
label.TextStrokeColor3 = Color3.fromRGB(109, 57, 184)
label.TextStrokeTransparency = 0.15
label.Parent = billboard
end
COMPAT.addSection(PAGE.visual, "Godly визуал")
COMPAT.addToggle(PAGE.visual, "Godly-визуал ножа (локально)", false, function(v)
state.godlyVisual = v
if v then
updateGodlyVisual()
COMPAT.setStatus("✦ Godly-эффект включён только на твоём экране", Color3.fromRGB(255, 210, 115))
else
clearGodlyVisual()
COMPAT.setStatus("Godly-эффект выключен", nil)
end
end)
COMPAT.addSection(PAGE.visual, "ESP игроков")
COMPAT.addToggle(PAGE.visual, "ESP ролей", false, function(v)
state.esp = v
if not v then clearAllESP() end
end)
COMPAT.addToggle(PAGE.visual, "Подсветка (Highlight)", true, function(v) state.espHighlight = v end)
COMPAT.addToggle(PAGE.visual, "Ник · роль · HP · дистанция", true, function(v) state.espNames = v end)
COMPAT.addSection(PAGE.visual, "Предметы")
COMPAT.addToggle(PAGE.visual, "ESP пистолета", false, function(v)
state.espGun = v
if not v then
local g = espFolder:FindFirstChild("GunESP")
if g then g:Destroy() end
end
end)
-- Additional controls: 30 functional actions split across five tabs.
COMPAT.addSection(PAGE.visual, "Coin_Server ESP")
COMPAT.addToggle(PAGE.visual, "ESP монет Coin_Server", false, function(v)
state.coinESP = v
if not v then FEATURE.clearCoinESP() else FEATURE.updateCoinESP() end
end)
COMPAT.addToggle(PAGE.visual, "Показывать дистанцию до монет", true, function(v)
state.coinEspDistance = v
if state.coinESP then FEATURE.updateCoinESP() end
end)
COMPAT.addToggle(PAGE.visual, "Трейсеры ролей", false, function(v)
state.roleTracers = v
if not v then FEATURE.clearRoleTracers() else FEATURE.updateRoleTracers() end
end)
COMPAT.addToggle(PAGE.visual, "Круг FOV аимбота", false, function(v)
state.aimFovCircle = v
FEATURE.updateAimCircle()
end)
COMPAT.addButton(PAGE.visual, "🔎  Сканировать Coin_Server", function()
local count, containers = 0, findCoinContainers()
for _, container in ipairs(containers) do
for _, coin in ipairs(container:GetDescendants()) do
if coin:IsA("BasePart") and coin.Name == "Coin_Server" then count += 1 end
end
end
COMPAT.setStatus("Coin_Server: " .. count .. " · контейнеров: " .. #containers, Color3.fromRGB(255, 210, 105))
if state.coinESP then FEATURE.updateCoinESP() end
end, ACCENT)
COMPAT.addButton(PAGE.visual, "✖  Очистить ESP монет", function()
FEATURE.clearCoinESP()
state.coinESP = false
local control = REG.toggles["ESP монет Coin_Server"]
if control then control.set(false, true) end
COMPAT.setStatus("ESP монет очищен", nil)
end)
COMPAT.addSection(PAGE.combat, "Дополнительное управление")
COMPAT.addToggle(PAGE.combat, "Авто-экипировка ножа", false, function(v) state.autoKnife = v end)
COMPAT.addToggle(PAGE.combat, "Авто-экипировка пистолета", false, function(v) state.autoEquipGun = v end)
COMPAT.addToggle(PAGE.combat, "Kill Aura: только по убийце", false, function(v) state.killAuraOnlyMurderer = v end)
COMPAT.addButton(PAGE.combat, "🔍  Найти роли игроков", function()
local murderers, sheriffs = {}, {}
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp then
local role = COMPAT.roleOf(player)
if role == "Murderer" then table.insert(murderers, player.Name) end
if role == "Sheriff" then table.insert(sheriffs, player.Name) end
end
end
COMPAT.setStatus("M: " .. (#murderers > 0 and table.concat(murderers, ", ") or "—") .. " | S: " .. (#sheriffs > 0 and table.concat(sheriffs, ", ") or "—"), Color3.fromRGB(120, 200, 255))
end)
COMPAT.addButton(PAGE.combat, "🔪  Экипировать нож", function()
if FEATURE.equipNamedTool("Knife") then COMPAT.setStatus("Нож экипирован", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Нож не найден", Color3.fromRGB(232, 176, 78)) end
end, ACCENT)
COMPAT.addButton(PAGE.combat, "🔫  Экипировать пистолет", function()
if FEATURE.equipNamedTool("Gun") then COMPAT.setStatus("Пистолет экипирован", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Пистолет не найден", Color3.fromRGB(232, 176, 78)) end
end)
COMPAT.addSection(PAGE.move, "Дополнительные функции")
COMPAT.addToggle(PAGE.move, "Заморозить позицию", false, FEATURE.setFreezePosition)
COMPAT.addToggle(PAGE.move, "Анти-сидение", false, function(v) state.antiSit = v end)
COMPAT.addToggle(PAGE.move, "Низкая гравитация", false, FEATURE.setLowGravity)
COMPAT.addToggle(PAGE.move, "Скрывать частицы и эффекты", false, FEATURE.setLocalEffectsHidden)
COMPAT.addButton(PAGE.move, "↺  Сбросить скорость и прыжок", function()
local hum = COMPAT.getHum()
if hum then hum.WalkSpeed = 16; hum.UseJumpPower = true; hum.JumpPower = 50 end
cfg.walkSpeed, cfg.jumpPower = 16, 50
state.speed, state.jump = false, false
local speedControl = REG.toggles["Своя скорость бега"]
local jumpControl = REG.toggles["Своя высота прыжка"]
if speedControl then speedControl.set(false, true) end
if jumpControl then jumpControl.set(false, true) end
COMPAT.setStatus("Скорость и прыжок сброшены", Color3.fromRGB(74, 200, 140))
end)
COMPAT.addButton(PAGE.move, "⏹  Остановить перемещение", function()
if state.fly then COMPAT.setFly(false); local c = REG.toggles["Флай (WASD · джойстик · ▲▼)"]; if c then c.set(false, true) end end
if state.noclip then COMPAT.setNoclip(false); local c = REG.toggles["Ноклип"]; if c then c.set(false, true) end end
if state.freezePosition then
FEATURE.setFreezePosition(false)
local freezeControl = REG.toggles["Заморозить позицию"]
if freezeControl then freezeControl.set(false, true) end
end
if state.speedGlitch then state.speedGlitch = false; local c = REG.toggles["Спид-глич (авто-прыжки)"]; if c then c.set(false, true) end end
if state.troll then state.troll = false; resetTroll(); if setTrollUI then setTrollUI(false, true) end end
local root = COMPAT.getHRP()
if root then root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end
COMPAT.setStatus("Перемещение остановлено", Color3.fromRGB(74, 200, 140))
end, Color3.fromRGB(150, 60, 80))
COMPAT.addSection(PAGE.fling, "Дополнительный флинг")
COMPAT.addButton(PAGE.fling, "🎯  Флинг ближайшего игрока", function()
safeFling(FEATURE.closestPlayer, "Ближайший игрок", COMPAT.setStatus)
end, ACCENT)
COMPAT.addButton(PAGE.fling, "🎲  Флинг случайного игрока", function()
safeFling(function()
local choices = {}
for _, player in ipairs(Players:GetPlayers()) do
if player ~= lp and COMPAT.getHRP(player) and COMPAT.getHum(player) and COMPAT.getHum(player).Health > 0 then table.insert(choices, player) end
end
return #choices > 0 and choices[math.random(1, #choices)] or nil
end, "Случайный игрок", COMPAT.setStatus)
end)
COMPAT.addButton(PAGE.fling, "❤️  Флинг игрока с малым HP", function()
safeFling(function() return FEATURE.healthTarget(true) end, "Игрок с малым HP", COMPAT.setStatus)
end)
COMPAT.addButton(PAGE.fling, "💪  Флинг игрока с большим HP", function()
safeFling(function() return FEATURE.healthTarget(false) end, "Игрок с большим HP", COMPAT.setStatus)
end)
COMPAT.addToggle(PAGE.fling, "Луп-флинг случайных игроков", false, function(v)
state.loopRandomFling = v
if not v then return end
task.spawn(function()
while state.loopRandomFling and not hubClosed do
if not flinging then
local choices = {}
for _, player in ipairs(Players:GetPlayers()) do
local hum = COMPAT.getHum(player)
if player ~= lp and COMPAT.getHRP(player) and hum and hum.Health > 0 then table.insert(choices, player) end
end
if #choices > 0 then safeFling(function() return choices[math.random(1, #choices)] end, "Случайный игрок", COMPAT.setStatus) end
end
task.wait(math.max(cfg.flingTime + 0.25, 0.5))
end
end)
end)
COMPAT.addButton(PAGE.fling, "■  Остановить текущий флинг", function()
if activeFlingStop then activeFlingStop() end
state.flingBatchStop = true
state.loopFling = false
state.loopRandomFling = false
local selectedLoop = REG.toggles["Луп-флинг выбранного"]
local randomLoop = REG.toggles["Луп-флинг случайных игроков"]
if selectedLoop then selectedLoop.set(false, true) end
if randomLoop then randomLoop.set(false, true) end
COMPAT.setStatus("Остановка флинга запрошена", Color3.fromRGB(232, 176, 78))
end, Color3.fromRGB(150, 60, 80))
COMPAT.addSection(PAGE.misc, "Дополнительные инструменты")
COMPAT.addButton(PAGE.misc, "↻  Перезайти в текущую игру", function()
local ok, err = pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
end)
if not ok then COMPAT.setStatus("Не удалось перезайти: " .. tostring(err), Color3.fromRGB(228, 96, 106)) end
end)
COMPAT.addButton(PAGE.misc, "📋  Скопировать UserId", function()
if COMPAT.setclipboard then pcall(COMPAT.setclipboard, tostring(lp.UserId)); COMPAT.setStatus("UserId скопирован", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Нет setclipboard в executor", Color3.fromRGB(232, 176, 78)) end
end)
COMPAT.addButton(PAGE.misc, "📋  Скопировать JobId", function()
if COMPAT.setclipboard then pcall(COMPAT.setclipboard, tostring(game.JobId)); COMPAT.setStatus("JobId скопирован", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Нет setclipboard в executor", Color3.fromRGB(232, 176, 78)) end
end)
COMPAT.addButton(PAGE.misc, "📋  Скопировать PlaceId", function()
if COMPAT.setclipboard then pcall(COMPAT.setclipboard, tostring(game.PlaceId)); COMPAT.setStatus("PlaceId скопирован", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Нет setclipboard в executor", Color3.fromRGB(232, 176, 78)) end
end)
COMPAT.addButton(PAGE.misc, "🎥  Сбросить камеру", function()
local camera = workspace.CurrentCamera
local hum = COMPAT.getHum()
if camera and hum then camera.CameraType = Enum.CameraType.Custom; camera.CameraSubject = hum; COMPAT.setStatus("Камера сброшена", Color3.fromRGB(74, 200, 140)) end
end)
COMPAT.addButton(PAGE.misc, "💾  Сохранить настройки сейчас", function()
if COMPAT.saveActive and COMPAT.saveActive() then COMPAT.setStatus("Настройки сохранены", Color3.fromRGB(74, 200, 140)) else COMPAT.setStatus("Сохранено только в памяти или нет writefile", Color3.fromRGB(232, 176, 78)) end
end, ACCENT)
COMPAT.addSection(PAGE.move, "Перемещение")
local setNoclipUI = COMPAT.addToggle(PAGE.move, "Ноклип", false, COMPAT.setNoclip)
local setFlyUI = COMPAT.addToggle(PAGE.move, "Флай (WASD · джойстик · ▲▼)", false, COMPAT.setFly)
COMPAT.addSlider(PAGE.move, "Скорость флая", 20, 200, cfg.flySpeed, function(v) cfg.flySpeed = v end)
COMPAT.addToggle(PAGE.move, "Бесконечный прыжок", false, function(v) state.infJump = v end)
local setSGUI = COMPAT.addToggle(PAGE.move, "Спид-глич (авто-прыжки)", false, function(v) state.speedGlitch = v end)
COMPAT.addSlider(PAGE.move, "Скорость спид-глича", 20, 200, cfg.sgSpeed, function(v) cfg.sgSpeed = v end)
COMPAT.addSection(PAGE.move, "Параметры персонажа")
COMPAT.addToggle(PAGE.move, "Своя скорость бега", false, function(v)
state.speed = v
if not v then local h = COMPAT.getHum(); if h then h.WalkSpeed = 16 end end
end)
COMPAT.addSlider(PAGE.move, "WalkSpeed", 16, 120, cfg.walkSpeed, function(v) cfg.walkSpeed = v end)
COMPAT.addToggle(PAGE.move, "Своя высота прыжка", false, function(v)
state.jump = v
if not v then local h = COMPAT.getHum(); if h then h.JumpPower = 50 end end
end)
COMPAT.addSlider(PAGE.move, "JumpPower", 50, 200, cfg.jumpPower, function(v) cfg.jumpPower = v end)
COMPAT.addSection(PAGE.fling, "Тач-флинг")
local setTouchFlingUI = COMPAT.addToggle(PAGE.fling, "Тач-флинг (касайся игроков)", false, function(v)
setTouchFling(v)
COMPAT.setStatus(v and "✔ Тач-флинг включён — касайся игроков" or "Тач-флинг выключен",
v and Color3.fromRGB(74, 200, 140) or nil)
end)
COMPAT.addSection(PAGE.fling, "Быстрый флинг")
COMPAT.addSlider(PAGE.fling, "Длительность (×0.1 c)", 5, 40, math.floor(cfg.flingTime * 10),
function(v) cfg.flingTime = v / 10 end)
COMPAT.addSlider(PAGE.fling, "Сила флинга", 1, 50, cfg.flingPower, function(v) cfg.flingPower = v end)
COMPAT.addSlider(PAGE.fling, "Радиус обхода", 10, 45, math.floor((tonumber(cfg.flingRadius) or 1.8) * 10), function(v) cfg.flingRadius = v / 10 end)
COMPAT.addSlider(PAGE.fling, "Подъём при вращении (×0.1)", 0, 30, math.floor((tonumber(cfg.flingLift) or 0.8) * 10), function(v) cfg.flingLift = v / 10 end)
COMPAT.addSlider(PAGE.fling, "Скорость вращения (%)", 50, 180, math.floor((tonumber(cfg.flingOrbit) or 1) * 100), function(v) cfg.flingOrbit = v / 100 end)
do
local flingInfo = Instance.new("TextLabel")
flingInfo.Size = UDim2.new(1, 0, 0, 0)
flingInfo.AutomaticSize = Enum.AutomaticSize.Y
flingInfo.BackgroundColor3 = Color3.fromRGB(35, 31, 51)
flingInfo.BackgroundTransparency = 0.08
flingInfo.Font = Enum.Font.Gotham
flingInfo.TextSize = TOUCH_DEVICE and 11 or 12
flingInfo.TextColor3 = DIM
flingInfo.TextWrapped = true
flingInfo.TextXAlignment = Enum.TextXAlignment.Left
flingInfo.Text = "Флинг использует локальную физику персонажа. Сервер MM2 может ограничивать или отменять такие импульсы; гарантировать отбрасывание другого игрока нельзя."
flingInfo.Parent = PAGE.fling
COMPAT.corner(flingInfo, 8)
local flingInfoPadding = Instance.new("UIPadding")
flingInfoPadding.PaddingTop = UDim.new(0, 8)
flingInfoPadding.PaddingBottom = UDim.new(0, 8)
flingInfoPadding.PaddingLeft = UDim.new(0, 10)
flingInfoPadding.PaddingRight = UDim.new(0, 10)
flingInfoPadding.Parent = flingInfo
end
COMPAT.addButton(PAGE.fling, "🌀  Флинг шерифа", function()
safeFling(function() return COMPAT.findByRole("Sheriff") end, "Шериф", COMPAT.setStatus)
end)
COMPAT.addButton(PAGE.fling, "🌀  Флинг убийцы", function()
safeFling(function() return COMPAT.findByRole("Murderer") end, "Убийца", COMPAT.setStatus)
end)
COMPAT.addButton(PAGE.fling, "💥  Флинг всех", function()
if flinging then COMPAT.setStatus("Флинг уже выполняется", Color3.fromRGB(232, 176, 78)); return end
flinging = true
state.loopFling = false
state.loopRandomFling = false
state.flingBatchStop = false
task.spawn(function()
local completed = 0
local ok, err = xpcall(function()
local roster = Players:GetPlayers()
for _, player in ipairs(roster) do
if hubClosed or state.flingBatchStop then break end
if player ~= lp and player.Parent == Players and COMPAT.getHRP(player) and COMPAT.getHum(player) and COMPAT.getHum(player).Health > 0 then
COMPAT.setStatus("Флинг → " .. player.Name, ACCENT)
local did = flingPlayer(player, cfg.flingTime)
if did then completed += 1 end
task.wait(0.12)
end
end
end, function(message) return tostring(message) end)
flinging = false
state.flingBatchStop = false
if not ok then activeFlingStop = nil end
if not hubClosed then
if ok then COMPAT.setStatus("✔ Завершено: " .. tostring(completed), Color3.fromRGB(74, 200, 140))
else COMPAT.setStatus("Ошибка группового флинга: " .. tostring(err), Color3.fromRGB(228, 96, 106)) end
end
end)
end, Color3.fromRGB(150, 60, 80))
COMPAT.addSection(PAGE.fling, "Выбрать игрока")
local fl = {selected = nil, filter = "", cards = {}}
do
local search = Instance.new("TextBox")
search.Size = UDim2.new(1, 0, 0, 32)
search.BackgroundColor3 = ITEM
search.TextColor3 = TEXT
search.PlaceholderColor3 = DIM
search.PlaceholderText = tr("Поиск игрока…")
search.Text = ""
search.ClearTextOnFocus = false
search.Font = Enum.Font.Gotham
search.TextSize = 13
search.Parent = PAGE.fling
COMPAT.corner(search, 8)
search:GetPropertyChangedSignal("Text"):Connect(function()
fl.filter = search.Text
if fl.refresh then fl.refresh() end
end)
end
COMPAT.addButton(PAGE.fling, "🎯  Флинг выбранного", function()
local t = fl.selected
if not (t and t.Parent) then
COMPAT.setStatus("✖ Сначала выбери игрока в списке", Color3.fromRGB(232, 176, 78))
return
end
safeFling(function() return t end, t.Name, COMPAT.setStatus)
end, ACCENT)
fl.loopUI = COMPAT.addToggle(PAGE.fling, "Луп-флинг выбранного", false, function(v)
state.loopFling = v
if not v then return end
if not (fl.selected and fl.selected.Parent) then
state.loopFling = false
fl.loopUI(false, true)
COMPAT.setStatus("✖ Сначала выбери игрока в списке", Color3.fromRGB(232, 176, 78))
return
end
task.spawn(function()
while state.loopFling and not hubClosed do
local t = fl.selected
if t and t.Parent and COMPAT.getHRP(t) and not flinging then
flinging = true
COMPAT.setStatus("Флинг → " .. t.Name, ACCENT)
local ok, err = pcall(flingPlayer, t, cfg.flingTime)
flinging = false
if not ok then COMPAT.setStatus("Ошибка флинга: " .. tostring(err), Color3.fromRGB(228, 96, 106)) end
end
task.wait(0.35)
end
end)
end)
do
local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, 0, 0, 0)
playerListFrame.AutomaticSize = Enum.AutomaticSize.Y
playerListFrame.BackgroundTransparency = 1
playerListFrame.Parent = PAGE.fling
local plLayout = Instance.new("UIListLayout", playerListFrame)
plLayout.Padding = UDim.new(0, 5)
local function refreshPlayers()
for _, c in ipairs(playerListFrame:GetChildren()) do
if c:IsA("GuiObject") then c:Destroy() end
end
fl.cards = {}
if fl.selected and not fl.selected.Parent then fl.selected = nil end
local q = fl.filter:lower()
for _, p in ipairs(Players:GetPlayers()) do
if p ~= lp and (q == "" or p.Name:lower():find(q, 1, true)
or p.DisplayName:lower():find(q, 1, true)) then
local isSel = fl.selected == p
local role = COMPAT.roleOf(p)
local card = Instance.new("TextButton")
card.Size = UDim2.new(1, 0, 0, 46)
card.BackgroundColor3 = ITEM
card.Text = ""
card.AutoButtonColor = false
card.Parent = playerListFrame
COMPAT.corner(card, 9)
local cs = Instance.new("UIStroke")
cs.Color = isSel and ACCENT or Color3.new(1, 1, 1)
cs.Thickness = isSel and 1.6 or 1
cs.Transparency = isSel and 0.1 or 0.88
cs.Parent = card
local av = Instance.new("ImageLabel")
av.Position = UDim2.new(0, 7, 0.5, -17)
av.Size = UDim2.new(0, 34, 0, 34)
av.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. p.UserId .. "&w=60&h=60"
av.Parent = card
COMPAT.corner(av, 17)
local nm = Instance.new("TextLabel")
nm.Position = UDim2.new(0, 48, 0, 6)
nm.Size = UDim2.new(1, -140, 0, 18)
nm.BackgroundTransparency = 1
nm.Font = Enum.Font.GothamSemibold
nm.TextSize = 13
nm.TextColor3 = TEXT
nm.TextXAlignment = Enum.TextXAlignment.Left
nm.TextTruncate = Enum.TextTruncate.AtEnd
nm.Text = p.DisplayName
nm.Parent = card
local sub = Instance.new("TextLabel")
sub.Position = UDim2.new(0, 48, 0, 25)
sub.Size = UDim2.new(1, -140, 0, 16)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 11
sub.TextColor3 = ROLE_COLORS[role]
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextTruncate = Enum.TextTruncate.AtEnd
sub.Text = "@" .. p.Name .. " · " .. role
sub.Parent = card
fl.cards[p] = sub
local fb = Instance.new("TextButton")
fb.Position = UDim2.new(1, -86, 0.5, -14)
fb.Size = UDim2.new(0, 78, 0, 28)
fb.BackgroundColor3 = Color3.fromRGB(150, 60, 80)
fb.Font = Enum.Font.GothamBold
fb.TextSize = 12
fb.TextColor3 = TEXT
fb.Text = "🌀 " .. tr("Флинг")
fb.Parent = card
COMPAT.corner(fb, 7)
fb.MouseButton1Click:Connect(function()
safeFling(function() return p end, p.Name, COMPAT.setStatus)
end)
card.MouseButton1Click:Connect(function()
fl.selected = (fl.selected == p) and nil or p
refreshPlayers()
end)
end
end
end
fl.refresh = refreshPlayers
task.spawn(function()
while not hubClosed do
task.wait(1.5)
if PAGE.fling.Visible and not hubClosed then
for p, lbl in pairs(fl.cards) do
if lbl.Parent and p.Parent then
local role = COMPAT.roleOf(p)
lbl.Text = "@" .. p.Name .. " · " .. role
lbl.TextColor3 = ROLE_COLORS[role]
end
end
end
end
end)
COMPAT.addButton(PAGE.fling, "↻  Обновить список игроков", refreshPlayers)
COMPAT.keepConnection(Players.PlayerAdded:Connect(function() task.wait(0.5); if not hubClosed then refreshPlayers() end end))
COMPAT.keepConnection(Players.PlayerRemoving:Connect(function() task.wait(0.1); if not hubClosed then refreshPlayers() end end))
refreshPlayers()
end
COMPAT.addSection(PAGE.misc, "Совместимость")
COMPAT.addButton(PAGE.misc, "Проверить executor / API", function()
COMPAT.setStatus(COMPAT.report(), Color3.fromRGB(74, 200, 140))
end, ACCENT)
COMPAT.addSection(PAGE.misc, "Лоадер")
do
local runBtn
local busy = false
runBtn = COMPAT.addButton(PAGE.misc, "▶  Запустить внешний лоадер", function()
if busy then return end
if LOADER_URL == "" then
COMPAT.setStatus("✖ Не указан LOADER_URL", Color3.fromRGB(228, 96, 106))
return
end
busy = true
runBtn.Text = tr("Загрузка...")
task.spawn(function()
COMPAT.setStatus("1/3 Скачиваю лоадер...", Color3.fromRGB(232, 176, 78))
local okGet, body = fetchWithTimeout(LOADER_URL, 15)
if not okGet then
COMPAT.setStatus("✖ Скачивание: " .. tostring(body), Color3.fromRGB(228, 96, 106))
runBtn.Text = tr("▶  Повторить"); busy = false; return
end
if not COMPAT.loadstring then
COMPAT.setStatus("✖ Executor не поддерживает loadstring", Color3.fromRGB(228, 96, 106))
runBtn.Text = tr("▶  Повторить"); busy = false; return
end
COMPAT.setStatus("2/3 Компилирую (" .. #body .. " байт)...", Color3.fromRGB(232, 176, 78))
local chunk, err = COMPAT.loadstring(body)
if not chunk then
COMPAT.setStatus("✖ Компиляция: " .. tostring(err), Color3.fromRGB(228, 96, 106))
runBtn.Text = tr("▶  Повторить"); busy = false; return
end
COMPAT.setStatus("3/3 Лоадер запущен", Color3.fromRGB(74, 200, 140))
runBtn.Text = tr("✔  Запущено")
task.spawn(function()
local okRun, runErr = pcall(chunk)
if not okRun then
COMPAT.setStatus("✖ Лоадер: " .. tostring(runErr), Color3.fromRGB(228, 96, 106))
runBtn.Text = tr("▶  Повторить")
end
busy = false
end)
end)
end, ACCENT)
end
COMPAT.addSection(PAGE.misc, "Защита")
local setAFUI = COMPAT.addToggle(PAGE.misc, "Анти-флинг", false, setAntiFling)
COMPAT.addToggle(PAGE.misc, "Анти-кик (только клиентский)", false, setAntiKick)
COMPAT.addToggle(PAGE.misc, "Анти-AFK", false, setAntiAfk)
COMPAT.addSection(PAGE.misc, "Голосование")
COMPAT.addToggle(PAGE.misc, "Авто-голосование", false, setAutoVote)
COMPAT.addToggle(PAGE.misc, "Случайный вариант", false, function(v) cfg.voteRandom = v end)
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
voteBox.Parent = PAGE.misc
COMPAT.corner(voteBox, 8)
voteBox.FocusLost:Connect(function()
local words = {}
for w in voteBox.Text:gmatch("[^,]+") do
w = w:gsub("^%s+", ""):gsub("%s+$", "")
if w ~= "" then table.insert(words, w) end
end
if #words > 0 then cfg.voteWords = words end
end)
COMPAT.addSection(PAGE.misc, "Отладка")
local spyOn, oldNC = false, nil
COMPAT.addToggle(PAGE.misc, "Шпион remote (вывод в F9)", false, function(v)
spyOn = v
if v and COMPAT.hookmetamethod and COMPAT.getnamecallmethod and not oldNC then
local old
local ok, result = pcall(function()
return COMPAT.hookmetamethod(game, "__namecall", function(self, ...)
local m = COMPAT.getnamecallmethod()
if spyOn and (m == "FireServer" or m == "InvokeServer") then
warn("[SPY]", m, self:GetFullName(), ...)
end
return old(self, ...)
end)
end)
if ok and type(result) == "function" then
old, oldNC = result, result
else
spyOn = false
COMPAT.setStatus("✖ Executor не смог установить remote-spy hook", Color3.fromRGB(228, 96, 106))
end
elseif v then
spyOn = false
COMPAT.setStatus("✖ Executor не поддерживает remote-spy hook", Color3.fromRGB(228, 96, 106))
end
end)
COMPAT.addSection(PAGE.misc, "Меню")
COMPAT.addButton(PAGE.misc, "⛔  Выключить всё и закрыть", function()
if shutdownHub then shutdownHub() end
end, Color3.fromRGB(180, 55, 65))
do
local espTimer, effectTimer, coinEspTimer = 0, 0, 0
conns.main = RunService.Heartbeat:Connect(function(dt)
if state.killAura and not flinging then killAuraTick() end
if state.autoGun then autoGunTick() end
if state.autoKnife or state.autoEquipGun then FEATURE.autoEquipTick() end
if state.speedGlitch then COMPAT.speedGlitchTick() end
if state.troll then trollTick() end
local hum = COMPAT.getHum()
if hum then
if state.antiSit and hum.Sit then hum.Sit = false; pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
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
if state.roleTracers then FEATURE.updateRoleTracers() end
if state.aimFovCircle then FEATURE.updateAimCircle() end
updateGodlyVisual()
end
coinEspTimer += dt
if state.coinESP and coinEspTimer >= 0.5 then
 coinEspTimer = 0
 FEATURE.updateCoinESP()
end
effectTimer += dt
if state.hideLocalEffects and effectTimer >= 1 then
 effectTimer = 0
 FEATURE.setLocalEffectsHidden(true)
end
end)
end
conns.charAdded = lp.CharacterAdded:Connect(function()
task.wait(1)
if state.fly then COMPAT.setFly(true) end
end)
local Lighting = game:GetService("Lighting")
local blur = Instance.new("BlurEffect")
blur.Name = "MM2HubBlur"
blur.Size = cfg.blur
blur.Parent = Lighting
local menuScale = Instance.new("UIScale")
menuScale.Parent = win
local desktopWindowSize = Vector2.new(520, 380)
local desktopSideSize = 120
local desktopContentX = 136
local function baseScale()
local vp = currentViewport()
if COMPAT.phoneLayoutActive() then return math.clamp(cfg.uiScale / 100, 0.78, 1) end
return math.clamp(math.min(vp.X / 600, vp.Y / 420), 0.5, 1) * (cfg.uiScale / 100)
end
local function applyResponsiveMenu()
if hubClosed or not win or not win.Parent then return end
local vp = currentViewport()
local phone = COMPAT.phoneLayoutActive()
win.AnchorPoint = Vector2.new(0.5, 0.5)
win.Position = UDim2.fromScale(0.5, 0.5)
if phone then
local width = math.max(236, math.floor(math.min(vp.X - 12, 760)))
local height = math.max(224, math.floor(math.min(vp.Y - 18, vp.Y * 0.92)))
win.Size = UDim2.fromOffset(width, height)
local headerHeight = math.clamp(math.floor(height * 0.085), 40, 50)
local sideWidth = math.clamp(math.floor(width * 0.29), 74, 116)
top.Size = UDim2.new(1, 0, 0, headerHeight)
title.TextSize = 14
hideBtn.Size = UDim2.fromOffset(32, 30)
closeBtn.Size = UDim2.fromOffset(32, 30)
hideBtn.Position = UDim2.new(1, -72, 0, 6)
closeBtn.Position = UDim2.new(1, -36, 0, 6)
side.Size = UDim2.new(0, sideWidth, 1, -(headerHeight + 18))
side.Position = UDim2.new(0, 8, 0, headerHeight + 6)
content.Position = UDim2.new(0, sideWidth + 16, 0, headerHeight + 6)
content.Size = UDim2.new(1, -(sideWidth + 24), 1, -(headerHeight + 48))
REG.statusPill.Position = UDim2.new(0, sideWidth + 16, 1, -29)
REG.statusPill.Size = UDim2.new(1, -(sideWidth + 24), 0, 22)
sideLayout.Padding = UDim.new(0, 6)
for _, child in ipairs(side:GetChildren()) do
if child:IsA("TextButton") then
child.Size = UDim2.new(1, 0, 0, 42)
child.TextSize = 11
end
end
menuScale.Scale = baseScale()
else
win.Size = UDim2.fromOffset(desktopWindowSize.X, desktopWindowSize.Y)
top.Size = UDim2.new(1, 0, 0, 38)
title.TextSize = 15
hideBtn.Size = UDim2.fromOffset(26, 26)
closeBtn.Size = UDim2.fromOffset(26, 26)
hideBtn.Position = UDim2.new(1, -66, 0, 6)
closeBtn.Position = UDim2.new(1, -34, 0, 6)
side.Size = UDim2.new(0, desktopSideSize, 1, -50)
side.Position = UDim2.new(0, 8, 0, 44)
content.Position = UDim2.new(0, desktopContentX, 0, 44)
content.Size = UDim2.new(1, -144, 1, -80)
REG.statusPill.Position = UDim2.new(0, desktopContentX, 1, -29)
REG.statusPill.Size = UDim2.new(1, -desktopContentX - 16, 0, 22)
sideLayout.Padding = UDim.new(0, 4)
for _, child in ipairs(side:GetChildren()) do
if child:IsA("TextButton") then
child.Size = UDim2.new(1, 0, 0, 32)
child.TextSize = 13
end
end
menuScale.Scale = baseScale()
end
end
applyResponsiveMenu()
COMPAT.keepConnection(RunService.RenderStepped:Connect(function()
local camera = workspace.CurrentCamera
if camera and not hubClosed then
local vp = camera.ViewportSize
local last = REG.lastViewport
if not last or last.X ~= vp.X or last.Y ~= vp.Y then
REG.lastViewport = vp
applyResponsiveMenu()
if REG.layout then REG.layout() end
end
end
end))
menuScale.Scale = baseScale() * 0.88
COMPAT.tween(menuScale, 0.35, {Scale = baseScale()})
local hidden = false
local function toggleMenu()
if hubClosed then return end
hidden = not hidden
if hidden then
COMPAT.tween(menuScale, 0.18, {Scale = baseScale() * 0.92})
COMPAT.tween(blur, 0.18, {Size = 0})
task.delay(0.18, function()
if hidden then win.Visible = false end
end)
else
menuScale.Scale = baseScale() * 0.92
win.Visible = true
COMPAT.tween(menuScale, 0.2, {Scale = baseScale()})
COMPAT.tween(blur, 0.2, {Size = cfg.blur})
end
end
hideBtn.MouseButton1Click:Connect(toggleMenu)
closeBtn.MouseButton1Click:Connect(function() if shutdownHub then shutdownHub() end end)
conns.key = UserInputService.InputBegan:Connect(function(i, gp)
if not hubClosed and not gp and i.KeyCode == Enum.KeyCode.RightShift then toggleMenu() end
end)
do
local toast = Instance.new("TextLabel")
toast.AnchorPoint = Vector2.new(0.5, 1)
toast.Position = UDim2.new(0.5, 0, 1, TOUCH_DEVICE and -54 or -24)
toast.Size = TOUCH_DEVICE and UDim2.new(0.90, 0, 0, 36) or UDim2.new(0, 340, 0, 28)
toast.BackgroundColor3 = PANEL
toast.BackgroundTransparency = 0.15
toast.Font = Enum.Font.GothamMedium
toast.TextSize = TOUCH_DEVICE and 12 or 13
toast.TextColor3 = TEXT
toast.Visible = false
toast.Parent = gui
COMPAT.corner(toast, 10)
COMPAT.stroke(toast, ACCENT, 1)
local baseSetStatus, toastMark = COMPAT.setStatus, 0
function COMPAT.setStatus(t, c)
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
end
do
local en = {
["Телефон: меню подстраивается под портретную и альбомную ориентацию. Для движения используйте стандартный джойстик Roblox; в режиме полёта кнопки ▲ и ▼ отвечают за высоту. Перетащите экранные кнопки через режим ✥."] = "Phone: the menu adapts to portrait and landscape screens. Use the standard Roblox joystick to move; while flying, ▲ and ▼ control altitude. Drag on-screen buttons with the ✥ edit control.",
["Телефон"] = "Phone", ["Компактные подписи кнопок"] = "Compact button labels", ["Прозрачность кнопок"] = "Button transparency", ["Расстояние между кнопками"] = "Button spacing", ["⇄  Перенести панель на другую сторону"] = "⇄  Move dock to the other side", ["↺  Сбросить расположение панели"] = "↺  Reset dock position", ["⛶  Подогнать меню под экран"] = "⛶  Fit menu to screen",
["Свернуть"] = "Collapse", ["Двигать"] = "Move", ["Взять пистолет"] = "Grab gun",
["Выстрел в убийцу"] = "Shoot murderer", ["Авто-фарм"] = "Auto-farm", ["Флинг убийцы"] = "Fling murderer",
["Флинг шерифа"] = "Fling sheriff", ["Спид-глич"] = "Speed glitch", ["Полёт"] = "Fly",
["Бег-тролль"] = "Troll run", ["Стоп анимации"] = "Stop emote", ["ВКЛ"] = "ON", ["ВЫКЛ"] = "OFF",
["Открыть или скрыть меню"] = "Open or hide the menu",
["Скрыть или показать остальные кнопки"] = "Hide or show the other buttons",
["Режим перемещения кнопок"] = "Button move mode",
["Подобрать выпавший пистолет шерифа"] = "Pick up the sheriff's dropped gun",
["Выстрелить в убийцу (нужен пистолет)"] = "Shoot the murderer (gun required)",
["Собирать монеты автоматически"] = "Collect coins automatically",
["Отбросить убийцу"] = "Fling the murderer", ["Отбросить шерифа"] = "Fling the sheriff",
["Отбрасывает всех, кого касаешься"] = "Flings everyone you touch",
["Ускорение авто-прыжками"] = "Speed boost via auto-jumps",
["Летать (▲ ▼ — вверх и вниз)"] = "Fly (▲ ▼ = up and down)",
["Проходить сквозь стены"] = "Walk through walls",
["Быстрый бег с медленной анимацией"] = "Fast run with slow-looking legs",
["Защита от чужого флинга"] = "Protection from other people's fling",
["Держи: лететь вверх"] = "Hold: fly up", ["Держи: лететь вниз"] = "Hold: fly down",
["Остановить эмоцию"] = "Stop the emote",
["Размер кнопок"] = "Button size", ["↺  Сбросить положение кнопок"] = "↺  Reset button positions",
["Удаление экранных кнопок"] = "Remove on-screen buttons", ["Вернуть все экранные кнопки"] = "Restore all on-screen buttons",
["Godly визуал"] = "Godly visuals", ["Godly-визуал ножа (локально)"] = "Godly knife visual (local only)",
["✔ Все экранные кнопки восстановлены"] = "✔ All on-screen buttons restored",
["✦ Godly-эффект включён только на твоём экране"] = "✦ Godly effect is visible only on your screen",
["Godly-эффект выключен"] = "Godly effect disabled",
["✔ Кнопки возвращены на место"] = "✔ Buttons are back in place",
["Режим перемещения: тащи кнопки пальцем, затем нажми ✥ ещё раз"] = "Move mode: drag the buttons, then tap ✥ again",
["✔ Положение кнопок сохранено"] = "✔ Button positions saved",
}
local de = {
["Телефон"] = "Telefon", ["Компактные подписи кнопок"] = "Kompakte Tastenbeschriftung", ["Прозрачность кнопок"] = "Tastentransparenz", ["Расстояние между кнопками"] = "Tastenabstand", ["⇄  Перенести панель на другую сторону"] = "⇄  Leiste auf die andere Seite", ["↺  Сбросить расположение панели"] = "↺  Leistenposition zurücksetzen", ["⛶  Подогнать меню под экран"] = "⛶  Menü an Bildschirm anpassen",
["Свернуть"] = "Einklappen", ["Двигать"] = "Verschieben", ["Взять пистолет"] = "Pistole holen",
["Выстрел в убийцу"] = "Mörder beschießen", ["Авто-фарм"] = "Auto-Farm", ["Флинг убийцы"] = "Mörder-Fling",
["Флинг шерифа"] = "Sheriff-Fling", ["Спид-глич"] = "Speed-Glitch", ["Полёт"] = "Fliegen",
["Бег-тролль"] = "Troll-Lauf", ["Стоп анимации"] = "Emote stoppen", ["ВКЛ"] = "AN", ["ВЫКЛ"] = "AUS",
["Открыть или скрыть меню"] = "Menü öffnen oder verstecken",
["Скрыть или показать остальные кнопки"] = "Andere Tasten aus- oder einblenden",
["Режим перемещения кнопок"] = "Tasten-Verschiebemodus",
["Подобрать выпавший пистолет шерифа"] = "Fallengelassene Sheriff-Pistole aufheben",
["Выстрелить в убийцу (нужен пистолет)"] = "Auf den Mörder schießen (Pistole nötig)",
["Собирать монеты автоматически"] = "Münzen automatisch sammeln",
["Отбросить убийцу"] = "Mörder wegschleudern", ["Отбросить шерифа"] = "Sheriff wegschleudern",
["Отбрасывает всех, кого касаешься"] = "Schleudert jeden weg, den du berührst",
["Ускорение авто-прыжками"] = "Tempo durch Auto-Sprünge",
["Летать (▲ ▼ — вверх и вниз)"] = "Fliegen (▲ ▼ = hoch und runter)",
["Проходить сквозь стены"] = "Durch Wände gehen",
["Быстрый бег с медленной анимацией"] = "Schnell laufen mit langsamer Animation",
["Защита от чужого флинга"] = "Schutz vor fremdem Fling",
["Держи: лететь вверх"] = "Halten: nach oben", ["Держи: лететь вниз"] = "Halten: nach unten",
["Остановить эмоцию"] = "Emote stoppen",
["Размер кнопок"] = "Tastengröße", ["↺  Сбросить положение кнопок"] = "↺  Tastenpositionen zurücksetzen",
["✔ Кнопки возвращены на место"] = "✔ Tasten zurückgesetzt",
["Режим перемещения: тащи кнопки пальцем, затем нажми ✥ ещё раз"] = "Verschiebemodus: Tasten ziehen, dann ✥ erneut tippen",
["✔ Положение кнопок сохранено"] = "✔ Tastenpositionen gespeichert",
}
for k, v in pairs(en) do TRANSLATIONS.EN[k] = v end
for k, v in pairs(de) do TRANSLATIONS.DE[k] = v end
end
local dock = Instance.new("Frame")
dock.Name = "MobileDock"
dock.Size = UDim2.fromScale(1, 1)
dock.BackgroundTransparency = 1
dock.ZIndex = 30
dock.Parent = gui
local pulseList, extraButtons, order = {}, {}, 0
local COLOR_IDLE_BG = Color3.fromRGB(26, 22, 44)
local COLOR_ON_BG   = Color3.fromRGB(28, 70, 58)
local COLOR_ON      = Color3.fromRGB(80, 230, 150)
REG.dockButtons, REG.dockEdit, REG.drag = {}, false, nil
REG.isPress = function(i)
return i.UserInputType == Enum.UserInputType.Touch
or i.UserInputType == Enum.UserInputType.MouseButton1
end
REG.layout = function()
local vp = currentViewport()
local phone = COMPAT.phoneLayoutActive()
local size = math.clamp(tonumber(cfg.dockSize) or 60, phone and 46 or 40, phone and 76 or 90)
local gap = math.clamp(tonumber(cfg.dockGap) or 8, 4, 18)
local margin = phone and 8 or 10
local topSafe = phone and 64 or 8
local bottomSafe = phone and 92 or 8
local list = {}
for _, item in ipairs(REG.dockButtons) do
if item.btn and item.btn.Visible then table.insert(list, item) end
end
local usableHeight = math.max(vp.Y - topSafe - bottomSafe, size + gap)
local perCol = math.max(1, math.floor(usableHeight / (size + gap)))
if type(cfg.dockPos) ~= "table" then cfg.dockPos = {} end
for idx, item in ipairs(list) do
local b = item.btn
b.Size = UDim2.fromOffset(size, size)
b.BackgroundTransparency = math.clamp((tonumber(cfg.dockAlpha) or 25) / 100, 0, 0.8)
local saved = cfg.dockPos[item.key]
if type(saved) == "table" and type(saved.x) == "number" and type(saved.y) == "number" then
local maxX = math.max(0, (vp.X - size - 2) / math.max(vp.X, 1))
local maxY = math.max(0, (vp.Y - size - 2) / math.max(vp.Y, 1))
local x = math.clamp(saved.x, 0, maxX)
local y = math.clamp(saved.y, 0, maxY)
b.Position = UDim2.new(x, 0, y, 0)
else
local c = math.floor((idx - 1) / perCol)
local r = (idx - 1) % perCol
local fromLeft = string.upper(tostring(cfg.dockSide or "RIGHT")) == "LEFT"
local x
if fromLeft then
x = margin + c * (size + gap)
else
x = vp.X - margin - (c + 1) * (size + gap) + gap
end
local y = topSafe + r * (size + gap)
x = math.clamp(x, 2, math.max(vp.X - size - 2, 2))
y = math.clamp(y, 2, math.max(vp.Y - size - 2, 2))
b.Position = UDim2.fromOffset(x, y)
end
local icon = b:FindFirstChild("DockIcon")
if icon then icon.TextSize = phone and math.clamp(math.floor(size * 0.36), 18, 27) or 22 end
local label = b:FindFirstChild("DockLabel")
if label then
label.Visible = not cfg.dockCompact
label.TextSize = phone and 9 or 10
end
end
end
COMPAT.keepConnection(UserInputService.InputChanged:Connect(function(i)
local d = REG.drag
if not d or not REG.dockEdit then return end
if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
local dv = Vector2.new(i.Position.X - d.start.X, i.Position.Y - d.start.Y)
if dv.Magnitude > 4 then d.moved = true end
if d.moved then
local sz, bs = dock.AbsoluteSize, d.b.AbsoluteSize
local x = math.clamp(d.origin.X + dv.X, 0, math.max(sz.X - bs.X, 0))
local y = math.clamp(d.origin.Y + dv.Y, 0, math.max(sz.Y - bs.Y, 0))
d.b.Position = UDim2.new(x / math.max(sz.X, 1), 0, y / math.max(sz.Y, 1), 0)
end
end
end))
COMPAT.keepConnection(UserInputService.InputEnded:Connect(function(i)
local d = REG.drag
if d and REG.isPress(i) then
REG.drag = nil
if d.moved then
if type(cfg.dockPos) ~= "table" then cfg.dockPos = {} end
cfg.dockPos[d.key] = {x = d.b.Position.X.Scale, y = d.b.Position.Y.Scale}
end
end
end))
local function bindViewportCamera(camera)
if not camera then return end
COMPAT.keepConnection(camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
if REG.layout then REG.layout() end
if applyResponsiveMenu then applyResponsiveMenu() end
end))
end
bindViewportCamera(workspace.CurrentCamera)
COMPAT.keepConnection(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
bindViewportCamera(workspace.CurrentCamera)
if REG.layout then REG.layout() end
if applyResponsiveMenu then applyResponsiveMenu() end
end))
local function mobileButton(icon, label, onClick, getOn, isExtra, hint, quiet)
order += 1
local b = Instance.new("TextButton")
b.LayoutOrder = order
b.Size = UDim2.fromOffset(cfg.dockSize, cfg.dockSize)
b.BackgroundColor3 = COLOR_IDLE_BG
b.BackgroundTransparency = math.clamp((tonumber(cfg.dockAlpha) or 25) / 100, 0, 0.8)
b.AutoButtonColor = false
b.Text = ""
b.Visible = not (type(cfg.dockHidden) == "table" and cfg.dockHidden[label] == true)
b.ZIndex = 31
b.Parent = dock
COMPAT.corner(b, 14)
local s = Instance.new("UIStroke")
s.Color = ACCENT
s.Thickness = 2
s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
s.Parent = b
local ic = Instance.new("TextLabel")
ic.Name = "DockIcon"
ic.Position = UDim2.new(0, 0, 0, 3)
ic.Size = UDim2.new(1, 0, 0.5, 0)
ic.BackgroundTransparency = 1
ic.Font = Enum.Font.GothamBold
ic.TextSize = TOUCH_DEVICE and 23 or 22
ic.TextColor3 = TEXT
ic.Text = icon
ic.ZIndex = 32
ic.Parent = b
local lb = Instance.new("TextLabel")
lb.Name = "DockLabel"
lb.Position = UDim2.new(0, 3, 0.5, 0)
lb.Size = UDim2.new(1, -6, 0.5, -3)
lb.BackgroundTransparency = 1
lb.Font = Enum.Font.GothamSemibold
lb.TextSize = TOUCH_DEVICE and 9 or 10
lb.TextWrapped = true
lb.Visible = not cfg.dockCompact
lb.TextColor3 = Color3.fromRGB(205, 205, 225)
lb.Text = tr(label)
lb.ZIndex = 32
lb.Parent = b
local dot = Instance.new("Frame")
dot.Position = UDim2.new(1, -13, 0, 5)
dot.Size = UDim2.new(0, 8, 0, 8)
dot.BackgroundColor3 = COLOR_ON
dot.BackgroundTransparency = 1
dot.BorderSizePixel = 0
dot.ZIndex = 33
dot.Parent = b
COMPAT.corner(dot, 4)
b.InputBegan:Connect(function(i)
if REG.dockEdit and REG.isPress(i) then
REG.drag = {b = b, key = label, start = Vector2.new(i.Position.X, i.Position.Y),
origin = b.AbsolutePosition - dock.AbsolutePosition, moved = false}
if hint then
COMPAT.setStatus(tr(label) .. " — " .. tr(hint), Color3.fromRGB(232, 176, 78))
end
end
end)
b.MouseButton1Click:Connect(function()
if REG.dockEdit and not b:GetAttribute("always") then return end
onClick()
if getOn and not quiet then
task.defer(function()
if hubClosed then return end
local on = getOn()
COMPAT.setStatus(tr(label) .. ": " .. (on and tr("ВКЛ") or tr("ВЫКЛ")),
on and Color3.fromRGB(74, 200, 140) or nil)
end)
end
end)
table.insert(pulseList, {stroke = s, btn = b, getOn = getOn, dot = dot})
table.insert(REG.dockButtons, {btn = b, key = label})
if isExtra then table.insert(extraButtons, b) end
return b
end
local function holdButton(icon, label, key, hint)
local b = mobileButton(icon, label, function() end, function() return state[key] end, true, hint, true)
b.InputBegan:Connect(function(i) if REG.isPress(i) and not REG.dockEdit then state[key] = true end end)
b.InputEnded:Connect(function(i) if REG.isPress(i) then state[key] = false end end)
end
local dockMenuButton = mobileButton("☰", "Меню", toggleMenu, nil, false, "Открыть или скрыть меню", true)
dockMenuButton:SetAttribute("always", true)
local collapsed = false
local collapseBtn = mobileButton("👁", "Свернуть", function()
collapsed = not collapsed
for _, eb in ipairs(extraButtons) do eb.Visible = not collapsed end
end, nil, false, "Скрыть или показать остальные кнопки", true)
collapseBtn:SetAttribute("always", true)
REG.editBtn = mobileButton("✥", "Двигать", function()
REG.dockEdit = not REG.dockEdit
REG.drag = nil
if REG.dockEdit then
COMPAT.setStatus("Режим перемещения: тащи кнопки пальцем, затем нажми ✥ ещё раз", Color3.fromRGB(232, 176, 78))
else
if COMPAT.saveActive then pcall(COMPAT.saveActive) end
COMPAT.setStatus("✔ Положение кнопок сохранено", Color3.fromRGB(74, 200, 140))
end
end, function() return REG.dockEdit end, false, "Режим перемещения кнопок", true)
REG.editBtn:SetAttribute("always", true)
mobileButton("🔫", "Взять пистолет", function() task.spawn(COMPAT.grabGunOnce) end, nil, true, "Подобрать выпавший пистолет шерифа")
mobileButton("🎯", "Выстрел в убийцу", function() task.spawn(COMPAT.shootMurderer) end, nil, true, "Выстрелить в убийцу (нужен пистолет)")
mobileButton("💰", "Авто-фарм", function() setFarmUI(not state.farm) end,
function() return state.farm end, true, "Собирать монеты автоматически")
mobileButton("🌀", "Флинг убийцы", function()
safeFling(function() return COMPAT.findByRole("Murderer") end, "Убийца", COMPAT.setStatus)
end, nil, true, "Отбросить убийцу")
mobileButton("🌀", "Флинг шерифа", function()
safeFling(function() return COMPAT.findByRole("Sheriff") end, "Шериф", COMPAT.setStatus)
end, nil, true, "Отбросить шерифа")
mobileButton("🌪", "Тач-флинг", function() setTouchFlingUI(not state.touchFling) end,
function() return state.touchFling end, true, "Отбрасывает всех, кого касаешься")
mobileButton("⚡", "Спид-глич", function() setSGUI(not state.speedGlitch) end,
function() return state.speedGlitch end, true, "Ускорение авто-прыжками")
mobileButton("🕊", "Полёт", function() setFlyUI(not state.fly) end,
function() return state.fly end, true, "Летать (▲ ▼ — вверх и вниз)")
mobileButton("👻", "Ноклип", function() setNoclipUI(not state.noclip) end,
function() return state.noclip end, true, "Проходить сквозь стены")
mobileButton("🐌", "Бег-тролль", function() setTrollUI(not state.troll) end,
function() return state.troll end, true, "Быстрый бег с медленной анимацией")
mobileButton("🛡", "Анти-флинг", function() setAFUI(not state.antiFling) end,
function() return state.antiFling end, true, "Защита от чужого флинга")
holdButton("▲", "Вверх", "flyUp", "Держи: лететь вверх")
holdButton("▼", "Вниз", "flyDown", "Держи: лететь вниз")
mobileButton("⏹", "Стоп анимации", function() COMPAT.stopAnim() end, nil, true, "Остановить эмоцию")
REG.layout()
local openMenuButton
do
local openBtn = Instance.new("ImageButton")
openMenuButton = openBtn
openBtn.Name = "DeltaOpenButton"
openBtn.Size = TOUCH_DEVICE and UDim2.fromOffset(52, 52) or UDim2.fromOffset(44, 44)
openBtn.Position = TOUCH_DEVICE and UDim2.new(0, 12, 0.78, 0) or UDim2.new(0, 12, 0.5, -22)
openBtn.BackgroundColor3 = Color3.fromRGB(26, 22, 44)
openBtn.BackgroundTransparency = 0.25
openBtn.Image = "rbxassetid://116847077757992"
openBtn.ScaleType = Enum.ScaleType.Fit
openBtn.AutoButtonColor = false
openBtn.ZIndex = 50
openBtn.Parent = gui
COMPAT.corner(openBtn, 22)
local openStroke = Instance.new("UIStroke")
openStroke.Color = ACCENT
openStroke.Thickness = 1.5
openStroke.Transparency = 0.2
openStroke.Parent = openBtn
local openPad = Instance.new("UIPadding", openBtn)
openPad.PaddingTop = UDim.new(0, 6)
openPad.PaddingBottom = UDim.new(0, 6)
openPad.PaddingLeft = UDim.new(0, 6)
openPad.PaddingRight = UDim.new(0, 6)
do
local dragging, moved = false, false
local startMouse, startPos
openBtn.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch then
dragging, moved = true, false
startMouse, startPos = i.Position, openBtn.AbsolutePosition
end
end)
COMPAT.keepConnection(UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - startMouse
if d.Magnitude > 6 then moved = true end
if moved then
local vp = currentViewport()
local size = openBtn.AbsoluteSize
local x = math.clamp(startPos.X + d.X, 4, math.max(vp.X - size.X - 4, 4))
local y = math.clamp(startPos.Y + d.Y, 4, math.max(vp.Y - size.Y - 4, 4))
openBtn.Position = UDim2.fromOffset(x, y)
end
end
end))
COMPAT.keepConnection(UserInputService.InputEnded:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch) then
dragging = false
if not moved then toggleMenu() end
end
end))
end
end
shutdownHub = function()
if hubClosed then return end
hubClosed = true
local wasTroll = state.troll
spyOn = false
state.farm = false
farmRunId += 1
for key in pairs(state) do state[key] = false end
flinging = false
if activeFlingStop then
pcall(activeFlingStop)
activeFlingStop = nil
end
if wasTroll then pcall(resetTroll) end
local currentHum = COMPAT.getHum()
if currentHum then
currentHum.PlatformStand = false
currentHum.WalkSpeed = 16
currentHum.UseJumpPower = true
currentHum.JumpPower = 50
end
pcall(COMPAT.setNoclip, false)
pcall(COMPAT.cleanFly)
pcall(clearAllESP)
pcall(FEATURE.clearCoinESP)
pcall(FEATURE.clearRoleTracers)
pcall(FEATURE.setFreezePosition, false)
pcall(FEATURE.setLowGravity, false)
pcall(FEATURE.setLocalEffectsHidden, false)
pcall(clearGodlyVisual)
pcall(restoreWalls, true)
pcall(COMPAT.stopAnim)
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
local hideActions = TOUCH_DEVICE and win.Visible
if type(cfg.dockHidden) ~= "table" then cfg.dockHidden = {} end
for _, item in ipairs(REG.dockButtons) do
local button = item.btn
if button == dockMenuButton then
button.Visible = true
elseif button == collapseBtn or button == REG.editBtn then
button.Visible = dockOn and not hideActions and cfg.dockHidden[item.key] ~= true
else
button.Visible = dockOn and not collapsed and not hideActions and cfg.dockHidden[item.key] ~= true
end
end
if openMenuButton then openMenuButton.Visible = not TOUCH_DEVICE and not win.Visible end
if REG.layout then REG.layout() end
end
win:GetPropertyChangedSignal("Visible"):Connect(applyDock)
applyDock()
COMPAT.addToggle(PAGE.misc, "Экранные кнопки (☰ остаётся)", true, function(v)
dockOn = v
applyDock()
end)
conns.pulse = RunService.RenderStepped:Connect(function()
local k = (math.sin(os.clock() * 3) + 1) / 2
for _, e in ipairs(pulseList) do
local on = e.getOn and e.getOn() or false
e.stroke.Thickness = 1.5 + k * (on and 3 or 1.5)
e.stroke.Transparency = 0.45 - k * 0.4
e.stroke.Color = REG.dockEdit and Color3.fromRGB(255, 200, 80) or (on and COLOR_ON or ACCENT)
e.btn.BackgroundColor3 = on and COLOR_ON_BG or COLOR_IDLE_BG
if e.dot then e.dot.BackgroundTransparency = on and 0 or 1 end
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
COMPAT.corner(shine, 12)
local shineGrad = Instance.new("UIGradient")
shineGrad.Rotation = 90
shineGrad.Transparency = NumberSequence.new(0.86, 1)
shineGrad.Parent = shine
topFix.Visible = false
do
local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, -24, 0, 1)
topLine.Position = UDim2.new(0, 12, 1, -1)
topLine.BackgroundColor3 = ACCENT
topLine.BorderSizePixel = 0
topLine.Parent = top
local topLineGrad = Instance.new("UIGradient")
topLineGrad.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0.1),
NumberSequenceKeypoint.new(1, 1),
})
topLineGrad.Parent = topLine
end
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
o.MouseEnter:Connect(function() COMPAT.tween(o, 0.12, {BackgroundTransparency = base - 0.15}) end)
o.MouseLeave:Connect(function() COMPAT.tween(o, 0.12, {BackgroundTransparency = base}) end)
end
end
for _, d in ipairs(win:GetDescendants()) do glassify(d) end
win.DescendantAdded:Connect(function(d) task.defer(glassify, d) end)
do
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
end
COMPAT.addSlider(PAGE.misc, "Размытие фона (стекло)", 0, 40, cfg.blur, function(v)
cfg.blur = v
if not hidden then blur.Size = v end
end)
COMPAT.addSlider(PAGE.misc, "Размер меню (%)", 50, 130, cfg.uiScale, function(v)
cfg.uiScale = v
applyResponsiveMenu()
if not hidden then menuScale.Scale = baseScale() end
end)
COMPAT.addSlider(PAGE.misc, "Прозрачность меню (%)", 0, 70, cfg.uiAlpha, function(v)
cfg.uiAlpha = v
win.BackgroundTransparency = v / 100
end)
COMPAT.addSlider(PAGE.misc, "Размер кнопок", 40, 90, cfg.dockSize, function(v)
cfg.dockSize = v
if REG.layout then REG.layout() end
end)
COMPAT.addButton(PAGE.misc, "↺  Сбросить положение кнопок", function()
cfg.dockPos = {}
if REG.layout then REG.layout() end
COMPAT.setStatus("✔ Кнопки возвращены на место", Color3.fromRGB(74, 200, 140))
end)
if TOUCH_DEVICE then
PAGE.mobile = createTab("Телефон", "📱")
COMPAT.addSection(PAGE.mobile, "Панель быстрого доступа")
COMPAT.addSlider(PAGE.mobile, "Размер кнопок", 44, 80, cfg.dockSize, function(v)
cfg.dockSize = v
if REG.layout then REG.layout() end
end)
COMPAT.addToggle(PAGE.mobile, "Компактные подписи кнопок", cfg.dockCompact, function(v)
cfg.dockCompact = v
if REG.layout then REG.layout() end
end)
COMPAT.addSlider(PAGE.mobile, "Прозрачность кнопок", 0, 75, cfg.dockAlpha, function(v)
cfg.dockAlpha = v
if REG.layout then REG.layout() end
end)
COMPAT.addSlider(PAGE.mobile, "Расстояние между кнопками", 4, 18, cfg.dockGap, function(v)
cfg.dockGap = v
if REG.layout then REG.layout() end
end)
COMPAT.addButton(PAGE.mobile, "⇄  Перенести панель на другую сторону", function()
cfg.dockSide = string.upper(tostring(cfg.dockSide)) == "LEFT" and "RIGHT" or "LEFT"
cfg.dockPos = {}
if REG.layout then REG.layout() end
COMPAT.setStatus(cfg.dockSide == "LEFT" and "Панель расположена слева" or "Панель расположена справа", ACCENT)
end, ACCENT)
COMPAT.addButton(PAGE.mobile, "↺  Сбросить расположение панели", function()
cfg.dockPos = {}
if REG.layout then REG.layout() end
COMPAT.setStatus("✔ Положение панели сброшено", Color3.fromRGB(74, 200, 140))
end)
COMPAT.addSection(PAGE.mobile, "Удаление экранных кнопок")
local managedDockControls = {}
for _, item in ipairs(REG.dockButtons) do
if item.btn and not item.btn:GetAttribute("always") then
local controlLabel = "Показывать: " .. item.key
local hidden = type(cfg.dockHidden) == "table" and cfg.dockHidden[item.key] == true
managedDockControls[item.key] = COMPAT.addToggle(PAGE.mobile, controlLabel, not hidden, function(visible)
if type(cfg.dockHidden) ~= "table" then cfg.dockHidden = {} end
cfg.dockHidden[item.key] = not visible
applyDock()
if COMPAT.saveActive then pcall(COMPAT.saveActive) end
end)
end
end
COMPAT.addButton(PAGE.mobile, "↺  Вернуть все экранные кнопки", function()
if type(cfg.dockHidden) ~= "table" then cfg.dockHidden = {} end
for _, item in ipairs(REG.dockButtons) do
if item.btn and not item.btn:GetAttribute("always") then
cfg.dockHidden[item.key] = nil
local control = managedDockControls[item.key]
if control then control.set(true) end
end
end
applyDock()
COMPAT.setStatus("✔ Все экранные кнопки восстановлены", Color3.fromRGB(74, 200, 140))
end, ACCENT)
COMPAT.addSection(PAGE.mobile, "Размер и ориентация")
COMPAT.addButton(PAGE.mobile, "⛶  Подогнать меню под экран", function()
applyResponsiveMenu()
if REG.layout then REG.layout() end
COMPAT.setStatus("✔ Размер меню обновлён", Color3.fromRGB(74, 200, 140))
end, ACCENT)
local mobileInfo = Instance.new("TextLabel")
mobileInfo.Size = UDim2.new(1, 0, 0, 0)
mobileInfo.AutomaticSize = Enum.AutomaticSize.Y
mobileInfo.BackgroundColor3 = ITEM
mobileInfo.BackgroundTransparency = 0.15
mobileInfo.Font = Enum.Font.Gotham
mobileInfo.TextSize = 12
mobileInfo.TextColor3 = TEXT
mobileInfo.TextWrapped = true
mobileInfo.TextXAlignment = Enum.TextXAlignment.Left
mobileInfo.TextYAlignment = Enum.TextYAlignment.Top
mobileInfo.Text = tr("Телефон: меню подстраивается под портретную и альбомную ориентацию. Для движения используйте стандартный джойстик Roblox; в режиме полёта кнопки ▲ и ▼ отвечают за высоту. Перетащите экранные кнопки через режим ✥.")
mobileInfo.Parent = PAGE.mobile
local mobileInfoPad = Instance.new("UIPadding")
mobileInfoPad.PaddingTop = UDim.new(0, 10)
mobileInfoPad.PaddingBottom = UDim.new(0, 10)
mobileInfoPad.PaddingLeft = UDim.new(0, 12)
mobileInfoPad.PaddingRight = UDim.new(0, 12)
mobileInfoPad.Parent = mobileInfo
COMPAT.corner(mobileInfo, 8)
end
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
COMPAT.corner(bgImg, 12)
local function setBgImage(asset)
bgImg.Image = asset or ""
bgImg.Visible = asset ~= nil
if not asset then cfg.bgUrl = "" end
end
local bgCounter = 0
local function downloadAsset(url)
if not (COMPAT.writefile and COMPAT.getcustomasset) then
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
local wok = pcall(COMPAT.writefile, name, data)
if not wok then return nil, "не удалось записать файл" end
local aok, asset = pcall(COMPAT.getcustomasset, name)
if not aok or not asset then return nil, "getcustomasset не сработал" end
return asset
end
local function applyUrl(url)
COMPAT.setStatus("Скачиваю фон...", Color3.fromRGB(232, 176, 78))
local asset, err = downloadAsset(url)
if asset then
setBgImage(asset)
cfg.bgUrl = url
COMPAT.setStatus("✔ Фон установлен", Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("✖ Фон: " .. tostring(err), Color3.fromRGB(228, 96, 106))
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
PAGE.bg = createTab("Фоны", "🖼")
local galleryFrame = Instance.new("Frame")
galleryFrame.Size = UDim2.new(1, 0, 0, 0)
galleryFrame.AutomaticSize = Enum.AutomaticSize.Y
galleryFrame.BackgroundTransparency = 1
local gLayout = Instance.new("UIListLayout", galleryFrame)
gLayout.Padding = UDim.new(0, 4)
local function scanGallery()
COMPAT.setStatus("Ищу фоны на сайте...", Color3.fromRGB(232, 176, 78))
local ok, html = fetchWithTimeout(GALLERY_URL, 15)
if not ok then
COMPAT.setStatus("✖ Сайт: " .. tostring(html), Color3.fromRGB(228, 96, 106))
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
COMPAT.setStatus("✖ На сайте нет ссылок на PNG/JPG — вставь ссылку вручную", Color3.fromRGB(232, 176, 78))
return
end
for i, u in ipairs(urls) do
COMPAT.addButton(galleryFrame, tr("🖼  Фон ") .. i, function() task.spawn(applyUrl, u) end)
end
COMPAT.setStatus("✔ Найдено фонов: " .. #urls, Color3.fromRGB(74, 200, 140))
end
COMPAT.addSection(PAGE.bg, "Градиенты")
for i, g in ipairs(GRADIENTS) do
COMPAT.addButton(PAGE.bg, "🎨  " .. tr(g[1]), function() applyGradient(i) end)
end
COMPAT.addSection(PAGE.bg, "Картинка")
COMPAT.addSlider(PAGE.bg, "Прозрачность картинки (%)", 5, 95, cfg.bgAlpha, function(v)
cfg.bgAlpha = v
bgImg.ImageTransparency = v / 100
end)
COMPAT.addButton(PAGE.bg, "✖  Убрать картинку", function() setBgImage(nil) end, Color3.fromRGB(150, 60, 80))
COMPAT.addSection(PAGE.bg, "Галерея с сайта")
COMPAT.addButton(PAGE.bg, "🔄  Найти фоны на сайте", function() task.spawn(scanGallery) end, ACCENT)
galleryFrame.Parent = PAGE.bg
COMPAT.addSection(PAGE.bg, "Своя ссылка")
do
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
bgBox.Parent = PAGE.bg
COMPAT.corner(bgBox, 8)
COMPAT.addButton(PAGE.bg, "▶  Поставить фон", function()
if bgBox.Text:find("^https?://") then
task.spawn(applyUrl, bgBox.Text)
else
COMPAT.setStatus("✖ Вставь ссылку, начинающуюся с http", Color3.fromRGB(232, 176, 78))
end
end, ACCENT)
end
COMPAT.addSection(PAGE.misc, "Настройки")
COMPAT.addButton(PAGE.misc, "💾  Сохранить настройки", function()
if (COMPAT.saveActive and COMPAT.saveActive()) or COMPAT.saveSettings() then
COMPAT.setStatus("✔ Настройки сохранены", Color3.fromRGB(74, 200, 140))
else
COMPAT.setStatus("✖ Executor не поддерживает writefile", Color3.fromRGB(228, 96, 106))
end
end)
local function setupConfigs()
local function L(ru, en) return LANGUAGE == "RU" and ru or en end
local GREEN, RED, AMBER = Color3.fromRGB(74, 200, 140), Color3.fromRGB(228, 96, 106), Color3.fromRGB(232, 176, 78)
local en = {
["Конфиги"] = "Configs", ["Автосохранение (каждые 12 с)"] = "Autosave (every 12 s)",
["Автозагрузка последнего конфига"] = "Auto-load last config",
["Загружать состояние тумблеров"] = "Restore toggle states on load",
["Мои конфиги"] = "My configs", ["Название конфига"] = "Config name",
["💾  Сохранить конфиг"] = "💾  Save config", ["Обмен"] = "Share",
["📋  Скопировать текущий конфиг"] = "📋  Copy current config",
["Вставь JSON конфига"] = "Paste config JSON", ["📥  Импортировать из поля"] = "📥  Import from field",
["Загрузить"] = "Load", ["Сохранение"] = "Saving",
}
local de = {
["Конфиги"] = "Konfigs", ["Автосохранение (каждые 12 с)"] = "Autospeichern (alle 12 s)",
["Автозагрузка последнего конфига"] = "Letzte Konfig automatisch laden",
["Загружать состояние тумблеров"] = "Schalterzustände beim Laden wiederherstellen",
["Мои конфиги"] = "Meine Konfigs", ["Название конфига"] = "Konfig-Name",
["💾  Сохранить конфиг"] = "💾  Konfig speichern", ["Обмен"] = "Teilen",
["📋  Скопировать текущий конфиг"] = "📋  Aktuelle Konfig kopieren",
["Вставь JSON конфига"] = "Konfig-JSON einfügen", ["📥  Импортировать из поля"] = "📥  Aus Feld importieren",
["Загрузить"] = "Laden", ["Сохранение"] = "Speichern",
}
for k, v in pairs(en) do TRANSLATIONS.EN[k] = v end
for k, v in pairs(de) do TRANSLATIONS.DE[k] = v end
local sEN = {
["✔ Конфиг сохранён: "] = "✔ Config saved: ", ["✔ Конфиг загружен: "] = "✔ Config loaded: ",
["✔ Конфиг удалён: "] = "✔ Config deleted: ", ["✖ Конфиг не найден: "] = "✖ Config not found: ",
["✖ Введи название конфига"] = "✖ Enter a config name",
["⚠ Сохранено только в памяти (нет writefile): "] = "⚠ Saved in memory only (no writefile): ",
["✖ В executor нет setclipboard"] = "✖ This executor has no setclipboard",
["✔ Скопировано в буфер обмена"] = "✔ Copied to clipboard",
["✖ Некорректный JSON конфига"] = "✖ Invalid config JSON", ["✔ Импортировано: "] = "✔ Imported: ",
["✖ Авто-голосование: нет firesignal / getconnections в "] = "✖ Auto-vote: no firesignal / getconnections in ",
}
local sDE = {
["✔ Конфиг сохранён: "] = "✔ Konfig gespeichert: ", ["✔ Конфиг загружен: "] = "✔ Konfig geladen: ",
["✔ Конфиг удалён: "] = "✔ Konfig gelöscht: ", ["✖ Конфиг не найден: "] = "✖ Konfig nicht gefunden: ",
["✖ Введи название конфига"] = "✖ Konfig-Namen eingeben",
["⚠ Сохранено только в памяти (нет writefile): "] = "⚠ Nur im Speicher gesichert (kein writefile): ",
["✖ В executor нет setclipboard"] = "✖ Dieser Executor hat kein setclipboard",
["✔ Скопировано в буфер обмена"] = "✔ In die Zwischenablage kopiert",
["✖ Некорректный JSON конфига"] = "✖ Ungültiges Konfig-JSON", ["✔ Импортировано: "] = "✔ Importiert: ",
["✖ Авто-голосование: нет firesignal / getconnections в "] = "✖ Auto-Abstimmen: kein firesignal / getconnections in ",
}
for k, v in pairs(sEN) do STATUS_PREFIXES.EN[k] = v end
for k, v in pairs(sDE) do STATUS_PREFIXES.DE[k] = v end
local INDEX_FILE, META_FILE = "MM2Hub_index.json", "MM2Hub_meta.json"
local function cfgFile(name) return "MM2Hub_cfg_" .. name .. ".json" end
local function jencode(t)
local ok, r = pcall(function() return HttpService:JSONEncode(t) end)
return ok and r or nil
end
local function jdecode(s)
if type(s) ~= "string" or s == "" then return nil end
local ok, r = pcall(function() return HttpService:JSONDecode(s) end)
return (ok and type(r) == "table") and r or nil
end
local function sanitize(s)
s = tostring(s or "")
s = s:gsub("[^%w_%-%s\128-\255]", "_")
s = s:gsub("^%s+", ""):gsub("%s+$", "")
local ok, cut = pcall(utf8.offset, s, 25)
if ok and cut then s = s:sub(1, cut - 1) end
return s
end
local meta = jdecode(COMPAT.fsRead(META_FILE)) or {}
if meta.autosave == nil then meta.autosave = true end
if meta.autoload == nil then meta.autoload = true end
if meta.restoreToggles == nil then meta.restoreToggles = true end
if type(meta.last) ~= "string" or meta.last == "" then meta.last = "default" end
local function saveMeta() COMPAT.fsWrite(META_FILE, jencode(meta) or "{}") end
local function readIndex()
local out, list = {}, jdecode(COMPAT.fsRead(INDEX_FILE) or "[]")
if list then
for _, n in ipairs(list) do
if type(n) == "string" then out[#out + 1] = n end
end
end
return out
end
local function writeIndex(list) COMPAT.fsWrite(INDEX_FILE, jencode(list) or "[]") end
local SKIP = {["Луп-флинг выбранного"] = true}
local function snapshot()
local data = {v = 1, cfg = cfg, toggles = {}, sliders = {}, farmOffset = farmOffsetMode}
for text, r in pairs(REG.toggles) do
if not SKIP[text] then data.toggles[text] = r.get() end
end
for text, r in pairs(REG.sliders) do data.sliders[text] = r.get() end
return data
end
local function applyConfig(data, restoreToggles, skipBg)
if type(data) ~= "table" then return false end
local oldBg = cfg.bgUrl
if type(data.cfg) == "table" then
for k, v in pairs(data.cfg) do
if cfg[k] ~= nil and type(cfg[k]) == type(v) then cfg[k] = v end
end
end
if type(data.sliders) == "table" then
for text, val in pairs(data.sliders) do
local r = REG.sliders[text]
if r and type(val) == "number" then pcall(r.set, val) end
end
end
pcall(applyGradient, cfg.bgGradient)
if applyResponsiveMenu then pcall(applyResponsiveMenu) end
if REG.layout then pcall(REG.layout) end
pcall(function() voteBox.Text = table.concat(cfg.voteWords, ", ") end)
if data.farmOffset == "Z+4" or data.farmOffset == "Y-4" then
pcall(chooseFarmOffset, data.farmOffset)
end
if restoreToggles and type(data.toggles) == "table" then
for text, val in pairs(data.toggles) do
local r = REG.toggles[text]
if r and not SKIP[text] and type(val) == "boolean" and r.get() ~= val then
pcall(r.set, val)
end
end
end
if not skipBg and cfg.bgUrl ~= oldBg then
if cfg.bgUrl ~= "" then task.spawn(applyUrl, cfg.bgUrl) else setBgImage(nil) end
end
return true
end
local function saveConfig(name, quiet)
name = sanitize(name)
if name == "" then return false end
local text = jencode(snapshot())
if not text then return false end
local disk = COMPAT.fsWrite(cfgFile(name), text)
local idx, found = readIndex(), false
for _, n in ipairs(idx) do
if n == name then found = true break end
end
if not found then idx[#idx + 1] = name; writeIndex(idx) end
if not quiet then meta.last = name; saveMeta() end
return true, disk
end
local function loadConfig(name, startup)
local data = jdecode(COMPAT.fsRead(cfgFile(name)))
if not data then return false end
applyConfig(data, meta.restoreToggles ~= false, startup)
meta.last = name
saveMeta()
return true
end
local function deleteConfig(name)
COMPAT.fsDelete(cfgFile(name))
local idx, out = readIndex(), {}
for _, n in ipairs(idx) do
if n ~= name then out[#out + 1] = n end
end
writeIndex(out)
if meta.last == name then meta.last = "default"; saveMeta() end
end
COMPAT.saveActive = function()
local ok = saveConfig(meta.last, true)
return ok
end
PAGE.cfg = createTab("Конфиги", "💾")
COMPAT.addSection(PAGE.cfg, "Совместимость")
local function esc(s) return (tostring(s):gsub("[<>&]", "")) end
local function mark(ok)
return ok and "<font color='#50e696'>✔</font>" or "<font color='#e4606a'>✖</font>"
end
local function feature(ok, ru, enText) return mark(ok) .. "  " .. L(ru, enText) end
local ver = COMPAT.executorVersion ~= "" and (" " .. esc(COMPAT.executorVersion)) or ""
local lines = {
"<b>" .. esc(COMPAT.executorName) .. "</b>" .. ver .. "  ·  " .. (COMPAT.isMobile and "Mobile" or "PC"),
feature(COMPAT.requestAvailable, "HTTP-запросы (request)", "HTTP requests (request)"),
feature(COMPAT.persistent, "Файлы: конфиги и фоны (writefile / readfile)", "Files: configs & backgrounds (writefile / readfile)"),
feature(COMPAT.setclipboard ~= nil, "Буфер обмена (экспорт конфигов)", "Clipboard (config export)"),
feature(COMPAT.firetouchinterest ~= nil, "firetouchinterest (подбор, Kill Aura)", "firetouchinterest (pickups, Kill Aura)"),
feature(COMPAT.hookmetamethod ~= nil and COMPAT.getnamecallmethod ~= nil, "hookmetamethod (анти-кик, шпион)", "hookmetamethod (anti-kick, spy)"),
feature(COMPAT.firesignal ~= nil or COMPAT.getconnections ~= nil, "firesignal / getconnections (авто-голос)", "firesignal / getconnections (auto-vote)"),
feature(COMPAT.getcustomasset ~= nil and COMPAT.writefile ~= nil, "getcustomasset (картинки-фоны)", "getcustomasset (image backgrounds)"),
feature(COMPAT.loadstring ~= nil, "loadstring (внешний лоадер)", "loadstring (external loader)"),
feature(COMPAT.gethui ~= nil, "gethui (скрытый интерфейс)", "gethui (hidden UI)"),
}
if not COMPAT.persistent then
lines[#lines + 1] = "<font color='#e8b04e'>" .. L(
"⚠ Нет writefile — конфиги живут только до закрытия игры.",
"⚠ No writefile — configs last only until the game is closed.") .. "</font>"
end
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 0, 0)
card.AutomaticSize = Enum.AutomaticSize.Y
card.BackgroundColor3 = ITEM
card.Parent = PAGE.cfg
COMPAT.corner(card, 8)
local cpad = Instance.new("UIPadding", card)
cpad.PaddingTop, cpad.PaddingBottom = UDim.new(0, 8), UDim.new(0, 8)
cpad.PaddingLeft, cpad.PaddingRight = UDim.new(0, 12), UDim.new(0, 12)
local clbl = Instance.new("TextLabel")
clbl.Size = UDim2.new(1, 0, 0, 0)
clbl.AutomaticSize = Enum.AutomaticSize.Y
clbl.BackgroundTransparency = 1
clbl.RichText = true
clbl.TextWrapped = true
clbl.Font = Enum.Font.Gotham
clbl.TextSize = 12
clbl.TextColor3 = TEXT
clbl.TextXAlignment = Enum.TextXAlignment.Left
clbl.TextYAlignment = Enum.TextYAlignment.Top
clbl.Text = table.concat(lines, "\n")
clbl.Parent = card
COMPAT.addSection(PAGE.cfg, "Сохранение")
local function metaToggle(text, key)
COMPAT.addToggle(PAGE.cfg, text, meta[key], function(v)
meta[key] = v
saveMeta()
end)
REG.toggles[text] = nil
end
metaToggle("Автосохранение (каждые 12 с)", "autosave")
metaToggle("Автозагрузка последнего конфига", "autoload")
metaToggle("Загружать состояние тумблеров", "restoreToggles")
COMPAT.addSection(PAGE.cfg, "Мои конфиги")
local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(1, 0, 0, 34)
nameBox.BackgroundColor3 = ITEM
nameBox.TextColor3 = TEXT
nameBox.PlaceholderColor3 = DIM
nameBox.PlaceholderText = tr("Название конфига")
nameBox.Text = meta.last
nameBox.ClearTextOnFocus = false
nameBox.Font = Enum.Font.Gotham
nameBox.TextSize = 13
nameBox.Parent = PAGE.cfg
COMPAT.corner(nameBox, 8)
local listFrame = Instance.new("Frame")
local refreshList
local function newBtn(parent, text, pos, size, color)
local b = Instance.new("TextButton")
b.Position, b.Size = pos, size
b.BackgroundColor3 = color
b.Font = Enum.Font.GothamBold
b.TextSize = 12
b.TextColor3 = TEXT
b.Text = text
b.Parent = parent
COMPAT.corner(b, 7)
return b
end
COMPAT.addButton(PAGE.cfg, "💾  Сохранить конфиг", function()
local name = sanitize(nameBox.Text)
if name == "" then
COMPAT.setStatus("✖ Введи название конфига", AMBER)
return
end
local ok, disk = saveConfig(name)
if not ok then
COMPAT.setStatus("✖ Введи название конфига", AMBER)
elseif disk then
COMPAT.setStatus("✔ Конфиг сохранён: " .. name, GREEN)
else
COMPAT.setStatus("⚠ Сохранено только в памяти (нет writefile): " .. name, AMBER)
end
refreshList()
end, ACCENT)
listFrame.Size = UDim2.new(1, 0, 0, 0)
listFrame.AutomaticSize = Enum.AutomaticSize.Y
listFrame.BackgroundTransparency = 1
listFrame.Parent = PAGE.cfg
local lay = Instance.new("UIListLayout", listFrame)
lay.Padding = UDim.new(0, 5)
function refreshList()
for _, c in ipairs(listFrame:GetChildren()) do
if c:IsA("GuiObject") then c:Destroy() end
end
for _, n in ipairs(readIndex()) do
local row = Instance.new("Frame")
row.Size = UDim2.new(1, 0, 0, 36)
row.BackgroundColor3 = ITEM
row.Parent = listFrame
COMPAT.corner(row, 8)
local active = n == meta.last
local nl = Instance.new("TextLabel")
nl.Position = UDim2.new(0, 12, 0, 0)
nl.Size = UDim2.new(1, -130, 1, 0)
nl.BackgroundTransparency = 1
nl.Font = Enum.Font.GothamMedium
nl.TextSize = 13
nl.TextColor3 = active and Color3.fromRGB(196, 184, 255) or TEXT
nl.TextXAlignment = Enum.TextXAlignment.Left
nl.TextTruncate = Enum.TextTruncate.AtEnd
nl.Text = (active and "● " or "") .. n
nl.Parent = row
local lb = newBtn(row, tr("Загрузить"), UDim2.new(1, -112, 0.5, -13), UDim2.new(0, 72, 0, 26), ACCENT)
local db = newBtn(row, "✕", UDim2.new(1, -34, 0.5, -13), UDim2.new(0, 28, 0, 26), Color3.fromRGB(150, 60, 80))
lb.MouseButton1Click:Connect(function()
if loadConfig(n) then
nameBox.Text = n
COMPAT.setStatus("✔ Конфиг загружен: " .. n, GREEN)
else
COMPAT.setStatus("✖ Конфиг не найден: " .. n, AMBER)
end
refreshList()
end)
local armed = false
db.MouseButton1Click:Connect(function()
if not armed then
armed = true
db.Text = "?"
task.delay(2, function()
armed = false
if db.Parent then db.Text = "✕" end
end)
return
end
deleteConfig(n)
COMPAT.setStatus("✔ Конфиг удалён: " .. n, GREEN)
refreshList()
end)
end
end
COMPAT.addSection(PAGE.cfg, "Обмен")
COMPAT.addButton(PAGE.cfg, "📋  Скопировать текущий конфиг", function()
if not COMPAT.setclipboard then
COMPAT.setStatus("✖ В executor нет setclipboard", RED)
return
end
local text = jencode(snapshot())
if text and pcall(COMPAT.setclipboard, text) then
COMPAT.setStatus("✔ Скопировано в буфер обмена", GREEN)
else
COMPAT.setStatus("✖ В executor нет setclipboard", RED)
end
end)
local importBox = Instance.new("TextBox")
importBox.Size = UDim2.new(1, 0, 0, 34)
importBox.BackgroundColor3 = ITEM
importBox.TextColor3 = TEXT
importBox.PlaceholderColor3 = DIM
importBox.PlaceholderText = tr("Вставь JSON конфига")
importBox.Text = ""
importBox.ClearTextOnFocus = false
importBox.TextTruncate = Enum.TextTruncate.AtEnd
importBox.Font = Enum.Font.Gotham
importBox.TextSize = 13
importBox.Parent = PAGE.cfg
COMPAT.corner(importBox, 8)
COMPAT.addButton(PAGE.cfg, "📥  Импортировать из поля", function()
local data = jdecode(importBox.Text)
if not data or type(data.cfg) ~= "table" then
COMPAT.setStatus("✖ Некорректный JSON конфига", RED)
return
end
data.cfg.bgUrl = nil
local name = sanitize(nameBox.Text)
if name == "" then name = "import" end
applyConfig(data, true, true)
saveConfig(name)
importBox.Text = ""
refreshList()
COMPAT.setStatus("✔ Импортировано: " .. name, GREEN)
end, ACCENT)
if meta.autoload and COMPAT.fsRead(cfgFile(meta.last)) then
loadConfig(meta.last, true)
nameBox.Text = meta.last
end
refreshList()
task.spawn(function()
while not hubClosed do
task.wait(12)
if meta.autosave and not hubClosed then pcall(saveConfig, meta.last, true) end
end
end)
local origShutdown = shutdownHub
shutdownHub = function()
if meta.autosave and not hubClosed then pcall(saveConfig, meta.last, true) end
if origShutdown then origShutdown() end
end
end
local setupOk, setupError = pcall(setupConfigs)
if not setupOk then warn("[MM2 Hub] Settings setup error: " .. tostring(setupError)) end
if cfg.bgUrl ~= "" then task.spawn(applyUrl, cfg.bgUrl) end
-- Final UI repair: avoid showing an empty window while the hub is building.
for _, tabInfo in pairs(tabs) do
if tabInfo.btn then tabInfo.btn.Visible = true; tabInfo.btn.ZIndex = 4 end
if tabInfo.page then tabInfo.page.Visible = false; tabInfo.page.ZIndex = 3 end
if tabInfo.bar then tabInfo.bar.ZIndex = 5 end
end
local initialTab = tabs["Combat"] or tabs["Visuals"]
if not initialTab then
local _, fallbackTab = next(tabs)
initialTab = fallbackTab
end
if initialTab then
initialTab.page.Visible = true
initialTab.btn.BackgroundTransparency = 0.3
initialTab.btn.TextColor3 = TEXT
initialTab.bar.BackgroundTransparency = 0
end
top.Visible = true
title.Visible = true
hideBtn.Visible = true
closeBtn.Visible = true
side.Visible = true
content.Visible = true
if REG.statusPill then REG.statusPill.Visible = true end
for _, object in ipairs(win:GetDescendants()) do
if object:IsA("GuiObject") then
if object.Name == "Shine" or object.Name == "Bg" then
object.ZIndex = 0
elseif object:IsDescendantOf(top) then
object.ZIndex = 5
elseif object:IsDescendantOf(side) or object:IsDescendantOf(content) then
object.ZIndex = 4
else
object.ZIndex = 4
end
end
end
gui.Enabled = true
win.Visible = true
if REG.layout then REG.layout() end
applyDock()

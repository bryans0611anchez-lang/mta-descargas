-- =========================================================
-- SERVIDOR - PANEL DE MODS (CARROS, MOTOS Y SKINS)
-- Guarda y restaura las preferencias de cada jugador
-- =========================================================

local DATA_KEY = "pumPam_modsState"

-- Guardar estado de mods de un jugador en su cuenta
addEvent("modsPanel:savePlayerPrefs", true)
addEventHandler("modsPanel:savePlayerPrefs", root, function(prefsTable)
    if type(prefsTable) ~= "table" then return end

    local account = getPlayerAccount(client)
    if account and not isGuestAccount(account) then
        setAccountData(account, DATA_KEY, toJSON(prefsTable))
    end
end)

-- Enviar preferencias guardadas al jugador
local function sendPrefsToPlayer(player)
    if not isElement(player) then return end

    local account = getPlayerAccount(player)
    local prefs = nil

    if account and not isGuestAccount(account) then
        local raw = getAccountData(account, DATA_KEY)
        if raw then
            prefs = fromJSON(raw)
        end
    end

    triggerClientEvent(player, "modsPanel:loadPlayerPrefs", player, prefs)
end

addEventHandler("onPlayerLogin", root, function(_, account)
    sendPrefsToPlayer(source)
end)

addEventHandler("onPlayerJoin", root, function()
    sendPrefsToPlayer(source)
end)

addEventHandler("onResourceStart", resourceRoot, function()
    for _, player in ipairs(getElementsByType("player")) do
        sendPrefsToPlayer(player)
    end
end)
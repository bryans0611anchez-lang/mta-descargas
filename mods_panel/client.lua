local TOGGLE_KEY = "u"
local PANEL_TITLE = "EL PUM PAM ! - MTA:SA MODS"
local SAVE_TO_SERVER = false

local MOD_LIST = {
    -- MOTO / CARROS -> carpeta mods/carros/
    { name = "URUS", category = "Carros", modelID = 400, txd = "mods/carros/urus.txd", dff = "mods/carros/urus.dff", enabled = false },
    { name = "NISSAN", category = "Carros", modelID = 533, txd = "mods/carros/Nissan.txd", dff = "mods/carros/Nissan.dff", enabled = false },
    { name = "KLR", category = "Carros", modelID = 586, txd = "mods/carros/wayfarer.txd", dff = "mods/carros/wayfarer.dff", enabled = false },
    { name = "rks", category = "Carros", modelID = 461, txd = "mods/carros/rks.txd", dff = "mods/carros/rks.dff", enabled = false },
    { name = "DODGE CHALLENGER SRT", category = "Carros", modelID = 499, txd = "mods/carros/buffalo.txd", dff = "mods/carros/buffalo.dff", enabled = false },
    { name = "Koenigsegg Agera", category = "Carros", modelID = 500, txd = "mods/carros/manana.txd", dff = "mods/carros/manana.dff", enabled = false },
    { name = "SUPRA", category = "Carros", modelID = 559, txd = "mods/carros/jester.txd", dff = "mods/carros/jester.dff", enabled = false },
    { name = "4", category = "Carros", modelID = 562, txd = "mods/carros/elegy.txd", dff = "mods/carros/elegy.dff", enabled = false },
    { name = "lambo", category = "Carros", modelID = 429, txd = "mods/carros/bansheee.txd", dff = "mods/carros/bansheee.dff", enabled = false },
    { name = "crv2018", category = "Carros", modelID = 466, txd = "mods/carros/admiral.txd", dff = "mods/carros/admiral.dff", enabled = false },
    { name = "BugattiVEYRON", category = "Carros", modelID = 527, txd = "mods/carros/GTP.txd", dff = "mods/carros/GTP.dff", enabled = false },
    { name = "Honda Accord2020", category = "Carros", modelID = 507, txd = "mods/carros/elegant.txd", dff = "mods/carros/elegant.dff", enabled = false },
    { name = "Honda Accord", category = "Carros", modelID = 551, txd = "mods/carros/car.txd", dff = "mods/carros/car.dff", enabled = false },
    { name = "Horse Rayas LOKAS", category = "Carros", modelID = 521, txd = "mods/carros/sanchez.txd", dff = "mods/carros/sanchez.dff", enabled = false },
    { name = "Horse Rayas LOKAS Paleta", category = "Carros", modelID = 522, txd = "mods/carros/EMPIREHORSE.txd", dff = "mods/carros/EMPIREHORSE.dff", enabled = false },
    { name = "Sanchez SOCIAL", category = "Carros", modelID = 468, txd = "mods/carros/Social2.txd", dff = "mods/carros/Social2.dff", enabled = false },
    { name = "BF-400", category = "Carros", modelID = 581, txd = "mods/carros/bf400.txd", dff = "mods/carros/bf400.dff", enabled = false },

    -- SKINS -> carpeta mods/skins/
    { name = "Skin [2]", category = "Skins", modelID = 2, txd = "mods/skins/[2]Skin.txd", dff = "mods/skins/[2]Skin.dff", enabled = false },
    { name = "Skin [7]", category = "Skins", modelID = 7, txd = "mods/skins/[7]Skin.txd", dff = "mods/skins/[7]Skin.dff", enabled = false },
    { name = "Skin [9]", category = "Skins", modelID = 9, txd = "mods/skins/[9]Skin.txd", dff = "mods/skins/[9]Skin.dff", enabled = false },
    { name = "Skin [10]", category = "Skins", modelID = 10, txd = "mods/skins/[10]Skin.txd", dff = "mods/skins/[10]Skin.dff", enabled = false },
    { name = "Skin [11]", category = "Skins", modelID = 11, txd = "mods/skins/[11]Skin.txd", dff = "mods/skins/[11]Skin.dff", enabled = false },
    { name = "Skin [12]", category = "Skins", modelID = 12, txd = "mods/skins/[12]Skin.txd", dff = "mods/skins/[12]Skin.dff", enabled = false },
    { name = "Skin [13]", category = "Skins", modelID = 13, txd = "mods/skins/[13]Skin.txd", dff = "mods/skins/[13]Skin.dff", enabled = false },
    { name = "Skin [14]", category = "Skins", modelID = 14, txd = "mods/skins/[14]Skin.txd", dff = "mods/skins/[14]Skin.dff", enabled = false },
    { name = "Skin [15]", category = "Skins", modelID = 15, txd = "mods/skins/[15]Skin.txd", dff = "mods/skins/[15]Skin.dff", enabled = false },
    { name = "Skin [16]", category = "Skins", modelID = 16, txd = "mods/skins/[16]Skin.txd", dff = "mods/skins/[16]Skin.dff", enabled = false },
    { name = "Skin [17]", category = "Skins", modelID = 17, txd = "mods/skins/[17]Skin.txd", dff = "mods/skins/[17]Skin.dff", enabled = false },
    { name = "Skin [18]", category = "Skins", modelID = 18, txd = "mods/skins/[18]Skin.txd", dff = "mods/skins/[18]Skin.dff", enabled = false },
    { name = "Skin [19]", category = "Skins", modelID = 19, txd = "mods/skins/[19]Skin.txd", dff = "mods/skins/[19]Skin.dff", enabled = false },
    { name = "Skin [20]", category = "Skins", modelID = 20, txd = "mods/skins/[20]Skin.txd", dff = "mods/skins/[20]Skin.dff", enabled = false },
    { name = "Skin [21]", category = "Skins", modelID = 21, txd = "mods/skins/[21]Skin.txd", dff = "mods/skins/[21]Skin.dff", enabled = false },
    { name = "Skin [22]", category = "Skins", modelID = 22, txd = "mods/skins/[22]Skin.txd", dff = "mods/skins/[22]Skin.dff", enabled = false },
    { name = "Skin [23]", category = "Skins", modelID = 23, txd = "mods/skins/[23]Skin.txd", dff = "mods/skins/[23]Skin.dff", enabled = false },
    { name = "Skin [24]", category = "Skins", modelID = 24, txd = "mods/skins/[24]Skin.txd", dff = "mods/skins/[24]Skin.dff", enabled = false },
    { name = "Skin [25]", category = "Skins", modelID = 25, txd = "mods/skins/[25]Skin.txd", dff = "mods/skins/[25]Skin.dff", enabled = false },
    { name = "Skin [26]", category = "Skins", modelID = 26, txd = "mods/skins/[26]Skin.txd", dff = "mods/skins/[26]Skin.dff", enabled = false },
    { name = "Skin [27]", category = "Skins", modelID = 27, txd = "mods/skins/[27]Skin.txd", dff = "mods/skins/[27]Skin.dff", enabled = false },
    { name = "Skin [28]", category = "Skins", modelID = 28, txd = "mods/skins/[28]Skin.txd", dff = "mods/skins/[28]Skin.dff", enabled = false },
    { name = "Skin [29]", category = "Skins", modelID = 29, txd = "mods/skins/[29]Skin.txd", dff = "mods/skins/[29]Skin.dff", enabled = false },
    { name = "Skin [30]", category = "Skins", modelID = 30, txd = "mods/skins/[30]Skin.txd", dff = "mods/skins/[30]Skin.dff", enabled = false },
    { name = "Skin [31]", category = "Skins", modelID = 31, txd = "mods/skins/[31]Skin.txd", dff = "mods/skins/[31]Skin.dff", enabled = false },
    { name = "Skin [32]", category = "Skins", modelID = 32, txd = "mods/skins/[32]Skin.txd", dff = "mods/skins/[32]Skin.dff", enabled = false },
    { name = "Skin [34]", category = "Skins", modelID = 34, txd = "mods/skins/[34]Skin.txd", dff = "mods/skins/[34]Skin.dff", enabled = false },
    { name = "Skin [35]", category = "Skins", modelID = 35, txd = "mods/skins/[35]Skin.txd", dff = "mods/skins/[35]Skin.dff", enabled = false },
    { name = "Skin [36]", category = "Skins", modelID = 36, txd = "mods/skins/[36]Skin.txd", dff = "mods/skins/[36]Skin.dff", enabled = false },
    { name = "Skin [37]", category = "Skins", modelID = 37, txd = "mods/skins/[37]Skin.txd", dff = "mods/skins/[37]Skin.dff", enabled = false },
    { name = "Skin [38]", category = "Skins", modelID = 38, txd = "mods/skins/[38]Skin.txd", dff = "mods/skins/[38]Skin.dff", enabled = false },
    { name = "Skin [39]", category = "Skins", modelID = 39, txd = "mods/skins/[39]Skin.txd", dff = "mods/skins/[39]Skin.dff", enabled = false },
}

local loadedAssets = {}
local pendingRetries = {}
local retryTimer = nil
local isPanelOpen = false
local selectedIndex = 1
local scrollOffset = 0
local visibleRows = 10

local function saveCurrentPrefs()
    if not SAVE_TO_SERVER then return end
    local prefs = {}
    for _, mod in ipairs(MOD_LIST) do
        prefs[mod.name] = mod.enabled and true or false
    end
    triggerServerEvent("modsPanel:savePlayerPrefs", localPlayer, prefs)
end

local function applyModNow(idx, skipSave, silentRetry)
    local mod = MOD_LIST[idx]
    if not mod then return false end

    local txd = nil
    if mod.txd and mod.txd ~= "" then
        txd = engineLoadTXD(mod.txd)
        if not txd then
            if not silentRetry then
                outputChatBox("#FFAA33[MODS] #FFFFFFAún no está listo el TXD de '" .. mod.name .. "', reintentando...", 255, 255, 255, true)
            end
            return false
        end
        engineImportTXD(txd, mod.modelID)
    end

    local dff = engineLoadDFF(mod.dff, mod.modelID)
    if not dff then
        if txd and isElement(txd) then destroyElement(txd) end
        if not silentRetry then
            outputChatBox("#FFAA33[MODS] #FFFFFFAún no está listo el DFF de '" .. mod.name .. "', reintentando...", 255, 255, 255, true)
        end
        return false
    end

    engineReplaceModel(dff, mod.modelID)

    loadedAssets[idx] = { txd = txd, dff = dff }
    pendingRetries[idx] = nil
    mod.enabled = true
    if not skipSave then saveCurrentPrefs() end
    outputChatBox("#33DD66[MODS] #FFFFFFActivado: " .. mod.name, 255, 255, 255, true)
    return true
end

local function processPendingRetries()
    local stillPending = false
    for idx, _ in pairs(pendingRetries) do
        if not MOD_LIST[idx] then
            pendingRetries[idx] = nil
        elseif not MOD_LIST[idx].enabled then
            if not applyModNow(idx, false, true) then
                stillPending = true
            end
        else
            pendingRetries[idx] = nil
        end
    end

    if not stillPending and isTimer(retryTimer) then
        killTimer(retryTimer)
        retryTimer = nil
    end
end

local function scheduleRetry(idx)
    pendingRetries[idx] = true
    if not isTimer(retryTimer) then
        retryTimer = setTimer(processPendingRetries, 2000, 0)
    end
end

local function enableMod(idx, skipSave)
    local mod = MOD_LIST[idx]
    if not mod then
        outputChatBox("#FF4444[MODS] #FFFFFFSelecciona un mod de la lista primero.", 255, 255, 255, true)
        return false
    end
    if mod.enabled then
        outputChatBox("#FFAA33[MODS] #FFFFFF'" .. mod.name .. "' ya está activado.", 255, 255, 255, true)
        return true
    end

    if applyModNow(idx, skipSave, false) then
        return true
    end

    scheduleRetry(idx)
    return false
end

local function disableMod(idx, skipSave)
    local mod = MOD_LIST[idx]
    if not mod then
        outputChatBox("#FF4444[MODS] #FFFFFFSelecciona un mod de la lista primero.", 255, 255, 255, true)
        return false
    end

    pendingRetries[idx] = nil

    if not mod.enabled then
        outputChatBox("#FFAA33[MODS] #FFFFFF'" .. mod.name .. "' ya está desactivado.", 255, 255, 255, true)
        return true
    end

    engineRestoreModel(mod.modelID)

    local assets = loadedAssets[idx]
    if assets then
        if assets.dff and isElement(assets.dff) then destroyElement(assets.dff) end
        if assets.txd and isElement(assets.txd) then destroyElement(assets.txd) end
        loadedAssets[idx] = nil
    end

    mod.enabled = false
    if not skipSave then saveCurrentPrefs() end
    outputChatBox("#FFAA33[MODS] #FFFFFFDesactivado: " .. mod.name, 255, 255, 255, true)
    return true
end

local function enableAllMods()
    local count = 0
    for i = 1, #MOD_LIST do
        if enableMod(i, true) then
            count = count + 1
        end
    end
    saveCurrentPrefs()
    outputChatBox("#33DD66[MODS] #FFFFFFListos al instante: " .. count .. " (los que aún no descargan quedan en espera).", 255, 255, 255, true)
end

local function disableAllMods()
    local count = 0
    for i = 1, #MOD_LIST do
        if MOD_LIST[i].enabled and disableMod(i, true) then
            count = count + 1
        end
    end
    pendingRetries = {}
    if isTimer(retryTimer) then
        killTimer(retryTimer)
        retryTimer = nil
    end
    saveCurrentPrefs()
    outputChatBox("#FFAA33[MODS] #FFFFFFSe desactivaron " .. count .. " mods.", 255, 255, 255, true)
end

local function refreshMods()
    for i = 1, #MOD_LIST do
        if MOD_LIST[i].enabled then
            disableMod(i, true)
            enableMod(i, true)
        end
    end
    outputChatBox("#66CCFF[MODS] #FFFFFFLista y mods activos actualizados.", 255, 255, 255, true)
end

addEvent("modsPanel:loadPlayerPrefs", true)
addEventHandler("modsPanel:loadPlayerPrefs", localPlayer, function(prefs)
    if type(prefs) ~= "table" then return end

    for i, mod in ipairs(MOD_LIST) do
        if prefs[mod.name] == true then
            enableMod(i, true)
        elseif prefs[mod.name] == false and mod.enabled then
            disableMod(i, true)
        end
    end
end)

local function getPanelLayout()
    local sx, sy = guiGetScreenSize()
    local pw, ph = math.min(760, sx * 0.72), math.min(500, sy * 0.76)
    local px, py = (sx - pw) / 2, (sy - ph) / 2

    local headerBarH = 36
    local closeBtnW = 40
    local closeBtnH = 30
    local closeBtnX = px + pw - closeBtnW - 4
    local closeBtnY = py + 3

    local listX, listY = px + 16, py + 48
    local listW, listH = pw - 32, ph - 150
    local headerH = 26
    local rowH = math.floor((listH - headerH) / visibleRows)

    local btnAreaY = py + ph - 92
    local col1X = px + 16
    local col2X = px + 16 + (pw * 0.25)
    local col3X = px + pw - 16 - (pw * 0.27)
    local btnW1 = pw * 0.23
    local btnW2 = pw * 0.27
    local btnH = 34
    local gapY = 8
    local row2Y = btnAreaY + btnH + gapY

    local buttons = {
        closeX = { x = closeBtnX, y = closeBtnY, w = closeBtnW, h = closeBtnH, text = "X", accent = tocolor(240, 80, 80, 255) },
        enable = { x = col1X, y = btnAreaY, w = btnW1, h = btnH, text = "Activar", accent = tocolor(70, 210, 120, 255) },
        disable = { x = col2X, y = btnAreaY, w = btnW1, h = btnH, text = "Desactivar", accent = tocolor(225, 95, 95, 255) },
        refresh = { x = col3X, y = btnAreaY, w = btnW2, h = btnH, text = "Actualizar", accent = tocolor(90, 165, 245, 255) },
        enableAll = { x = col1X, y = row2Y, w = btnW1, h = btnH, text = "Activar Todo", accent = tocolor(70, 210, 120, 255) },
        disableAll = { x = col2X, y = row2Y, w = btnW1, h = btnH, text = "Desactivar Todo", accent = tocolor(225, 95, 95, 255) },
        close = { x = col3X, y = row2Y, w = btnW2, h = btnH, text = "Cerrar/Salir", accent = tocolor(140, 110, 235, 255) },
    }

    return {
        sx = sx, sy = sy,
        px = px, py = py, pw = pw, ph = ph,
        headerBarH = headerBarH,
        listX = listX, listY = listY, listW = listW, listH = listH,
        headerH = headerH, rowH = rowH,
        buttons = buttons
    }
end

local function isPointInBox(cx, cy, x, y, w, h)
    return cx >= x and cx <= x + w and cy >= y and cy <= y + h
end

local function isCursorInBox(x, y, w, h)
    if not isCursorShowing() then return false end
    local layout = getPanelLayout()
    local cx, cy = getCursorPosition()
    if not cx or not cy then return false end
    return isPointInBox(cx * layout.sx, cy * layout.sy, x, y, w, h)
end

local function drawButton(btn, isDangerClose)
    local hovered = isCursorInBox(btn.x, btn.y, btn.w, btn.h)
    local baseBg = isDangerClose and tocolor(120, 24, 32, 245) or tocolor(22, 24, 36, 235)
    local hoverBg = isDangerClose and tocolor(185, 36, 48, 255) or tocolor(45, 48, 72, 245)
    local bg = hovered and hoverBg or baseBg
    local border = hovered and btn.accent or (isDangerClose and tocolor(210, 70, 70, 230) or tocolor(55, 60, 88, 200))

    dxDrawRectangle(btn.x, btn.y, btn.w, btn.h, bg)
    dxDrawRectangle(btn.x, btn.y, btn.w, 1, border)
    dxDrawRectangle(btn.x, btn.y + btn.h - 1, btn.w, 1, border)
    dxDrawRectangle(btn.x, btn.y, 1, btn.h, border)
    dxDrawRectangle(btn.x + btn.w - 1, btn.y, 1, btn.h, border)

    dxDrawText(btn.text, btn.x, btn.y, btn.x + btn.w, btn.y + btn.h, tocolor(245, 246, 255, 255), 1.1, "default-bold", "center", "center")
end

local function renderModsPanel()
    if not isPanelOpen then return end
    local l = getPanelLayout()

    dxDrawRectangle(l.px, l.py, l.pw, l.ph, tocolor(14, 15, 22, 242))
    dxDrawRectangle(l.px, l.py, l.pw, l.headerBarH, tocolor(24, 26, 40, 255))
    dxDrawText(PANEL_TITLE, l.px + 14, l.py, l.buttons.closeX.x - 8, l.py + l.headerBarH, tocolor(240, 242, 255, 255), 1.08, "default-bold", "center", "center")

    drawButton(l.buttons.closeX, true)

    dxDrawRectangle(l.listX, l.listY, l.listW, l.listH, tocolor(8, 9, 14, 235))

    dxDrawRectangle(l.listX, l.listY, l.listW, l.headerH, tocolor(28, 30, 46, 255))
    dxDrawText("Mod / Nombre", l.listX + 12, l.listY, l.listX + l.listW * 0.42, l.listY + l.headerH, tocolor(190, 198, 225, 255), 1.0, "default-bold", "left", "center")
    dxDrawText("Categoría", l.listX + l.listW * 0.42, l.listY, l.listX + l.listW * 0.64, l.listY + l.headerH, tocolor(190, 198, 225, 255), 1.0, "default-bold", "center", "center")
    dxDrawText("ID", l.listX + l.listW * 0.64, l.listY, l.listX + l.listW * 0.78, l.listY + l.headerH, tocolor(190, 198, 225, 255), 1.0, "default-bold", "center", "center")
    dxDrawText("Estado", l.listX + l.listW * 0.78, l.listY, l.listX + l.listW - 10, l.listY + l.headerH, tocolor(190, 198, 225, 255), 1.0, "default-bold", "center", "center")

    local startIdx = scrollOffset + 1
    local endIdx = math.min(#MOD_LIST, scrollOffset + visibleRows)

    for i = startIdx, endIdx do
        local rowPos = i - startIdx
        local ry = l.listY + l.headerH + (rowPos * l.rowH)
        local mod = MOD_LIST[i]
        local isSelected = (i == selectedIndex)
        local isHovered = isCursorInBox(l.listX, ry, l.listW, l.rowH)

        if isSelected then
            dxDrawRectangle(l.listX + 2, ry, l.listW - 4, l.rowH, tocolor(78, 86, 175, 210))
        elseif isHovered then
            dxDrawRectangle(l.listX + 2, ry, l.listW - 4, l.rowH, tocolor(34, 38, 62, 180))
        end

        local statusText = mod.enabled and "Activado" or (pendingRetries[i] and "Cargando..." or "Desactivado")
        local statusColor = mod.enabled and tocolor(80, 235, 130, 255) or (pendingRetries[i] and tocolor(255, 200, 70, 255) or tocolor(235, 95, 95, 255))

        dxDrawText(mod.name, l.listX + 12, ry, l.listX + l.listW * 0.42, ry + l.rowH, tocolor(240, 240, 245, 255), 1.0, "default", "left", "center")
        dxDrawText(mod.category, l.listX + l.listW * 0.42, ry, l.listX + l.listW * 0.64, ry + l.rowH, tocolor(170, 205, 255, 255), 1.0, "default", "center", "center")
        dxDrawText(tostring(mod.modelID), l.listX + l.listW * 0.64, ry, l.listX + l.listW * 0.78, ry + l.rowH, tocolor(210, 210, 220, 255), 1.0, "default", "center", "center")
        dxDrawText(statusText, l.listX + l.listW * 0.78, ry, l.listX + l.listW - 10, ry + l.rowH, statusColor, 1.0, "default-bold", "center", "center")
    end

    drawButton(l.buttons.enable, false)
    drawButton(l.buttons.disable, false)
    drawButton(l.buttons.refresh, false)
    drawButton(l.buttons.enableAll, false)
    drawButton(l.buttons.disableAll, false)
    drawButton(l.buttons.close, false)
end

local function togglePanel()
    if isChatBoxInputActive() or isConsoleActive() then return end

    isPanelOpen = not isPanelOpen
    showCursor(isPanelOpen)
    if isPanelOpen then
        addEventHandler("onClientRender", root, renderModsPanel)
        outputChatBox("#7C8CFF[MODS] #FFFFFFPanel abierto. Toca la #FF5555X #FFFFFFo usa #7C8CFF/mods #FFFFFFpara cerrar.", 255, 255, 255, true)
    else
        removeEventHandler("onClientRender", root, renderModsPanel)
    end
end

addEventHandler("onClientClick", root, function(button, state, absX, absY)
    if not isPanelOpen or button ~= "left" or state ~= "down" then return end
    local l = getPanelLayout()
    local b = l.buttons

    if isPointInBox(absX, absY, b.closeX.x, b.closeX.y, b.closeX.w, b.closeX.h) then
        togglePanel()
        return
    end

    if isPointInBox(absX, absY, l.listX, l.listY + l.headerH, l.listW, l.listH - l.headerH) then
        local clickedRow = math.floor((absY - (l.listY + l.headerH)) / l.rowH)
        local targetIdx = scrollOffset + clickedRow + 1
        if MOD_LIST[targetIdx] then
            selectedIndex = targetIdx
        end
        return
    end

    if isPointInBox(absX, absY, b.enable.x, b.enable.y, b.enable.w, b.enable.h) then
        enableMod(selectedIndex)
    elseif isPointInBox(absX, absY, b.disable.x, b.disable.y, b.disable.w, b.disable.h) then
        disableMod(selectedIndex)
    elseif isPointInBox(absX, absY, b.refresh.x, b.refresh.y, b.refresh.w, b.refresh.h) then
        refreshMods()
    elseif isPointInBox(absX, absY, b.enableAll.x, b.enableAll.y, b.enableAll.w, b.enableAll.h) then
        enableAllMods()
    elseif isPointInBox(absX, absY, b.disableAll.x, b.disableAll.y, b.disableAll.w, b.disableAll.h) then
        disableAllMods()
    elseif isPointInBox(absX, absY, b.close.x, b.close.y, b.close.w, b.close.h) then
        togglePanel()
    end
end)

addEventHandler("onClientKey", root, function(button, press)
    if not isPanelOpen or not press then return end

    if button == "escape" then
        cancelEvent()
        togglePanel()
    elseif button == "mouse_wheel_up" then
        scrollOffset = math.max(0, scrollOffset - 1)
    elseif button == "mouse_wheel_down" then
        local maxScroll = math.max(0, #MOD_LIST - visibleRows)
        scrollOffset = math.min(maxScroll, scrollOffset + 1)
    end
end)

local function registerPanelKey()
    unbindKey(TOGGLE_KEY, "down", togglePanel)
    bindKey(TOGGLE_KEY, "down", togglePanel)
end

addEventHandler("onClientResourceStart", resourceRoot, registerPanelKey)
addEventHandler("onClientPlayerSpawn", localPlayer, registerPanelKey)
addCommandHandler("mods", togglePanel)
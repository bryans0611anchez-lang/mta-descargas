-- ============================================================================
-- SISTEMA DE COMUNITARIAS - CLIENT SIDE
-- ============================================================================

local screenW, screenH = guiGetScreenSize()

-- Variables de Interfaz (CEF)
local browser = nil
local browserGUI = nil
local isUIOpen = false

-- Variables de la barra de progreso
local progressActive = false
local progressStart = 0
local progressDuration = 3000
local progressText = "Recogiendo caja..."

-- ----------------------------------------------------------------------------
-- MANEJO DEL PANEL HTML
-- ----------------------------------------------------------------------------
local function closeUI()
    if isElement(browserGUI) then
        destroyElement(browserGUI)
    end
    browser = nil
    browserGUI = nil
    isUIOpen = false
    showCursor(false)
    guiSetInputEnabled(false)
end

local function openUI()
    if isUIOpen then
        closeUI()
        return
    end

    local w, h = 520, 560
    local x = (screenW - w) / 2
    local y = (screenH - h) / 2

    browserGUI = guiCreateBrowser(x, y, w, h, true, true, false)
    if not browserGUI then
        outputChatBox("#FF0000[Comunitarias] #FFFFFFError al crear la interfaz (CEF). Asegúrate de tener habilitado el navegador.", 255, 255, 255, true)
        return
    end

    browser = guiGetBrowser(browserGUI)

    addEventHandler("onClientBrowserCreated", browser, function()
        local resName = getResourceName(getThisResource())
        loadBrowserURL(source, "http://mta/" .. resName .. "/html/index.html")
        focusBrowser(source)
    end, false)

    isUIOpen = true
    showCursor(true)
    guiSetInputEnabled(true)
end

-- Eventos desde el HTML (JavaScript → Lua)
addEvent("comunitarias:submit", true)
addEventHandler("comunitarias:submit", root, function(playerId, amount, reason)
    triggerServerEvent("comunitarias:assign", localPlayer, tostring(playerId), tonumber(amount) or amount, tostring(reason))
    closeUI()
end)

addEvent("comunitarias:close", true)
addEventHandler("comunitarias:close", root, function()
    closeUI()
end)

addEvent("comunitarias:notify", true)
addEventHandler("comunitarias:notify", root, function(msg)
    outputChatBox("#FF9F0A[Comunitarias] #FFFFFF" .. tostring(msg), 255, 255, 255, true)
end)

-- Abrir interfaz desde el servidor (/sancion)
addEvent("comunitarias:openGUI", true)
addEventHandler("comunitarias:openGUI", root, openUI)

-- Cerrar con tecla Escape
addEventHandler("onClientKey", root, function(button, press)
    if press and button == "escape" and isUIOpen then
        closeUI()
        cancelEvent()
    end
end)

-- ----------------------------------------------------------------------------
-- BARRA DE PROGRESO DE RECOGIDA (3 SEGUNDOS)
-- ----------------------------------------------------------------------------
addEvent("comunitarias:startProgress", true)
addEventHandler("comunitarias:startProgress", root, function(duration)
    progressActive = true
    progressStart = getTickCount()
    progressDuration = duration or 3000
    progressText = "Recogiendo caja de comunitarias..."
end)

addEvent("comunitarias:finishProgress", true)
addEventHandler("comunitarias:finishProgress", root, function()
    progressActive = false
end)

addEvent("comunitarias:cancelProgress", true)
addEventHandler("comunitarias:cancelProgress", root, function()
    progressActive = false
end)

local function drawProgressBar()
    if not progressActive then return end
    
    local now = getTickCount()
    local elapsed = now - progressStart
    local progress = math.min(elapsed / progressDuration, 1)
    
    if progress >= 1 then
        progressActive = false
        return
    end
    
    local barW, barH = 360, 36
    local x = (screenW - barW) / 2
    local y = screenH - 180
    
    -- Fondo y bordes
    dxDrawRectangle(x - 4, y - 4, barW + 8, barH + 8, tocolor(0, 0, 0, 220))
    dxDrawRectangle(x, y, barW, barH, tocolor(25, 25, 25, 240))
    
    -- Barra de relleno animada
    local fillW = barW * progress
    dxDrawRectangle(x, y, fillW, barH, tocolor(255, 160, 0, 245))
    dxDrawRectangle(x, y, fillW, 4, tocolor(255, 220, 100, 150))
    
    -- Texto de porcentaje
    local percent = math.floor(progress * 100)
    local text = progressText .. "   (" .. percent .. "%)"
    dxDrawText(text, x, y, x + barW, y + barH, tocolor(255, 255, 255, 255), 1.1, "default-bold", "center", "center")
end

-- ----------------------------------------------------------------------------
-- HUD SUPERIOR DE COMUNITARIAS
-- ----------------------------------------------------------------------------
local function drawHUD()
    if not getElementData(localPlayer, "enComunitarias") then return end
    
    local remaining = getElementData(localPlayer, "comunitariasRestantes") or 0
    local reason = getElementData(localPlayer, "comunitariasMotivo") or "Incumplimiento de normas"
    
    local titleText = "📦 SERVICIO COMUNITARIO: " .. remaining .. " CAJAS RESTANTES"
    local reasonText = "Motivo: " .. tostring(reason)
    
    local tw1 = dxGetTextWidth(titleText, 1.2, "default-bold")
    local tw2 = dxGetTextWidth(reasonText, 1.0, "default")
    local boxW = math.max(tw1, tw2) + 50
    local boxH = 65
    local x = (screenW - boxW) / 2
    local y = 35
    
    -- Fondo semi-transparente oscuro con borde naranja
    dxDrawRectangle(x, y, boxW, boxH, tocolor(15, 15, 18, 220))
    dxDrawRectangle(x, y + boxH - 3, boxW, 3, tocolor(255, 160, 0, 255))
    
    -- Texto
    dxDrawText(titleText, x, y + 8, x + boxW, y + 30, tocolor(255, 175, 0, 255), 1.2, "default-bold", "center", "top")
    dxDrawText(reasonText, x, y + 35, x + boxW, y + 55, tocolor(220, 220, 220, 255), 1.0, "default", "center", "top", true, false, false, false, false)
end

addEventHandler("onClientRender", root, function()
    drawHUD()
    drawProgressBar()
end)

addEventHandler("onClientElementDimensionChange", localPlayer, function(oldDim, newDim)
    if getElementData(localPlayer, "enComunitarias") then
        outputChatBox("#FFD700[Comunitarias] #FFFFFFEstás en la zona de servicio comunitario. Acércate a las cajas amarillas y espera 3 segundos.", 255, 255, 255, true)
    end
end)

addEventHandler("onClientResourceStop", resourceRoot, function()
    closeUI()
end)

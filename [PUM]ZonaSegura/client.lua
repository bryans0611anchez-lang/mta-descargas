--------------------------------------------------
-- SAFE ZONE PREMIUM SYSTEM
-- AUTHOR: Nano
--------------------------------------------------

local screenW, screenH = guiGetScreenSize()

local function sx(v) return (v / 1920) * screenW end
local function sy(v) return (v / 1080) * screenH end

local zonas = {
    {1209.895, -1388.769, 12.483,120, 120,300}, -- Parqueo de garage A
    {1211.18, -1569.877, 20.588 -80,80,50,300}, -- AGENCIA DE EMPLEO
    {1434.22, -1724.802, 12.672 -110,150,140,600}, -- Comisaria
    {2410.036, 1976.303, 15.088 -100,100,75,600}, -- Diler
    {1293.205, 1945.092, 10.82 -100,90,120,600}, -- Hospital
    {2421.251, -1982.892, 12.747 -110,120,120,600}, -- Taller
    {-444.646, 1393.523, 26.727 -150,190,190,600}, -- sancion
    {-71.269, 2281.893, 24.291 -150,90,90,600}, -- pricion
    {779.033, -1645.271, 12.747 -110,60,60,600}, -- Skin
    {2152.176, -2008.519, 12.447 -110,60,70,600}, -- basura
    {-1176.652, -1272.659, 151.826 -150,270,350,800}, -- finca
}


local Fonts = {}
local icon = nil
local iconShield = nil
local iconStartTick = 0
local particles = {}
local armasGuardadas = {}

local enZona = false
local state = "hidden"
local animTick = 0
local animTime = 1200

local colshapes = {}


local function dxDrawRoundedRectangle(x, y, w, h, radius, color)
    dxDrawRectangle(x + radius, y, w - radius * 2, h, color)
    dxDrawRectangle(x, y + radius, radius, h - radius * 2, color)
    dxDrawRectangle(x + w - radius, y + radius, radius, h - radius * 2, color)

    dxDrawCircle(x + radius, y + radius, radius, 180, 270, color, color, 16)
    dxDrawCircle(x + w - radius, y + radius, radius, 270, 360, color, color, 16)
    dxDrawCircle(x + radius, y + h - radius, radius, 90, 180, color, color, 16)
    dxDrawCircle(x + w - radius, y + h - radius, radius, 0, 90, color, color, 16)
end


local function dxDrawThinBorder(x, y, w, h, color)
    dxDrawLine(x + sx(18), y, x + w - sx(18), y, color, 2.5)
    dxDrawLine(x + sx(18), y + h, x + w - sx(18), y + h, color, 2.5)
    dxDrawLine(x, y + sy(18), x, y + h - sy(18), color, 2.5)
    dxDrawLine(x + w, y + sy(18), x + w, y + h - sy(18), color, 2.5)
end


local function setSafeControls(state)
    toggleControl("fire", state)
    toggleControl("action", state)
    toggleControl("aim_weapon", state)
    toggleControl("next_weapon", state)
    toggleControl("previous_weapon", state)
    toggleControl("vehicle_fire", state)
    toggleControl("vehicle_secondary_fire", state)
end


local function cancelDamage()
    cancelEvent()
end


local function enterSafeZone()
    if enZona then return end

    enZona = true
    state = "show"
    animTick = getTickCount()

    iconStartTick = getTickCount()
    particles = {}

    triggerServerEvent("AZSafeZone:takeWeapons", localPlayer)

    setPedWeaponSlot(localPlayer, 0)
    setSafeControls(false)

    if not isEventHandlerAdded("onClientPlayerDamage", localPlayer, cancelDamage) then
        addEventHandler("onClientPlayerDamage", localPlayer, cancelDamage)
    end
end


local function exitSafeZone()
    if not enZona then return end

    enZona = false
    state = "hide"
    animTick = getTickCount()

    triggerServerEvent("AZSafeZone:returnWeapons", localPlayer)

    setSafeControls(true)

    if isEventHandlerAdded("onClientPlayerDamage", localPlayer, cancelDamage) then
        removeEventHandler("onClientPlayerDamage", localPlayer, cancelDamage)
    end
end


function isEventHandlerAdded(eventName, attachedTo, func)
    if type(eventName) ~= "string" then return false end
    if not isElement(attachedTo) then return false end
    if type(func) ~= "function" then return false end

    local handlers = getEventHandlers(eventName, attachedTo)
    if type(handlers) ~= "table" then return false end

    for _, handler in ipairs(handlers) do
        if handler == func then
            return true
        end
    end

    return false
end


addEventHandler("onClientResourceStart", resourceRoot, function()
    Fonts.title = dxCreateFont("font.ttf", 13, false, "antialiased")
    Fonts.sub = dxCreateFont("font.ttf", sx(10), false, "cleartype") or "default"

    icon = dxCreateTexture("icon.png")
    iconShield = dxCreateTexture("icon1.png")

    outputDebugString("==============================================", 3, 0, 255, 0)
    outputDebugString("[A.M]ZonaSegura iniciado correctamente", 3, 0, 255, 0)
    outputDebugString("Carpeta/Resource: [A.M]ZonaSegura", 3, 0, 255, 0)
    outputDebugString("Autor/Creador: angelmorales330", 3, 0, 255, 0)
    outputDebugString("Estado: sistema cargado sin errores", 3, 0, 255, 0)
    outputDebugString("==============================================", 3, 0, 255, 0)

    for _, v in ipairs(zonas) do
        local col = createColCuboid(v[1], v[2], v[3], v[4], v[5], v[6])
        table.insert(colshapes, col)

        createRadarArea(v[1], v[2], v[4], v[5], 90, 0, 160, 110)

        addEventHandler("onClientColShapeHit", col, function(player)
            if player == localPlayer then
                enterSafeZone()
            end
        end)

        addEventHandler("onClientColShapeLeave", col, function(player)
            if player == localPlayer then
                exitSafeZone()
            end
        end)
    end
end)


addEventHandler("onClientResourceStop", resourceRoot, function()
    setSafeControls(true)

    if isEventHandlerAdded("onClientPlayerDamage", localPlayer, cancelDamage) then
        removeEventHandler("onClientPlayerDamage", localPlayer, cancelDamage)
    end
end)


addEventHandler("onClientPlayerWeaponSwitch", localPlayer, function()
    if enZona then
        cancelEvent()
        setPedWeaponSlot(localPlayer, 0)
    end
end)


-- dc:angelmorales330

setTimer(function()
    if enZona then
        setPedWeaponSlot(localPlayer, 0)
        setSafeControls(false)
    end
end, 250, 0)


addEventHandler("onClientRender", root, function()
    if state == "hidden" then return end

    local now = getTickCount()
    local progress = math.min((now - animTick) / animTime, 1)

    local panelW = sx(395)
    local panelH = sy(96)
    local radius = sx(24)

    local x = (screenW - panelW) / 2
    local yShow = screenH - sy(900)
    local yHidden = screenH + sy(160)

    local y, alpha

    if state == "show" then
        y = interpolateBetween(yHidden, 0, 0, yShow, 0, 0, progress, "OutBack")
        alpha = interpolateBetween(0, 0, 0, 255, 0, 0, progress, "Linear")

        if progress >= 1 then
            state = "visible"
        end

    elseif state == "visible" then
        y = yShow
        alpha = 255

    elseif state == "hide" then
        y = interpolateBetween(yShow, 0, 0, yHidden, 0, 0, progress, "InBack")
        alpha = interpolateBetween(255, 0, 0, 0, 0, 0, progress, "Linear")

        if progress >= 1 then
            state = "hidden"
            return
        end
    end

    local a = alpha / 255


for i = 18, 1, -1 do

    dxDrawRoundedRectangle(

        x - sx(i * 1.5),
        y - sy(i * 1.5),

        panelW + sx(i * 3),
        panelH + sy(i * 3),

        radius + sx(4),

        tocolor(
            120,
            0,
            255,
            3 * a
        )

    )

end


for i = 8, 1, -1 do

    dxDrawRoundedRectangle(

        x - sx(i),
        y - sy(i),

        panelW + sx(i * 2),
        panelH + sy(i * 2),

        radius + sx(2),

        tocolor(
            180,
            40,
            255,
            6 * a
        )

    )

end


    dxDrawRoundedRectangle(
        x,
        y,
        panelW,
        panelH,
        radius,
        tocolor(10, 8, 18, 235 * a)
    )


    dxDrawRoundedRectangle(
        x + sx(2),
        y + sy(2),
        panelW - sx(4),
        panelH - sy(4),
        radius,
        tocolor(16, 12, 26, 255 * a)
    )


local borderColor = tocolor(155, 0, 255, 255 * a)

dxDrawRoundedRectangle(
    x - 1.1,
    y - 1.1,
    panelW + 2.1,
    panelH + 2.1,
    radius,
    borderColor
)

dxDrawRoundedRectangle(
    x + 1.1,
    y + 1.1,
    panelW - 2.1,
    panelH - 2.1,
    radius,
    tocolor(16, 12, 26, 255 * a)
)


for i = 5, 1, -1 do
    dxDrawRectangle(
        x + sx(80) - sx(i),
        y + sy(15),
        sx(1.4) + sx(i * 2),
        panelH - sy(30),
        tocolor(140, 0, 255, 8 * a)
    )
end

dxDrawRectangle(
    x + sx(80),
    y + sy(15),
    sx(2),
    panelH - sy(30),
    tocolor(180, 40, 255, 255 * a)
)


local iconElapsed = now - iconStartTick
local currentIcon = iconElapsed < 5000 and iconShield or icon

local hover = math.sin(now / 420) * sy(3)
local pulse = 1 + math.sin(now / 500) * 0.05

local iconX = x + sx(20)
local iconY = y + sy(22) + hover
local iconSize = sx(40) * pulse


for i = 6, 1, -1 do
    dxDrawImage(
        iconX - sx(i),
        iconY - sy(i),
        iconSize + sx(i * 2),
        iconSize + sy(i * 2),
        currentIcon,
        0,
        0,
        0,
        tocolor(155, 0, 255, 10 * a)
    )
end


if currentIcon then
    dxDrawImage(
        iconX,
        iconY,
        iconSize,
        iconSize,
        currentIcon,
        0,
        0,
        0,
        tocolor(255, 255, 255, 255 * a)
    )
end


if iconElapsed >= 5000 then

    if math.random(1, 9) == 1 then
        table.insert(particles, {
            x = iconX + math.random(10, 30),
            y = iconY + math.random(4, 16),
            size = math.random(1, 3),
            speed = math.random(6, 14) / 10,
            alpha = 140
        })
    end

    for i = #particles, 1, -1 do
        local p = particles[i]

        p.y = p.y - p.speed
        p.x = p.x + math.sin(now / 280 + i) * 0.18
        p.alpha = p.alpha - 1.5


        dxDrawCircle(
            p.x,
            p.y,
            p.size + 2,
            0,
            360,
            tocolor(155, 0, 255, p.alpha * 0.15 * a),
            tocolor(220, 120, 255, p.alpha * 0.15 * a),
            12
        )


        dxDrawCircle(
            p.x,
            p.y,
            p.size,
            0,
            360,
            tocolor(230, 210, 255, p.alpha * a),
            tocolor(170, 70, 255, p.alpha * a),
            12
        )

        if p.alpha <= 0 then
            table.remove(particles, i)
        end
    end
end


    dxDrawText(
        "ESTÁS PROTEGIDO",
        x + sx(105),
        y + sy(20),
        sx(300),
        sy(24),
        tocolor(255, 255, 255, 255 * a),
        0.8,
        Fonts.title,
        "left",
        "top"
    )


for i = 12, 1, -1 do

    dxDrawText(
        "ZONA SEGURA • AZUA RP",
        x + sx(108) - sx(i/3),
        y + sy(60) - sy(i/3),
        sx(330),
        sy(20),
        tocolor(160, 0, 255, 22 * a),
        0.9,
        Fonts.sub,
        "left",
        "top",
        false,
        false,
        false,
        true
    )

end


dxDrawText(
    "ZONA SEGURA • AZUA RP",
    x + sx(108),
    y + sy(60),
    sx(330),
    sy(20),
    tocolor(245, 245, 255, 255 * a),
    0.9,
    Fonts.sub,
    "left",
    "top",
    false,
    false,
    false,
    true
)


local barWidth = panelW - sx(40)
local barHeight = sy(5)
local barX = x + ((panelW - barWidth) / 2)
local barY = y + panelH - sy(9)

local duration = 1000
local progress = (getTickCount() % duration) / duration

local currentWidth = interpolateBetween(
    barWidth * 0.25,0,0,
    barWidth,0,0,
    math.abs(math.sin(progress * math.pi)),
    "Linear"
)



for i = 14,1,-1 do
    local glowHeight = barHeight + sy(i/2)
    local glowRadius = glowHeight / 2

    dxDrawRoundedRectangle(
        barX,
        barY - sy(i/4),
        currentWidth,
        glowHeight,
        glowRadius,
        tocolor(155, 0, 255, 7 * a)
    )
end


local barRadius = barHeight

dxDrawRoundedRectangle(
    barX,
    barY,
    currentWidth,
    barHeight,
    barRadius,
    tocolor(155, 0, 255, 255 * a)
)
end)
--========================================--
--   AUTOR: angelmorales330 (PROTEGIDO)   --
--========================================--
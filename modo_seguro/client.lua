local inmortalActivo = false

local function aplicarControlesInmortal(estado)
    if estado then
        setPedWeaponSlot(localPlayer, 0)
        toggleControl("fire", false)
        toggleControl("action", false)
        toggleControl("aim_weapon", false)
        toggleControl("next_weapon", false)
        toggleControl("previous_weapon", false)
    else
        toggleControl("fire", true)
        toggleControl("action", true)
        toggleControl("aim_weapon", true)
        toggleControl("next_weapon", true)
        toggleControl("previous_weapon", true)
    end
end

local function alternarInmortal()
    inmortalActivo = not inmortalActivo
    aplicarControlesInmortal(inmortalActivo)
    setElementData(localPlayer, "modoInmortalActivo", inmortalActivo)

    if inmortalActivo then
        outputChatBox("#00FF00[SISTEMA] #FFFFFFModo inmortal ACTIVADO (#00FF00PERSONAJE SEGURO#FFFFFF).", 255, 255, 255, true)
    else
        outputChatBox("#FF0000[SISTEMA] #FFFFFFModo inmortal DESACTIVADO.", 255, 255, 255, true)
    end
end

addCommandHandler("inv", alternarInmortal)
addCommandHandler("god", alternarInmortal)
addCommandHandler("inmortal", alternarInmortal)

addEventHandler("onClientPlayerWeaponSwitch", localPlayer, function(prevSlot, newSlot)
    if inmortalActivo and newSlot ~= 0 then
        cancelEvent()
        setPedWeaponSlot(localPlayer, 0)
    end
end)

addEventHandler("onClientRender", root, function()
    if inmortalActivo and getPedWeaponSlot(localPlayer) ~= 0 then
        setPedWeaponSlot(localPlayer, 0)
    end

    local camX, camY, camZ = getCameraMatrix()

    for _, jugador in ipairs(getElementsByType("player")) do
        if isElementStreamedIn(jugador) and getElementData(jugador, "modoInmortalActivo") == true then
            local hx, hy, hz = getPedBonePosition(jugador, 8)
            if hx then
                local distancia = getDistanceBetweenPoints3D(camX, camY, camZ, hx, hy, hz)
                if distancia <= 25 then
                    local sx, sy = getScreenFromWorldPosition(hx, hy, hz + 0.35, 0.06, false)
                    if sx and sy and isLineOfSightClear(camX, camY, camZ, hx, hy, hz + 0.25, true, false, false, true, false, false, false, jugador) then
                        local escala = math.max(0.75, math.min(1.35, 1.35 - (distancia / 35)))
                        -- Borde negro y texto verde puro (0, 255, 0)
                        for ox = -1, 1 do
                            for oy = -1, 1 do
                                if ox ~= 0 or oy ~= 0 then
                                    dxDrawText("PERSONAJE SEGURO", sx + ox, sy + oy, sx + ox, sy + oy, tocolor(0, 0, 0, 235), escala, "default-bold", "center", "center", false, false, false, false, false)
                                end
                            end
                        end
                        dxDrawText("PERSONAJE SEGURO", sx, sy, sx, sy, tocolor(0, 255, 0, 255), escala, "default-bold", "center", "center", false, false, false, false, false)
                    end
                end
            end
        end
    end
end)

addEventHandler("onClientPlayerDamage", localPlayer, function()
    if inmortalActivo then
        cancelEvent()
    end
end)

addEventHandler("onClientPlayerStealthKill", localPlayer, function()
    if inmortalActivo then
        cancelEvent()
    end
end)

addEventHandler("onClientPlayerWeaponFire", localPlayer, function()
    if inmortalActivo then
        cancelEvent()
    end
end)

addEventHandler("onClientResourceStop", resourceRoot, function()
    setElementData(localPlayer, "modoInmortalActivo", false)
    if inmortalActivo then
        aplicarControlesInmortal(false)
    end
end)
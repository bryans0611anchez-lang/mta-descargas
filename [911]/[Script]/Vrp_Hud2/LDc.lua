local x, y = guiGetScreenSize()

local fonts = {
    dxCreateFont('assets/fonts/black.ttf', 20);
    dxCreateFont('assets/fonts/medium.ttf', 9);
    dxCreateFont('assets/fonts/black.ttf', 10);
}

local tick = getTickCount()
local circleScale, sizeStroke = 47, 10
local circleLeft, circleTop = circleScale + 37, x - circleScale - 15
local components = { "weapon", "ammo", "health", "clock", "money", "breath", "armour", "wanted" }
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()),
function ()
	for _, component in ipairs( components ) do
		setPlayerHudComponentVisible( component, false )
	end

    createCircleStroke('bgHealth', circleScale, circleScale, sizeStroke)
    createCircleStroke('health', circleScale, circleScale, sizeStroke)

    createCircleStroke('bgArmor', circleScale, circleScale, sizeStroke)
    createCircleStroke('armor', circleScale, circleScale, sizeStroke)

    createCircleStroke('bgHunger', circleScale, circleScale, sizeStroke)
    createCircleStroke('hunger', circleScale, circleScale, sizeStroke)

    createCircleStroke('bgThirst', circleScale, circleScale, sizeStroke)
    createCircleStroke('thirst', circleScale, circleScale, sizeStroke)

    createCircleStroke('bgStamina', circleScale, circleScale, sizeStroke)
    createCircleStroke('stamina', circleScale, circleScale, sizeStroke)

    createCircleStroke('bgVoice', circleScale, circleScale, sizeStroke)
    createCircleStroke('voice', circleScale, circleScale, sizeStroke)
end)

function draw_hud()
    alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 1000), 'Linear')
    if (isPedInVehicle(localPlayer)) then 
        drawItem('bgHealth', x - 54, y - 281, tocolor(101, 101, 101, alpha * 86))
        drawItem('health', x - 54, y - 281, tocolor(255, 0, 0, alpha))
        drawItem('bgArmor', x - 54, y - 230, tocolor(101, 101, 101, alpha * 86))
        drawItem('armor', x - 54, y - 230, tocolor(36, 254, 0, alpha))
        drawItem('bgHunger', x - 54, y - 179, tocolor(101, 101, 101, alpha * 86))
        drawItem('hunger', x - 54, y - 179, tocolor(255, 185, 0, alpha))
        drawItem('bgThirst', x - 54, y - 128, tocolor(101, 101, 101, alpha * 86))
        drawItem('thirst', x - 54, y - 128, tocolor(0, 0, 255, alpha))
        drawItem('bgVoice', x - 54, y - 77, tocolor(101, 101, 101, alpha * 86))

        if (voice) then 
            drawItem('voice', x - 54, y - 77, tocolor(255, 0, 0, alpha))
        end

        dxDrawImage(x - 36.4, y - 265, 13, 218, 'assets/vehicleIcons.png', 0, 0, 0, tocolor(255, 255, 255, alpha))
        local vehicle = getPedOccupiedVehicle(localPlayer) 
        if (isElement(vehicle)) then 
            local kmh = getElementSpeed(vehicle, 1) 
            dxDrawImage(x - 200, y - 85, 110, 76, 'assets/speedBar.png', 0, 0, 0, tocolor(255, 255, 255, alpha * 0.4))

            if (kmh <= 400) then 
                dxDrawImageSection(x - 200, y - 85, 110 * (kmh / 400), 76, 0, 0, 110 * (kmh / 400), 76, 'assets/speedBar.png', 0, 0, 0, tocolor(222, 157, 31, alpha))
            else
                dxDrawImage(x - 200, y - 85, 110, 76, 'assets/speedBar.png', 0, 0, 0, tocolor(222, 157, 31, alpha))
            end

            kmh = math.floor(kmh)
            if (kmh == 0) then 
                kmh = '#42424200'..kmh
            elseif (kmh < 10) then 
                kmh = '#42424200#FFFFFF'..kmh
            elseif (kmh < 100) then 
                kmh = '#4242420#FFFFFF'..kmh
            end 
            dxDrawText(kmh, x - 171, y - 75, 0, 0, tocolor(255, 255, 255, alpha), 1, fonts[1], 'left', 'top', false, false, false, true)
            dxDrawText('KMH', x - 105, y - 65, 0, 0, tocolor(255, 255, 255, alpha), 1, fonts[2])

            dxDrawImage(x - 77, y - 61, 16, 17, 'assets/belt.png', 0, 0, 0, (getElementData(localPlayer, config.cinto) and tocolor(255, 255, 255, alpha) or tocolor(255, 255, 255, alpha * 0.5)))
            dxDrawImage(x - 74, y - 84, 9, 13, 'assets/lights.png', 0, 0, 0, (getVehicleOverrideLights(vehicle) == 2 and tocolor(255, 255, 255, alpha) or tocolor(255, 255, 255, alpha * 0.5)))
            dxDrawImage(x - 74, y - 105, 10, 11, 'assets/engine.png', 0, 0, 0, (getVehicleEngineState(vehicle) and tocolor(255, 255, 255, alpha) or tocolor(255, 255, 255, alpha * 0.5)))

            dxDrawImage(x - 118, y - 103, 10, 11, 'assets/fuel.png', 0, 0, 0, tocolor(255, 255, 255, alpha))
            dxDrawText(math.floor((getElementData(vehicle, config.gasolina) or 100))..'%', (x - 121) - (dxGetTextWidth(math.floor((getElementData(vehicle, config.gasolina) or 100))..'%', 1, fonts[3])), y - 106, 0, 0, tocolor(255, 255, 255, alpha), 1, fonts[3])
        end
    else
        drawItem('bgHealth', x - 298, y - 55, tocolor(101, 101, 101, alpha * 86))
        drawItem('health', x - 298, y - 55, tocolor(255, 0, 0, alpha))
        drawItem('bgArmor', x - 250, y - 55, tocolor(101, 101, 101, alpha * 86))
        drawItem('armor', x - 250, y - 55, tocolor(36, 254, 0, alpha))
        drawItem('bgHunger', x - 201, y - 55, tocolor(101, 101, 101, alpha * 86))
        drawItem('hunger', x - 201, y - 55, tocolor(255, 185, 0, alpha))
        drawItem('bgThirst', x - 153, y - 55, tocolor(101, 101, 101, alpha * 86))
        drawItem('thirst', x - 153, y - 55, tocolor(0, 0, 255, alpha))
        drawItem('bgStamina', x - 104, y - 55, tocolor(101, 101, 101, alpha * 86))
        drawItem('stamina', x - 104, y - 55, tocolor(0, 213, 239, alpha))
        drawItem('bgVoice', x - 56, y - 55, tocolor(101, 101, 101, alpha * 86))

        if (voice) then 
            drawItem('voice', x - 56, y - 55, tocolor(238, 0, 0, alpha))
        end

        dxDrawImage(x - 280, y - 43, 253, 20, 'assets/icons.png', 0, 0, 0, tocolor(255, 255, 255, alpha)) 
    end 

    setSVGOffset('health', getElementHealth(localPlayer))
    setSVGOffset('armor', getPedArmor(localPlayer))
    setSVGOffset('armor', getPedArmor(localPlayer))
    setSVGOffset('hunger', (getElementData(localPlayer, config.fome) or 100))
    setSVGOffset('thirst', (getElementData(localPlayer, config.sede) or 100))
    setSVGOffset('stamina', (getElementData(localPlayer, config.stamina) or 100))
end
addEventHandler('onClientRender', root, draw_hud)

addEventHandler('onClientPlayerVoiceStart', localPlayer,
    function ()
        voice = true 
    end
)

addEventHandler('onClientPlayerVoiceStop', localPlayer,
    function ()
        voice = false 
    end
)

addEventHandler("onPlayerJoin", getResourceRootElement(getThisResource()),
function ()
	for _, component in ipairs( components ) do
		setPlayerHudComponentVisible( component, false )
	end
end)

addEventHandler('onClientPlayerVehicleEnter', localPlayer, 
    function()
        tick = getTickCount()
    end
)

addEventHandler('onClientPlayerVehicleExit', localPlayer, 
    function()
        tick = getTickCount()
    end
)
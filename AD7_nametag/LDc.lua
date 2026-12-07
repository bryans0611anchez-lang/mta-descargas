--]]
    --» sᴄʀɪᴘᴛ ғᴇɪᴛᴏ ᴘᴏʀ » Pedrooooo#1554
--]]

local x, y = guiGetScreenSize() 
local font = dxCreateFont('assets/regular.ttf', 25)
local voice = {}

addEventHandler('onClientRender', root, 
    function()
        if not (tick) then tick = getTickCount() end
        local alphaStaff = interpolateBetween(50, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 1000), 'SineCurve')
	    local cx, cy, cz, lx, ly, lz = getCameraMatrix()
        for _, player in ipairs(getElementsByType('player')) do 

            if (isPlayerNametagShowing(player)) then 
                setPlayerNametagShowing(player, false)
            end
            
            if (player ~= localPlayer) then 
                local vx, vy, vz = getPedBonePosition(player, 8)
                local dist = getDistanceBetweenPoints3D(cx, cy, cz, vx, vy, vz)
                if (dist < config.normal_distance and isLineOfSightClear(cx, cy, cz, vx, vy, vz, true, false, false)) then
                    local x, y = getScreenFromWorldPosition(vx + 0.04, vy, vz + 0.35)
                    if (x and y) then
                        local ID = getElementData(player, 'ID') or 'N/A'
                        if getElementAlpha(player) ~= 0 then
                            local h = dxGetFontHeight(1, font)
                            local w = dxGetTextWidth(getPlayerName(player)..' ('..ID..')', 0.1, font, true)
                            local color = (getElementData(player, 'name_color') or tocolor(255, 255, 255, 255))

                            if (voice[player]) then 
                                dxDrawText(removeHex(getPlayerName(player))..' ('..ID..')', x - (w * 2), y, 0, 0, config.voiceColor, 0.5, font, 'left', 'top', false, false, false, true, false)
                            else
                                dxDrawText(removeHex(getPlayerName(player))..' ('..ID..')', x - (w * 2), y, 0, 0, color, 0.5, font, 'left', 'top', false, false, false, true, false)
                            end

                            if (getElementData(player, 'staffAcess')) then 
                                dxDrawImage(x - 27, y - 40, 62, 60, 'assets/logo.png', 0, 0, 0, tocolor(255, 255, 255, alphaStaff))     
                            end
                        end
                    end
                end
            end 
        end
    end
)

addEventHandler('onClientPlayerVoiceStart', root,
    function()
        voice[source] = true
    end
)

addEventHandler('onClientPlayerVoiceStop', root,
    function()
        voice[source] = false
    end
)

------------------------------------------------
function removeHex (s)
    if type (s) == 'string' then
        while (s ~= s:gsub ('#%x%x%x%x%x%x', '')) do
            s = s:gsub ('#%x%x%x%x%x%x', '')
        end
    end
    return s or false
end
------------------------------------------------       
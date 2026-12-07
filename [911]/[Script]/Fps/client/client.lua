local FPSLimit, lastTick, framesRendered, FPS = 100, getTickCount(), 0, 0

screen = {guiGetScreenSize ()}
resolution = {1366, 768}
sx, sy = screen[1] / resolution[1], screen[2] / resolution[2]

function setScreenPosition (x, y, w, h)
    return ((x / resolution[1]) * screen[1]), ((y / resolution[2]) * screen[2]), ((w / resolution[1]) * screen[1]), ((h / resolution[2]) * screen[2])
end

_dxCreateFont = dxCreateFont
function dxCreateFont (path, scale, ...)
    local _, scale, _, _ = setScreenPosition (0, scale, 0, 0)
    return _dxCreateFont (path, scale, ...)
end

_dxDrawText = dxDrawText
function dxDrawText (text, x, y, w, h, ...)
    local x, y, w, h = setScreenPosition (x, y, w, h)
    return _dxDrawText (text, x, y, (x + w), (y + h), ...)
end

--> --> --> --> --> utils <-- <-- <-- <-- <--
function getFont(font, size)
    if (not fonts) then
        fonts = {}
    end

    if (not fonts[font]) then
        fonts[font] = {}
    end

    if (not fonts[font][size]) then
        fonts[font][size] = dxCreateFont('client/'..font..'.ttf', size)
    end

    return fonts[font][size]
end

function createText ( )

    local currentTick = getTickCount()
    local elapsedTime = currentTick - lastTick

	local time = getRealTime( )
	local hours = time.hour
	local minutes = time.minute
    local formattedTime = string.format( "%02d:%02d", hours, minutes )

    if elapsedTime >= 1000 then
        FPS = framesRendered
        lastTick = currentTick
        framesRendered = 0
    else
        framesRendered = framesRendered + 1
    end
    
    if FPS > FPSLimit then
        FPS = FPSLimit
    end

    dxDrawText( ''..config.nameServer..' | ID '..(getElementData(localPlayer, config.elementData) or '0')..' | FPS '..tonumber(FPS)..' | '..formattedTime..'', 1135, 755.2, 149, 11, tocolor(170, 170, 170, 255), 1, getFont('Montserrat-Bold', 9.5), 'right', 'center')
    
end
addEventHandler ( "onClientRender", root, createText )

addEventHandler( 'onClientResourceStart', resourceRoot, 
function ()
    if config.messageInit then 
        outputDebugString(''..getResourceName(getThisResource( ))..' Iniciado', 4, 93, 0, 167)
    end
end 
)
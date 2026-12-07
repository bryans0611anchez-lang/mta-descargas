-- Para comprar scripts/resources exclusivos me chama no discord
-- Discord: 马修斯#5732

Bind = "M" -- bind a qual você quer ativar/desativar o cursor

cursorEnabled = {} -- armazenar jogadores que tem cursor ligado/desligado

function toggleCursor( thePlayer )
    if cursorEnabled[ thePlayer ] then 
        showCursor( thePlayer, false )
        cursorEnabled[ thePlayer ] = false
    else 
        showCursor( thePlayer, true )
        cursorEnabled[ thePlayer ] = true
    end
end

function reiniciarCursor()
    for index, player in ipairs(getElementsByType("player")) do
        bindKey(player, Bind, "down", toggleCursor)
        cursorEnabled[ player ] = false
    end
end
addEventHandler("onResourceStart", getResourceRootElement(getThisResource()), reiniciarCursor)
    
function setarCursor()
    bindKey(source, Bind, "down", toggleCursor)
    cursorEnabled[ source ] = false
end
addEventHandler("onPlayerJoin", getRootElement(), setarCursor)
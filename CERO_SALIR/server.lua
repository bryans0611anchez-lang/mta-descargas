local MAX_PING = 1500

local CHECK_INTERVAL = 1 

local KICK_MESSAGE = "[Server Security] High Ping Protection Triggered (1500ms)"

function checkPlayerPing()
    for _, player in ipairs(getElementsByType("player")) do
        local playerPing = getPlayerPing(player)
        
        if playerPing and playerPing > MAX_PING then
            kickPlayer(player, KICK_MESSAGE)
            
            outputServerConsole(string.format("[ANTI-CHEAT] Kicked %s | Extreme Ping: %dms", getPlayerName(player), playerPing))
        end
    end
end

setTimer(checkPlayerPing, CHECK_INTERVAL * 1000, 0)
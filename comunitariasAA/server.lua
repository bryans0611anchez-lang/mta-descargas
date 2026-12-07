-- ============================================================================
-- SISTEMA DE COMUNITARIAS - SERVER SIDE
-- ============================================================================

local sanctionedPlayers = {} -- [player] = { count, total, reason, staffName, object, marker, col, timer, isCollecting, lastSpawnerIdx }

-- ----------------------------------------------------------------------------
-- ENVIAR WEBHOOK A DISCORD (REGISTRO DE COMUNITARIA)
-- ----------------------------------------------------------------------------
local function sendDiscordWebhook(targetPlayer, amount, reason, staffPlayer)
    if not CONFIG.DiscordWebhookEnabled or not CONFIG.DiscordWebhookURL or CONFIG.DiscordWebhookURL == "" or string.find(CONFIG.DiscordWebhookURL, "TU_WEBHOOK_AQUI") then
        return
    end

    -- 1. Datos del Usuario Sancionado
    local targetName = "Desconocido"
    local targetID = "N/A"

    if isElement(targetPlayer) and getElementType(targetPlayer) == "player" then
        targetName = getPlayerName(targetPlayer):gsub("#%x%x%x%x%x%x", "")
        targetID = getElementData(targetPlayer, "ID") or getElementData(targetPlayer, "playerid") or getElementData(targetPlayer, "id")
        if not targetID then
            local acc = getPlayerAccount(targetPlayer)
            targetID = (acc and not isGuestAccount(acc)) and getAccountName(acc) or "N/A"
        end
    elseif type(targetPlayer) == "string" then
        targetName = targetPlayer
    end

    -- 2. Datos del Staff
    local staffName = "Consola"
    local staffID = "0"
    local staffRank = "Consola"

    if isElement(staffPlayer) and getElementType(staffPlayer) == "player" then
        staffName = getPlayerName(staffPlayer):gsub("#%x%x%x%x%x%x", "")
        staffID = getElementData(staffPlayer, "ID") or getElementData(staffPlayer, "playerid") or getElementData(staffPlayer, "id")
        if not staffID then
            local acc = getPlayerAccount(staffPlayer)
            staffID = (acc and not isGuestAccount(acc)) and getAccountName(acc) or "N/A"
        end

        local acc = getPlayerAccount(staffPlayer)
        if acc and not isGuestAccount(acc) then
            local accName = getAccountName(acc)
            for _, groupName in ipairs(CONFIG.AllowedACL or {}) do
                local group = aclGetGroup(groupName)
                if group and isObjectInACLGroup("user." .. accName, group) then
                    staffRank = groupName
                    break
                end
            end
        end
    end

    -- 3. Fecha y Hora actual
    local time = getRealTime()
    local dateStr = string.format("%02d/%02d/%04d", time.monthday, time.month + 1, time.year + 1900)
    local timeStr = string.format("%02d:%02d:%02d", time.hour, time.minute, time.second)

    -- 4. Estructura de Embeds para Discord
    local userValue = "**Nombre de usuario:** " .. tostring(targetName) .. "\n" ..
                      "**ID del usuario:** " .. tostring(targetID) .. "\n" ..
                      "**Cantidad de comunitaria:** " .. tostring(amount) .. "\n" ..
                      "**Razón:** " .. tostring(reason or "Incumplimiento de normas") .. "\n" ..
                      "**Información adicional:** Dimensión " .. tostring(CONFIG.JailLocation.dimension or 5) .. " (Zona de Servicio)"

    local staffValue = "**Nombre de usuario del Staff:** " .. tostring(staffName) .. "\n" ..
                       "**ID del Staff:** " .. tostring(staffID) .. "\n" ..
                       "**Rango:** " .. tostring(staffRank) .. "\n" ..
                       "**Fecha:** " .. tostring(dateStr) .. "\n" ..
                       "**Hora:** " .. tostring(timeStr)

    local payloadTable = {
        embeds = {
            {
                title = "📋 REGISTRO DE COMUNITARIA",
                color = 16752394,
                fields = {
                    {
                        name = "👤 INFORMACIÓN DEL USUARIO",
                        value = userValue,
                        inline = false
                    },
                    {
                        name = "🛡️ INFORMACIÓN DEL STAFF",
                        value = staffValue,
                        inline = false
                    }
                },
                footer = {
                    text = tostring(CONFIG.ServerName or "Servidor Roleplay") .. " • Registro de Sanciones"
                }
            }
        }
    }

    -- En MTA:SA, toJSON envuelve el objeto en [ ], por lo que quitamos los corchetes exteriores
    local rawJSON = toJSON(payloadTable)
    local jsonBody = rawJSON
    if rawJSON:sub(1, 1) == "[" and rawJSON:sub(-1, -1) == "]" then
        jsonBody = rawJSON:sub(2, -2)
    end

    -- Opciones de envío HTTP
    local requestOptions = {
        method = "POST",
        headers = {
            ["Content-Type"] = "application/json",
            ["User-Agent"] = "MTA-SA-Server"
        },
        postData = jsonBody
    }

    local function onWebhookResponse(responseData, errorInfo)
        local statusCode = (type(errorInfo) == "table" and errorInfo.statusCode) or errorInfo
        if statusCode == 200 or statusCode == 204 or statusCode == 0 then
            outputDebugString("[Comunitarias] Webhook enviado a Discord exitosamente.", 3)
            if isElement(staffPlayer) then
                outputChatBox(CONFIG.ChatPrefix .. "#00FF00Registro enviado a Discord correctamente.", staffPlayer, 255, 255, 255, true)
            end
        else
            outputDebugString("[Comunitarias] Error al enviar Webhook a Discord (Status: " .. tostring(statusCode) .. "): " .. tostring(responseData), 1)
        end
    end

    fetchRemote(CONFIG.DiscordWebhookURL, requestOptions, onWebhookResponse)
end

-- ----------------------------------------------------------------------------
-- VERIFICAR PERMISOS ACL DEL STAFF
-- ----------------------------------------------------------------------------
local function isPlayerStaff(player)
    if not isElement(player) or getElementType(player) ~= "player" then return false end
    local account = getPlayerAccount(player)
    if not account or isGuestAccount(account) then return false end
    
    local accountName = getAccountName(account)
    for _, aclGroup in ipairs(CONFIG.AllowedACL or {}) do
        local group = aclGetGroup(aclGroup)
        if group and isObjectInACLGroup("user." .. accountName, group) then
            return true
        end
    end
    return false
end

-- ----------------------------------------------------------------------------
-- BUSCAR JUGADOR POR ID O POR NOMBRE PARCIAL
-- ----------------------------------------------------------------------------
local function findTargetPlayer(identifier)
    if not identifier or identifier == "" then return nil end

    if isElement(identifier) and getElementType(identifier) == "player" then
        return identifier
    end

    local idStr = tostring(identifier):gsub("#%x%x%x%x%x%x", "")
    local targetID = tonumber(idStr)

    if targetID then
        for _, p in ipairs(getElementsByType("player")) do
            local pID = getElementData(p, "ID") or getElementData(p, "playerid") or getElementData(p, "id")
            if pID and tonumber(pID) == targetID then
                return p
            end
        end
    end

    local idLower = string.lower(idStr)
    for _, p in ipairs(getElementsByType("player")) do
        local name = getPlayerName(p):gsub("#%x%x%x%x%x%x", "")
        local nameLower = string.lower(name)
        if nameLower == idLower or string.find(nameLower, idLower, 1, true) then
            return p
        end
    end

    return nil
end

local spawnPlayerTask
local releasePlayer

-- ----------------------------------------------------------------------------
-- LIMPIAR ELEMENTOS ACTIVOS DE UN JUGADOR SANCIONADO
-- ----------------------------------------------------------------------------
local function cleanPlayerTaskElements(player)
    local data = sanctionedPlayers[player]
    if not data then return end

    if isTimer(data.timer) then
        killTimer(data.timer)
        data.timer = nil
    end

    if isElement(data.marker) then
        destroyElement(data.marker)
        data.marker = nil
    end

    if isElement(data.object) then
        destroyElement(data.object)
        data.object = nil
    end

    if isElement(data.col) then
        destroyElement(data.col)
        data.col = nil
    end

    data.isCollecting = false
end

-- ----------------------------------------------------------------------------
-- CREAR SIGUIENTE CAJA / MARCADOR DE TRABAJO
-- ----------------------------------------------------------------------------
spawnPlayerTask = function(player)
    if not isElement(player) then return end
    local data = sanctionedPlayers[player]
    if not data or data.count <= 0 then return end

    cleanPlayerTaskElements(player)

    local spawners = CONFIG.TaskSpawners
    if not spawners or #spawners == 0 then return end

    local nextIdx = math.random(1, #spawners)
    if #spawners > 1 and data.lastSpawnerIdx and nextIdx == data.lastSpawnerIdx then
        nextIdx = (nextIdx % #spawners) + 1
    end
    data.lastSpawnerIdx = nextIdx

    local pos = spawners[nextIdx]
    local dimension = CONFIG.JailLocation.dimension or 5
    local interior = CONFIG.JailLocation.interior or 0

    local boxObj = createObject(CONFIG.BoxModel or 1271, pos.x, pos.y, pos.z - 0.2)
    if isElement(boxObj) then
        setElementDimension(boxObj, dimension)
        setElementInterior(boxObj, interior)
        setElementCollisionsEnabled(boxObj, false)
        data.object = boxObj
    end

    local markerColor = CONFIG.MarkerColor or {255, 170, 0, 150}
    local marker = createMarker(pos.x, pos.y, pos.z - 0.8, "cylinder", CONFIG.MarkerSize or 1.5, markerColor[1], markerColor[2], markerColor[3], markerColor[4])
    if isElement(marker) then
        setElementDimension(marker, dimension)
        setElementInterior(marker, interior)
        data.marker = marker
    end

    local col = createColSphere(pos.x, pos.y, pos.z, (CONFIG.MarkerSize or 1.5) + 0.5)
    if isElement(col) then
        setElementDimension(col, dimension)
        setElementInterior(col, interior)
        data.col = col
    end

    local function onPlayerHitBox(hitElement, matchingDimension)
        if hitElement == player and matchingDimension then
            if not sanctionedPlayers[player] then return end
            if data.isCollecting then return end

            data.isCollecting = true

            setElementFrozen(player, true)
            setPedAnimation(player, "bomber", "bom_plant", -1, true, false, false, false)

            triggerClientEvent(player, "comunitarias:startProgress", player, CONFIG.TaskDuration or 3000)

            data.timer = setTimer(function()
                if not isElement(player) or not sanctionedPlayers[player] then return end

                setElementFrozen(player, false)
                setPedAnimation(player, false)
                triggerClientEvent(player, "comunitarias:finishProgress", player)

                data.count = data.count - 1
                setElementData(player, "comunitariasRestantes", data.count)

                local acc = getPlayerAccount(player)
                if acc and not isGuestAccount(acc) then
                    setAccountData(acc, "comunitarias.restantes", data.count)
                end

                outputChatBox(CONFIG.ChatPrefix .. "¡Has recogido una caja! Te quedan #FFFF00" .. data.count .. " #FFFFFFcajas por recoger.", player, 255, 255, 255, true)

                if data.count <= 0 then
                    releasePlayer(player, nil, "¡Has completado todas tus tareas comunitarias y has quedado en libertad!")
                else
                    data.isCollecting = false
                    spawnPlayerTask(player)
                end
            end, CONFIG.TaskDuration or 3000, 1)
        end
    end

    if isElement(col) then
        addEventHandler("onColShapeHit", col, onPlayerHitBox)
    elseif isElement(marker) then
        addEventHandler("onMarkerHit", marker, onPlayerHitBox)
    end
end

-- ----------------------------------------------------------------------------
-- ASIGNAR COMUNITARIAS A UN JUGADOR
-- ----------------------------------------------------------------------------
local function sanctionPlayer(targetPlayer, amount, reason, staffPlayer)
    if not isElement(targetPlayer) then return false end

    amount = tonumber(amount) or 10
    if amount < 1 then amount = 1 end
    reason = tostring(reason or "Incumplimiento de normativas")

    local staffName = isElement(staffPlayer) and getPlayerName(staffPlayer) or "Consola/Staff"
    local targetName = getPlayerName(targetPlayer)

    if isPedInVehicle(targetPlayer) then
        removePedFromVehicle(targetPlayer)
    end

    sanctionedPlayers[targetPlayer] = {
        count = amount,
        total = amount,
        reason = reason,
        staffName = staffName,
        isCollecting = false,
        lastSpawnerIdx = nil
    }

    setElementData(targetPlayer, "enComunitarias", true)
    setElementData(targetPlayer, "isSanctioned", true)
    setElementData(targetPlayer, "comunitariasRestantes", amount)
    setElementData(targetPlayer, "comunitariasMotivo", reason)
    setElementData(targetPlayer, "comunitariasStaff", staffName)

    local acc = getPlayerAccount(targetPlayer)
    if acc and not isGuestAccount(acc) then
        setAccountData(acc, "comunitarias.restantes", amount)
        setAccountData(acc, "comunitarias.motivo", reason)
        setAccountData(acc, "comunitarias.staff", staffName)
    end

    setElementPosition(targetPlayer, CONFIG.JailLocation.x, CONFIG.JailLocation.y, CONFIG.JailLocation.z)
    setElementRotation(targetPlayer, 0, 0, CONFIG.JailLocation.rot or 0)
    setElementInterior(targetPlayer, CONFIG.JailLocation.interior or 0)
    setElementDimension(targetPlayer, CONFIG.JailLocation.dimension or 5)

    outputChatBox("#FF0000[Sanción] #FFFFFFEl jugador #FF9F0A" .. targetName .. " #FFFFFFha sido sancionado por #00BFFF" .. staffName .. " #FFFFFFcon #FFD700" .. amount .. " cajas #FFFFFFde comunitarias.", root, 255, 255, 255, true)
    outputChatBox("#FF0000[Sanción] #FFFFFFMotivo: #FFFF00" .. reason, root, 255, 255, 255, true)
    outputChatBox(CONFIG.ChatPrefix .. "Ve hacia los puntos marcados con cajas amarillas para recogerlas (3 segundos cada una).", targetPlayer, 255, 255, 255, true)

    -- Enviar Registro a Discord Webhook
    sendDiscordWebhook(targetPlayer, amount, reason, staffPlayer)

    spawnPlayerTask(targetPlayer)
    return true
end

-- ----------------------------------------------------------------------------
-- LIBERAR JUGADOR DE COMUNITARIAS
-- ----------------------------------------------------------------------------
releasePlayer = function(player, staffPlayer, customMessage)
    if not isElement(player) then return end

    cleanPlayerTaskElements(player)
    sanctionedPlayers[player] = nil

    setElementData(player, "enComunitarias", nil)
    setElementData(player, "isSanctioned", nil)
    setElementData(player, "comunitariasRestantes", nil)
    setElementData(player, "comunitariasMotivo", nil)
    setElementData(player, "comunitariasStaff", nil)

    local acc = getPlayerAccount(player)
    if acc and not isGuestAccount(acc) then
        setAccountData(acc, "comunitarias.restantes", false)
        setAccountData(acc, "comunitarias.motivo", false)
        setAccountData(acc, "comunitarias.staff", false)
    end

    setElementFrozen(player, false)
    setPedAnimation(player, false)
    triggerClientEvent(player, "comunitarias:finishProgress", player)

    setElementPosition(player, CONFIG.ReleaseLocation.x, CONFIG.ReleaseLocation.y, CONFIG.ReleaseLocation.z)
    setElementRotation(player, 0, 0, CONFIG.ReleaseLocation.rot or 90)
    setElementInterior(player, CONFIG.ReleaseLocation.interior or 0)
    setElementDimension(player, CONFIG.ReleaseLocation.dimension or 0)

    local msg = customMessage or (CONFIG.ChatPrefix .. "#00FF00Has sido liberado de tus tareas comunitarias.")
    outputChatBox(msg, player, 255, 255, 255, true)
end

-- ----------------------------------------------------------------------------
-- COMANDO: /sancion (Abre el panel HTML)
-- ----------------------------------------------------------------------------
addCommandHandler("sancion", function(player)
    if not isPlayerStaff(player) then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000No tienes permisos para usar este comando.", player, 255, 255, 255, true)
        return
    end

    triggerClientEvent(player, "comunitarias:openGUI", player)
end)

-- ----------------------------------------------------------------------------
-- COMANDO: /nosancion <ID o Nombre> (Quita la sanción y libera)
-- ----------------------------------------------------------------------------
addCommandHandler("nosancion", function(player, cmd, targetIdent)
    if not isPlayerStaff(player) then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000No tienes permisos para usar este comando.", player, 255, 255, 255, true)
        return
    end

    if not targetIdent or targetIdent == "" then
        outputChatBox(CONFIG.ChatPrefix .. "#FFFF00Uso correcto: /nosancion <ID o Nombre>", player, 255, 255, 255, true)
        return
    end

    local targetPlayer = findTargetPlayer(targetIdent)
    if not isElement(targetPlayer) then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000No se encontró ningún jugador con ID o Nombre '" .. tostring(targetIdent) .. "'.", player, 255, 255, 255, true)
        return
    end

    if not sanctionedPlayers[targetPlayer] and not getElementData(targetPlayer, "enComunitarias") then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000El jugador " .. getPlayerName(targetPlayer) .. " no se encuentra en comunitarias.", player, 255, 255, 255, true)
        return
    end

    local staffName = getPlayerName(player)
    local targetName = getPlayerName(targetPlayer)

    releasePlayer(targetPlayer, player, CONFIG.ChatPrefix .. "El staff #00BFFF" .. staffName .. " #FFFFFFte ha retirado la sanción de comunitarias.")
    outputChatBox(CONFIG.ChatPrefix .. "Le has retirado la sanción a #00FF00" .. targetName .. "#FFFFFF.", player, 255, 255, 255, true)
end)

-- ----------------------------------------------------------------------------
-- COMANDO: /testwebhook (Para que el staff pruebe el webhook directamente)
-- ----------------------------------------------------------------------------
addCommandHandler("testwebhook", function(player)
    if not isPlayerStaff(player) then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000No tienes permisos para usar este comando.", player, 255, 255, 255, true)
        return
    end

    outputChatBox(CONFIG.ChatPrefix .. "#FFFF00Enviando prueba a Discord...", player, 255, 255, 255, true)
    sendDiscordWebhook(player, 10, "Prueba de funcionamiento del webhook", player)
end)

-- ----------------------------------------------------------------------------
-- EVENTO: ASIGNAR DESDE EL PANEL HTML
-- ----------------------------------------------------------------------------
addEvent("comunitarias:assign", true)
addEventHandler("comunitarias:assign", root, function(targetIdent, amount, reason)
    local staff = client
    if not isPlayerStaff(staff) then
        outputChatBox(CONFIG.ChatPrefix .. "#FF0000No tienes permisos de Staff.", staff, 255, 255, 255, true)
        return
    end

    local targetPlayer = findTargetPlayer(targetIdent)
    if not isElement(targetPlayer) then
        triggerClientEvent(staff, "comunitarias:notify", staff, "No se encontró ningún jugador con ID o Nombre '" .. tostring(targetIdent) .. "'.")
        return
    end

    if sanctionedPlayers[targetPlayer] or getElementData(targetPlayer, "enComunitarias") then
        triggerClientEvent(staff, "comunitarias:notify", staff, "El jugador ya se encuentra en comunitarias actualmente.")
        return
    end

    amount = tonumber(amount) or 10
    if amount < 1 then
        triggerClientEvent(staff, "comunitarias:notify", staff, "La cantidad de comunitarias debe ser de al menos 1.")
        return
    end

    sanctionPlayer(targetPlayer, amount, reason, staff)
    outputChatBox(CONFIG.ChatPrefix .. "Has asignado exitosamente #FFD700" .. amount .. " #FFFFFFcomunitarias a #00FF00" .. getPlayerName(targetPlayer) .. "#FFFFFF.", staff, 255, 255, 255, true)
end)

-- ----------------------------------------------------------------------------
-- CONTROL DE RESPAWN SI MUERE EN COMUNITARIAS
-- ----------------------------------------------------------------------------
addEventHandler("onPlayerWasted", root, function()
    if sanctionedPlayers[source] or getElementData(source, "enComunitarias") then
        local player = source
        setTimer(function()
            if isElement(player) and (sanctionedPlayers[player] or getElementData(player, "enComunitarias")) then
                spawnPlayer(player, CONFIG.JailLocation.x, CONFIG.JailLocation.y, CONFIG.JailLocation.z, CONFIG.JailLocation.rot or 0, getElementModel(player), CONFIG.JailLocation.interior or 0, CONFIG.JailLocation.dimension or 5)
                setCameraTarget(player, player)
                spawnPlayerTask(player)
            end
        end, 2000, 1)
    end
end)

-- ----------------------------------------------------------------------------
-- CONTROL DE RECONEXIÓN Y GUARDADO
-- ----------------------------------------------------------------------------
addEventHandler("onPlayerLogin", root, function(_, account)
    if not account or isGuestAccount(account) then return end

    local remaining = getAccountData(account, "comunitarias.restantes")
    if remaining and tonumber(remaining) and tonumber(remaining) > 0 then
        local reason = getAccountData(account, "comunitarias.motivo") or "Incumplimiento de normas"
        local staff = getAccountData(account, "comunitarias.staff") or "Staff"
        local player = source
        setTimer(function()
            if isElement(player) then
                sanctionPlayer(player, tonumber(remaining), reason, staff)
            end
        end, 1500, 1)
    end
end)

addEventHandler("onPlayerQuit", root, function()
    if sanctionedPlayers[source] then
        cleanPlayerTaskElements(source)
        sanctionedPlayers[source] = nil
    end
end)

addEventHandler("onResourceStop", resourceRoot, function()
    for player, data in pairs(sanctionedPlayers) do
        cleanPlayerTaskElements(player)
        if isElement(player) then
            setElementFrozen(player, false)
            setPedAnimation(player, false)
        end
    end
    sanctionedPlayers = {}
end)

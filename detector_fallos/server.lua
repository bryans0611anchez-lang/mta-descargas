local archivoVivo = "reporte_en_vivo.txt"
local actualResource = nil
local spamCarZDetectado = false
local historial = {}

local function escribirVivo(texto)
    local linea = "[" .. os.date("%H:%M:%S") .. "] " .. texto
    table.insert(historial, linea)
    outputServerLog("[VIVO] " .. texto)

    local file = fileCreate(archivoVivo)
    if file then
        fileWrite(file, table.concat(historial, "\n") .. "\n")
        fileClose(file)
    end
end

addEventHandler("onElementDataChange", root, function(key, oldValue, newValue)
    if key == "CarZ" and client then
        spamCarZDetectado = true
        cancelEvent()
        setElementData(source, "CarZ", oldValue)
        if actualResource then
            escribirVivo("SPAM CarZ en: " .. getResourceName(actualResource))
        end
    end
end)

addEventHandler("onDebugMessage", root, function(message, level, file, line)
    if actualResource and (level == 1 or level == 2) then
        local nombreRes = getResourceName(actualResource)
        escribirVivo("ERROR [" .. nombreRes .. "] (nivel " .. tostring(level) .. "): " .. tostring(message) .. " (" .. tostring(file) .. ":" .. tostring(line) .. ")")
    end
end)

addCommandHandler("testear_vivo", function(player)
    if player and getElementType(player) == "player" then return end

    historial = {}
    spamCarZDetectado = false
    local thisRes = getThisResource()
    local todos = getResources()
    local cola = {}

    for _, res in ipairs(todos) do
        local nombre = getResourceName(res)
        if res ~= thisRes and nombre ~= "iniciador" then
            local estado = getResourceState(res)
            if estado == "loaded" or estado == "running" then
                table.insert(cola, res)
            end
        end
    end

    escribirVivo("Iniciando prueba en vivo de " .. #cola .. " resources...")

    local idx = 1
    setTimer(function()
        if idx > #cola then
            actualResource = nil
            escribirVivo("Fin de la prueba en vivo.")
            return
        end

        local res = cola[idx]
        local nombre = getResourceName(res)
        actualResource = res
        spamCarZDetectado = false

        escribirVivo("ARRANCANDO [" .. idx .. "/" .. #cola .. "]: " .. nombre)

        if getResourceState(res) == "running" then
            restartResource(res)
        else
            local ok = startResource(res)
            if not ok then
                escribirVivo("NO PUDO ARRANCAR: " .. nombre)
            end
        end

        setTimer(function()
            if spamCarZDetectado then
                escribirVivo("DETENIDO POR SPAM CarZ: " .. nombre)
                stopResource(res)
            end
        end, 1500, 1)

        idx = idx + 1
    end, 2500, #cola + 1)
end)
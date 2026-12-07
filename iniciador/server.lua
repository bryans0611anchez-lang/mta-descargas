local archivoLista = "lista_resources.txt"
local archivoLog = "arranque_log.txt"

local baseSeguros = {
    "logingemi",
    "freeroam",
    "admin",
    "Vrp_Hud2",
    "voice_proximidad",
    "{System]LimpiarChat",
}

local restoRoleplay = {
    "[2]Skin",
    "[7]Skin",
    "[9]Skin",
    "[10]Skin",
    "[11]Skin",
    "[12]Skin",
    "[13]Skin",
    "[14]Skin",
    "[16]Skin",
    "[17]Skin",
    "[18]Skin",
    "[19]Skin",
    "mods_panel",
    "headshot",
    "CERO_SALIR",
    "PISTA",
    "Staff",
    "GANGA",
    "LOGO",
    "hedit",
    "Antilag",
    "armas",
    "GUARDAR-PARTIDA",
    "sonidos_armas",
    "[SistemaMIRA]",
    "[20]Skin",
    "[21]Skin",
    "[22]Skin",
    "[23]Skin",
    "[24]Skin",
    "[25]Skin",
    "[26]Skin",
    "[27]Skin",
    "[29]Skin",
    "[30]Skin",
    "[31]SKin",
    "[32]Skin",
    "[34]Skin",
    "[35]Skin",
    "[36]Skin",
    "[37]Skin",
    "radar",
    "[remover]",
    "[SistemaSkinINICIAL]",
    "4_Accord17",
    "4_accord2020",
    "4_BugattiVEYRON",
    "4_crv2018",
    "4_lambo",
    "4_Lexus",
    "4_runner",
    "admin-superman",
    "Agencia",
    "Ambulancia-911",
    "Anuncio",
    "aviso-dinero",
    "Calle2",
    "CALVITO",
    "Corte",
    "cursor",
    "detector_fallos",
    "ekRR",
    "EMPIREHORSE",
    "f4",
    "ScriptConectDC",
    "Fps",
    "iniciador",
    "ID",
    "Lpr_Guardarpartida",
    "Lpr_joiqui",
    "Lrp_bot",
    "play22",
    "PositionJuandelinJuega",
    "raptor",
    "raptor1",
    "Ruedas1",
    "Ruedas2",
    "Ruedas3",
    "ServerChatCabeza",
    "Skin911H",
    "Skin911M",
    "SkinPmK",
    "SOCIAL",
    "spdn",
    "sssss",
    "uzi",
    "[PUM]ZonaSegura",
}

local resourceEnVentana = nil
local spamPorResource = {}
local secuenciaActiva = false

local function escribirLog(texto, reiniciarArchivo)
    local linea = "[" .. os.date("%Y-%m-%d %H:%M:%S") .. "] " .. texto .. "\n"
    outputServerLog("[INICIADOR] " .. texto)

    local f
    if reiniciarArchivo or not fileExists(archivoLog) then
        f = fileCreate(archivoLog)
    else
        f = fileOpen(archivoLog, false)
        if f then
            fileSetPos(f, fileGetSize(f))
        end
    end

    if f then
        fileWrite(f, linea)
        fileClose(f)
    end
end

local function construirListaCompleta()
    local thisName = getResourceName(getThisResource())
    local vistos = {}
    local final = {}

    for _, nombre in ipairs(baseSeguros) do
        if nombre ~= thisName and not vistos[nombre] then
            vistos[nombre] = true
            table.insert(final, nombre)
        end
    end

    for _, nombre in ipairs(restoRoleplay) do
        if nombre ~= thisName and not vistos[nombre] then
            vistos[nombre] = true
            table.insert(final, nombre)
        end
    end

    local f = fileCreate(archivoLista)
    if f then
        fileWrite(f, table.concat(final, "\n") .. "\n")
        fileClose(f)
    end

    return final
end

addEventHandler("onElementDataSync", root, function(key, oldValue, newValue)
    if key == "CarZ" and client then
        cancelEvent()
        local jugadorNombre = isElement(client) and getPlayerName(client) or "desconocido"
        local resNombre = resourceEnVentana and getResourceName(resourceEnVentana) or "ninguno_activo"

        if resourceEnVentana then
            spamPorResource[resNombre] = true
        end

        escribirLog("Bloqueado sync CarZ de cliente [" .. jugadorNombre .. "] (ventana actual: " .. resNombre .. ")")
    end
end)

local function arrancarSecuencia(cola)
    if secuenciaActiva then
        escribirLog("Ya hay una secuencia en ejecucion; se omite nueva llamada.")
        return
    end

    secuenciaActiva = true
    spamPorResource = {}
    resourceEnVentana = nil

    escribirLog("Iniciando secuencia de " .. #cola .. " resources...", true)

    local idx = 1
    setTimer(function()
        if idx > #cola then
            resourceEnVentana = nil
            secuenciaActiva = false
            escribirLog("Secuencia completa terminada.")
            return
        end

        local nombre = cola[idx]
        local res = getResourceFromName(nombre)

        if not res then
            escribirLog("NO EXISTE: " .. nombre)
            idx = idx + 1
            return
        end

        escribirLog("ARRANCANDO [" .. idx .. "/" .. #cola .. "]: " .. nombre)

        local estado = getResourceState(res)
        local iniciadoCorrectamente = false

        if estado == "running" then
            iniciadoCorrectamente = restartResource(res)
        elseif estado == "loaded" then
            iniciadoCorrectamente = startResource(res)
        else
            escribirLog("ESTADO NO INICIABLE (" .. tostring(estado) .. "): " .. nombre)
        end

        if iniciadoCorrectamente then
            resourceEnVentana = res
            spamPorResource[nombre] = false

            setTimer(function()
                if spamPorResource[nombre] then
                    escribirLog("DETENIENDO POR SPAM CarZ: " .. nombre)
                    stopResource(res)
                end
                if resourceEnVentana == res then
                    resourceEnVentana = nil
                end
            end, 800, 1)
        elseif estado == "running" or estado == "loaded" then
            escribirLog("FALLO AL INICIAR/REINICIAR: " .. nombre)
        end

        idx = idx + 1
    end, 250, #cola + 1)
end

addEventHandler("onResourceStart", resourceRoot, function()
    local cola = construirListaCompleta()
    arrancarSecuencia(cola)
end)

addCommandHandler("regenerar_lista", function(player)
    if player and getElementType(player) == "player" then return end
    local cola = construirListaCompleta()
    arrancarSecuencia(cola)
end)
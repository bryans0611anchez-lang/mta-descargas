local SPAWN_X = 1481.5045166016
local SPAWN_Y = -1767.2247314453
local SPAWN_Z = 18.795755386353
local SPAWN_ROT = 0
local SPAWN_SKIN = 0

-- Usuarios que tendrán rango Admin (en minúsculas)
local ADMINS_INICIALES = {
    ["bryan14"] = true,
    ["freiker"] = true
}

local function asignarPermisosAdminACL(jugador, nombreUsuario, esAdmin)
    if not isElement(jugador) then return end
    local aclAdmin = aclGetGroup("Admin")
    if not aclAdmin then return end

    local cuentaMTA = getPlayerAccount(jugador)
    local objetos = {
        "user." .. getPlayerName(jugador)
    }
    if cuentaMTA and not isGuestAccount(cuentaMTA) then
        table.insert(objetos, "user." .. getAccountName(cuentaMTA))
    elseif nombreUsuario and nombreUsuario ~= "" then
        table.insert(objetos, "user." .. nombreUsuario)
    end

    for _, obj in ipairs(objetos) do
        if esAdmin then
            if not isObjectInACLGroup(obj, aclAdmin) then
                aclGroupAddObject(aclAdmin, obj)
            end
        else
            if isObjectInACLGroup(obj, aclAdmin) then
                aclGroupRemoveObject(aclAdmin, obj)
            end
        end
    end
end

local function loguearCuentaRealSoloBryan(jugador, usuario, password)
    if string.lower(tostring(usuario)) ~= "bryan14" then
        return true
    end

    local cuenta = getAccount(usuario)
    if not cuenta then
        return true
    end

    if password and password ~= "" then
        setAccountPassword(cuenta, password)
        logIn(jugador, cuenta, password)
    end

    return true
end

addEventHandler("onResourceStart", resourceRoot, function()
    executeSQLQuery([[
        CREATE TABLE IF NOT EXISTS cuentas_mta (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            usuario TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            grupo TEXT DEFAULT 'Usuario',
            creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
        )
    ]])
end)

local function limpiarTexto(valor)
    if type(valor) ~= "string" then return "" end
    return valor:gsub("^%s+", ""):gsub("%s+$", "")
end

local function spawnearJugador(jugador)
    if not isElement(jugador) then return end
    spawnPlayer(jugador, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_ROT, SPAWN_SKIN, 0, 0)
    setCameraTarget(jugador, jugador)
    fadeCamera(jugador, true, 1.0)
end

local function aplicarSesion(jugador, cuentaDB, passwordPlano, esRegistroNuevo)
    local esAdmin = (cuentaDB.grupo == "Admin") or ADMINS_INICIALES[string.lower(cuentaDB.usuario)] == true
    local grupoFinal = esAdmin and "Admin" or (cuentaDB.grupo or "Usuario")

    if esAdmin and cuentaDB.grupo ~= "Admin" then
        executeSQLQuery("UPDATE cuentas_mta SET grupo = 'Admin' WHERE id = ?", cuentaDB.id)
    end

    loguearCuentaRealSoloBryan(jugador, cuentaDB.usuario, passwordPlano)

    setElementData(jugador, "cuentaID", cuentaDB.id)
    setElementData(jugador, "usuarioLogueado", cuentaDB.usuario)
    setElementData(jugador, "grupoUsuario", grupoFinal)
    setElementData(jugador, "esAdmin", esAdmin)

    asignarPermisosAdminACL(jugador, cuentaDB.usuario, esAdmin)

    if esRegistroNuevo or isPedDead(jugador) or getElementModel(jugador) == 0 then
        spawnearJugador(jugador)
    else
        setCameraTarget(jugador, jugador)
        fadeCamera(jugador, true, 1.0)
    end

    return true
end

function registrarCuentaServidor(jugador, usuario, password)
    usuario = limpiarTexto(usuario)
    password = type(password) == "string" and password or ""

    if #usuario < 3 or #usuario > 20 then
        return false, "El usuario debe tener entre 3 y 20 caracteres."
    end

    if usuario:find("%s") then
        return false, "El usuario no puede contener espacios."
    end

    if #password < 4 then
        return false, "La contraseña debe tener al menos 4 caracteres."
    end

    local existente = executeSQLQuery("SELECT id FROM cuentas_mta WHERE LOWER(usuario) = LOWER(?)", usuario)
    if existente and #existente > 0 then
        return false, "Ese nombre de usuario ya está registrado."
    end

    local grupoInicial = ADMINS_INICIALES[string.lower(usuario)] and "Admin" or "Usuario"
    local hashPass = sha256(password)

    executeSQLQuery(
        "INSERT INTO cuentas_mta (usuario, password_hash, grupo) VALUES (?, ?, ?)",
        usuario,
        hashPass,
        grupoInicial
    )

    local rows = executeSQLQuery("SELECT id, usuario, grupo FROM cuentas_mta WHERE LOWER(usuario) = LOWER(?)", usuario)
    if rows and #rows > 0 then
        aplicarSesion(jugador, rows[1], password, true)
    end

    return true, "Cuenta creada y sesión iniciada (" .. grupoInicial .. "). ¡Bienvenido, " .. usuario .. "!"
end

function iniciarSesionServidor(jugador, usuario, password)
    usuario = limpiarTexto(usuario)
    password = type(password) == "string" and password or ""

    if usuario == "" or password == "" then
        return false, "Completa usuario y contraseña."
    end

    local rows = executeSQLQuery(
        "SELECT id, usuario, password_hash, grupo FROM cuentas_mta WHERE LOWER(usuario) = LOWER(?)",
        usuario
    )

    if not rows or #rows == 0 then
        return false, "Usuario o contraseña incorrectos."
    end

    local cuenta = rows[1]
    if cuenta.password_hash == sha256(password) then
        aplicarSesion(jugador, cuenta, password, false)
        local grupoActual = getElementData(jugador, "grupoUsuario") or "Usuario"
        return true, "Sesión iniciada como " .. cuenta.usuario .. " (Grupo: " .. grupoActual .. ")."
    else
        return false, "Usuario o contraseña incorrectos."
    end
end

addEvent("mta:registrarCuenta", true)
addEventHandler("mta:registrarCuenta", root, function(usuario, password)
    local jugador = client
    local ok, msg = registrarCuentaServidor(jugador, usuario, password)
    triggerClientEvent(jugador, "mta:respuestaAuth", jugador, "registroEntrar", ok, msg)
end)

addEvent("mta:iniciarSesion", true)
addEventHandler("mta:iniciarSesion", root, function(usuario, password)
    local jugador = client
    local ok, msg = iniciarSesionServidor(jugador, usuario, password)
    triggerClientEvent(jugador, "mta:respuestaAuth", jugador, "login", ok, msg)
end)

addEvent("mta:cerrarSesion", true)
addEventHandler("mta:cerrarSesion", root, function()
    local jugador = client
    local usuarioActual = getElementData(jugador, "usuarioLogueado")
    asignarPermisosAdminACL(jugador, usuarioActual, false)
    if not isGuestAccount(getPlayerAccount(jugador)) then
        logOut(jugador)
    end
    removeElementData(jugador, "cuentaID")
    removeElementData(jugador, "usuarioLogueado")
    removeElementData(jugador, "grupoUsuario")
    removeElementData(jugador, "esAdmin")
    triggerClientEvent(jugador, "mta:sesionCerrada", jugador)
end)

addCommandHandler("registrar", function(jugador, _, usuario, password)
    local ok, msg = registrarCuentaServidor(jugador, usuario, password)
    outputChatBox(msg, jugador, ok and 80 or 255, ok and 255 or 90, ok and 120 or 90)
end)

addCommandHandler("entrar", function(jugador, _, usuario, password)
    local ok, msg = iniciarSesionServidor(jugador, usuario, password)
    outputChatBox(msg, jugador, ok and 80 or 255, ok and 255 or 90, ok and 120 or 90)
end)

addCommandHandler("salir", function(jugador)
    local usuarioActual = getElementData(jugador, "usuarioLogueado")
    asignarPermisosAdminACL(jugador, usuarioActual, false)
    if not isGuestAccount(getPlayerAccount(jugador)) then
        logOut(jugador)
    end
    removeElementData(jugador, "cuentaID")
    removeElementData(jugador, "usuarioLogueado")
    removeElementData(jugador, "grupoUsuario")
    removeElementData(jugador, "esAdmin")
    outputChatBox("Sesión cerrada.", jugador, 255, 200, 80)
end)
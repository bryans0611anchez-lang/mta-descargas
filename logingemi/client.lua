local ventanaAuth = nil
local tabPanel = nil
local editLoginUser, editLoginPass, chkRecordarDatos, lblLoginMsg = nil, nil, nil, nil
local editRegUser, editRegPass, editRegPass2, lblRegMsg = nil, nil, nil, nil

local ultimoIntentoUser = ""
local ultimoIntentoPass = ""
local ultimoRecordar = true

local function cargarDatosRecordados()
    local xml = xmlLoadFile("@recordar_auth.xml")
    if not xml then
        return "", "", true
    end

    local usuario = xmlNodeGetAttribute(xml, "usuario") or ""
    local password = xmlNodeGetAttribute(xml, "password") or ""
    local recordarAttr = xmlNodeGetAttribute(xml, "recordar")
    xmlUnloadFile(xml)

    local recordar = (recordarAttr == nil) or (recordarAttr == "true")
    if not recordar then
        return "", "", false
    end

    return usuario, password, true
end

local function guardarDatosRecordados(usuario, password, recordar)
    if not recordar then
        if fileExists("@recordar_auth.xml") then
            fileDelete("@recordar_auth.xml")
        end
        return
    end

    local xml = xmlLoadFile("@recordar_auth.xml")
    if not xml then
        xml = xmlCreateFile("@recordar_auth.xml", "auth")
    end
    if not xml then return end

    xmlNodeSetAttribute(xml, "usuario", tostring(usuario or ""))
    xmlNodeSetAttribute(xml, "password", tostring(password or ""))
    xmlNodeSetAttribute(xml, "recordar", "true")
    xmlSaveFile(xml)
    xmlUnloadFile(xml)
end

function abrirPanelAuth()
    if isElement(ventanaAuth) then
        destroyElement(ventanaAuth)
        ventanaAuth = nil
    end

    local guardUser, guardPass, guardRecordar = cargarDatosRecordados()

    local sx, sy = guiGetScreenSize()
    local w, h = 380, 315
    ventanaAuth = guiCreateWindow((sx - w) / 2, (sy - h) / 2, w, h, "Acceso al Servidor - PUM PAM", false)
    guiWindowSetSizable(ventanaAuth, false)
    guiSetAlpha(ventanaAuth, 1)
    guiBringToFront(ventanaAuth)

    tabPanel = guiCreateTabPanel(12, 26, w - 24, h - 38, false, ventanaAuth)

    -- Pestaña ENTRAR
    local tabLogin = guiCreateTab("Entrar", tabPanel)
    guiCreateLabel(16, 14, 300, 18, "Usuario:", false, tabLogin)
    editLoginUser = guiCreateEdit(16, 34, 310, 28, guardUser, false, tabLogin)

    guiCreateLabel(16, 68, 300, 18, "Contraseña:", false, tabLogin)
    editLoginPass = guiCreateEdit(16, 88, 310, 28, guardPass, false, tabLogin)
    guiEditSetMasked(editLoginPass, true)

    chkRecordarDatos = guiCreateCheckBox(16, 122, 310, 22, "Recordar mis datos", guardRecordar, false, tabLogin)

    local btnEntrar = guiCreateButton(16, 150, 310, 34, "Iniciar sesión", false, tabLogin)
    lblLoginMsg = guiCreateLabel(16, 190, 310, 38, "", false, tabLogin)
    guiLabelSetHorizontalAlign(lblLoginMsg, "center", true)

    -- Pestaña REGISTRAR
    local tabReg = guiCreateTab("Registrarse", tabPanel)
    guiCreateLabel(16, 10, 300, 16, "Nuevo usuario (3-20 caracteres, sin espacios):", false, tabReg)
    editRegUser = guiCreateEdit(16, 28, 310, 26, "", false, tabReg)

    guiCreateLabel(16, 60, 300, 16, "Contraseña (mín. 4 caracteres):", false, tabReg)
    editRegPass = guiCreateEdit(16, 78, 310, 26, "", false, tabReg)
    guiEditSetMasked(editRegPass, true)

    guiCreateLabel(16, 110, 300, 16, "Repetir contraseña:", false, tabReg)
    editRegPass2 = guiCreateEdit(16, 128, 310, 26, "", false, tabReg)
    guiEditSetMasked(editRegPass2, true)

    local btnRegistrar = guiCreateButton(16, 162, 310, 30, "Crear cuenta", false, tabReg)
    lblRegMsg = guiCreateLabel(16, 196, 310, 28, "", false, tabReg)
    guiLabelSetHorizontalAlign(lblRegMsg, "center", true)

    showCursor(true, true)
    guiSetInputEnabled(true)

    addEventHandler("onClientGUIClick", btnEntrar, function()
        local u = guiGetText(editLoginUser)
        local p = guiGetText(editLoginPass)
        local recordar = isElement(chkRecordarDatos) and guiCheckBoxGetSelected(chkRecordarDatos) or false

        ultimoIntentoUser = u
        ultimoIntentoPass = p
        ultimoRecordar = recordar

        triggerServerEvent("mta:iniciarSesion", localPlayer, u, p)
    end, false)

    addEventHandler("onClientGUIClick", btnRegistrar, function()
        local u = guiGetText(editRegUser)
        local p1 = guiGetText(editRegPass)
        local p2 = guiGetText(editRegPass2)

        if p1 ~= p2 then
            guiLabelSetColor(lblRegMsg, 255, 90, 90)
            guiSetText(lblRegMsg, "Las contraseñas no coinciden.")
            return
        end

        triggerServerEvent("mta:registrarCuenta", localPlayer, u, p1)
    end, false)
end

function cerrarPanelAuth()
    if isElement(ventanaAuth) then
        destroyElement(ventanaAuth)
        ventanaAuth = nil
    end
    showCursor(false)
    guiSetInputEnabled(false)
end

addEvent("mta:respuestaAuth", true)
addEventHandler("mta:respuestaAuth", root, function(modo, ok, mensaje)
    if modo == "login" or modo == "registroEntrar" then
        if ok then
            if modo == "login" then
                guardarDatosRecordados(ultimoIntentoUser, ultimoIntentoPass, ultimoRecordar)
            end
            cerrarPanelAuth()
            outputChatBox(mensaje, 80, 255, 120)
        elseif modo == "login" and isElement(lblLoginMsg) then
            guiLabelSetColor(lblLoginMsg, 255, 90, 90)
            guiSetText(lblLoginMsg, mensaje)
        elseif modo == "registroEntrar" and isElement(lblRegMsg) then
            guiLabelSetColor(lblRegMsg, 255, 90, 90)
            guiSetText(lblRegMsg, mensaje)
        end
    elseif modo == "registro" and isElement(lblRegMsg) then
        if ok then
            guiLabelSetColor(lblRegMsg, 80, 255, 120)
            guiSetText(lblRegMsg, mensaje)
            guiSetText(editRegUser, "")
            guiSetText(editRegPass, "")
            guiSetText(editRegPass2, "")
        else
            guiLabelSetColor(lblRegMsg, 255, 90, 90)
            guiSetText(lblRegMsg, mensaje)
        end
    end
end)

addEvent("mta:sesionCerrada", true)
addEventHandler("mta:sesionCerrada", root, function()
    abrirPanelAuth()
end)

addCommandHandler("reabrirlogin", function()
    abrirPanelAuth()
end)

addEventHandler("onClientResourceStart", resourceRoot, function()
    if not getElementData(localPlayer, "usuarioLogueado") then
        setTimer(abrirPanelAuth, 300, 1)
    end
end)
------------------------------------------------
-- ACL
------------------------------------------------

function isInACL(player)
    local acc = getPlayerAccount(player)

    if acc and not isGuestAccount(acc) then
        return isObjectInACLGroup("user." .. getAccountName(acc), aclGetGroup("Mansion"))
    end

    return false
end

------------------------------------------------
-- CONFIG
------------------------------------------------

local puertas = {
    {
        cerrada = {850.5,-267.2998046875,36.299999237061},
        abierta = {850.5,-267.2998046875,39.299999237061},
    },
}

------------------------------------------------
-- CREAR PUERTAS
------------------------------------------------

for i,v in ipairs(puertas) do

    v.objeto = createObject(
        2634,
        v.cerrada[1],
        v.cerrada[2],
        v.cerrada[3],
        0,0,90
    )

    v.estado = false
end

------------------------------------------------
-- EVENTO
------------------------------------------------

addEvent("abrirPuertaMansion", true)
addEventHandler("abrirPuertaMansion", root,

function(id)

    local puerta = puertas[id]

    if not puerta then return end

    if not isInACL(client) then
        outputChatBox("No tienes permiso.", client, 255,0,0)
        return
    end

    local px,py,pz = getElementPosition(client)

    if getDistanceBetweenPoints3D(
        px,py,pz,
        puerta.cerrada[1],
        puerta.cerrada[2],
        puerta.cerrada[3]
    ) > 6 then
        return
    end

    if puerta.estado then

        moveObject(
            puerta.objeto,
            1200,
            puerta.cerrada[1],
            puerta.cerrada[2],
            puerta.cerrada[3]
        )

        puerta.estado = false

    else

        moveObject(
            puerta.objeto,
            1200,
            puerta.abierta[1],
            puerta.abierta[2],
            puerta.abierta[3]
        )

        puerta.estado = true

    end

end)
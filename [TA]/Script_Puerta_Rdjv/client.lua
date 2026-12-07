local puertas = {
    {850.5,-267.2998046875,36.299999237061},
}

local mostrando = false

setTimer(function()

    local px,py,pz = getElementPosition(localPlayer)
    local cerca = false

    for _,v in ipairs(puertas) do

        if getDistanceBetweenPoints3D(px,py,pz,v[1],v[2],v[3]) <= 6 then
            cerca = true
            break
        end

    end

    if cerca then

        if not mostrando then
            outputChatBox("#0063f8Presiona la tecla #FFFF00K #0063f8para abrir o cerrar la puerta.",255,255,255,true)
            mostrando = true
        end

    else

        mostrando = false

    end

end,500,0)

bindKey("k","down",

function()

    local px,py,pz = getElementPosition(localPlayer)

    for i,v in ipairs(puertas) do

        if getDistanceBetweenPoints3D(px,py,pz,v[1],v[2],v[3]) <= 6 then
            triggerServerEvent("abrirPuertaMansion",localPlayer,i)
            break
        end

    end

end)
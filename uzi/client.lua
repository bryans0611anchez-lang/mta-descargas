local MODELO_UZI = 352
local ARMA_UZI = 28
local sonidoUziRuta = "disparo.mp3"

addEventHandler("onClientResourceStart", resourceRoot, function()
    local txd = engineLoadTXD("micro_uzi.txd")
    if txd then
        engineImportTXD(txd, MODELO_UZI)
    end

    local dff = engineLoadDFF("micro_uzi.dff")
    if dff then
        engineReplaceModel(dff, MODELO_UZI)
    end
end)

addEventHandler("onClientPlayerWeaponFire", root, function(weapon)
    if not isElement(source) then return end
    if weapon ~= ARMA_UZI then return end

    local x, y, z = getElementPosition(source)
    local sonido = playSound3D(sonidoUziRuta, x, y, z, false)

    if sonido then
        setElementDimension(sonido, getElementDimension(source))
        setElementInterior(sonido, getElementInterior(source))
        setSoundMaxDistance(sonido, 85)
        setSoundVolume(sonido, 0.8)
    end
end)
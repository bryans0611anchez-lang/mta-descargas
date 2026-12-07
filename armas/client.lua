-- Tabla con los modelos de armas de GTA SA y los nombres base de tus archivos .txd / .dff
local armas = {
    { model = 355, file = "ak47" },         -- AK-47
    { model = 336, file = "bat" },          -- Bate de béisbol
    { model = 331, file = "brassknuckle" }, -- Manopla / Puño americano
    { model = 367, file = "camera" },       -- Cámara
    { model = 341, file = "chnsaw" },       -- Motosierra
    { model = 349, file = "chromegun" },    -- Escopeta cromada
    { model = 346, file = "colt45" },       -- Pistola (Colt 45)
    { model = 357, file = "cuntgun" },      -- Rifle de caza
    { model = 348, file = "desert_eagle" }, -- Desert Eagle
    { model = 335, file = "knifecur" },     -- Cuchillo
    { model = 356, file = "m4" },           -- M4
    { model = 353, file = "mp5lng" },       -- MP5
    { model = 350, file = "sawnoff" },      -- Escopeta recortada
    { model = 351, file = "shotgspa" },     -- Escopeta de combate (SPAS-12)
    { model = 358, file = "sniper" },       -- Rifle de francotirador
    { model = 372, file = "tec9" }          -- Tec-9
}

function cargarArmas()
    for _, arma in ipairs(armas) do
        local txdPath = arma.file .. ".txd"
        local dffPath = arma.file .. ".dff"

        if fileExists(txdPath) then
            local txd = engineLoadTXD(txdPath)
            if txd then
                engineImportTXD(txd, arma.model)
            end
        end

        if fileExists(dffPath) then
            local dff = engineLoadDFF(dffPath, 0)
            if dff then
                engineReplaceModel(dff, arma.model)
            end
        end
    end
end

addEventHandler("onClientResourceStart", resourceRoot, cargarArmas)
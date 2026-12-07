local NANDOCRYPT_EXT = ".nandocrypt"

-- Configuración extendida de modelos con soporte NandoCrypt y propiedades
local modelsToReplace = {
    {
        modelID = 13213,
        dffFile = "mods/piso.dff.nandocrypt",
        txdFile = "mods/texturas.txd", -- opcional si tienes TXD
        colFile = "mods/piso.col.nandocrypt", -- opcional si tienes COL
        alphaTransparency = false,
        filteringEnabled = true,
        lodDistance = 900, -- opcional
    },
    {
        modelID = 9590,
        dffFile = "mods/casa.dff.nandocrypt",
        txdFile = "mods/texturas.txd", -- opcional si tienes TXD
        colFile = "mods/casa.col.nandocrypt", -- opcional si tienes COL
        alphaTransparency = true,
        filteringEnabled = true,
        lodDistance = 900, -- opcional
    },
    {
        modelID = 9819,
        dffFile = "mods/stair.dff.nandocrypt",
        txdFile = "mods/texturas.txd", -- opcional si tienes TXD
        colFile = "mods/stair.col.nandocrypt", -- opcional si tienes COL
        alphaTransparency = false,
        filteringEnabled = true,
        lodDistance = 900, -- opcional
    },
    -- Agrega más modelos aquí
}

local function isEncrypted(filePath)
    return filePath and filePath:sub(-#NANDOCRYPT_EXT) == NANDOCRYPT_EXT
end

local function applyMod(data, theType, modelID, options)
    if theType == "txd" then
        local txd = engineLoadTXD(data, options and options.filteringEnabled)
        if txd then
            return engineImportTXD(txd, modelID)
        end
    elseif theType == "dff" then
        local dff = engineLoadDFF(data)
        if dff then
            return engineReplaceModel(dff, modelID, options and options.alphaTransparency)
        end
    elseif theType == "col" then
        local col = engineLoadCOL(data)
        if col then
            return engineReplaceCOL(col, modelID)
        end
    end
end

local function loadModFile(theType, path, modelID, options)
    if not path then return end

    if isEncrypted(path) then
        if not ncDecrypt(path, function(data)
            applyMod(data, theType, modelID, options)
        end) then
            outputDebugString("Decryption of '"..path.."' failed", 1)
        end
    else
        applyMod(path, theType, modelID, options)
    end
end

local function replaceAllModels()
    for _, modelData in ipairs(modelsToReplace) do
        local modelID = modelData.modelID
        if not modelID then
            outputDebugString("Missing modelID", 1)
        else
            loadModFile("col", modelData.colFile, modelID)
            loadModFile("txd", modelData.txdFile, modelID, {filteringEnabled = modelData.filteringEnabled})
            loadModFile("dff", modelData.dffFile, modelID, {alphaTransparency = modelData.alphaTransparency})
        end
    end
end

local function applyLodDistances()
    for _, modelData in ipairs(modelsToReplace) do
        if modelData.lodDistance and type(modelData.lodDistance) == "number" then
            engineSetModelLODDistance(modelData.modelID, modelData.lodDistance)
        end
    end
end

addEventHandler("onClientResourceStart", resourceRoot, function()
    if type(ncDecrypt) ~= "function" then
        outputDebugString("Nando Decrypt clientside function not loaded", 0, 255, 0, 0)
        return
    end

    applyLodDistances()
    replaceAllModels()
end)

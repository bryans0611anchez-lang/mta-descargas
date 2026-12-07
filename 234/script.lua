-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart', resourceRoot, function()
    local txd = engineLoadTXD('234.txd')
    if txd then engineImportTXD(txd, 234) end

    local dff = engineLoadDFF('234.dff', 234)
    if dff then engineReplaceModel(dff, 234) end
end)
local skins = {255, 256}

addEventHandler("onClientResourceStart", resourceRoot, function()
    for _, id in ipairs(skins) do
        local txd = engineLoadTXD(id .. ".txd")
        if txd then engineImportTXD(txd, id) end

        local dff = engineLoadDFF(id .. ".dff", id)
        if dff then engineReplaceModel(dff, id) end
    end
end)

addCommandHandler("255", function()
    setElementModel(localPlayer, 255)
    outputChatBox("Skin 255 equipada.", 80, 255, 120)
end)

addCommandHandler("256", function()
    setElementModel(localPlayer, 256)
    outputChatBox("Skin 256 equipada.", 80, 255, 120)
end)
addCommandHandler("234", function(player)
    local cuenta = getPlayerAccount(player)
    local grupoStaff = aclGetGroup("Staff")
    if isGuestAccount(cuenta) or not grupoStaff or not isObjectInACLGroup("user." .. getAccountName(cuenta), grupoStaff) then
        outputChatBox("Solo el Staff puede ponérsela.", player, 255, 0, 0)
        return
    end

    setElementModel(player, 234)
end)
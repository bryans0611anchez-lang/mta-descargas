local application = {
    id = "1123045932905267211", -- Application ID
    state = "Jugadores",
    max_slots = tonumber(getServerConfigSetting("maxplayers")),
    logo = "https://imgur.com/Lr8P77o",
    logo_name = "La Republica Rp",
    details = "Semi Rol", -- Dejamos detalles en blanco por ahora
    
    buttons = {
        [1] = {
            use = true,
            name = "Discord",
            link = "https://discord.gg/Xba55PE6y5"
        },

        [2] = {
            use = true,
            name = "Unirme ",
            link = "mtasa://172.96.140.62:9816"
        }
    }
};

addEventHandler("onPlayerLogin", root,
    function()
        local name = getPlayerName(source)
        local Identificacion = getElementData(source, "ID") or "N/A"
          
        application.details = " "..name.." |: "..Identificacion..""
        
        triggerClientEvent(source, "addPlayerRichPresence", source, application);
    end
);

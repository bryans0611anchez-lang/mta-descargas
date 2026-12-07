local ALLOWED_IP = "181.36.191.14" -- IP PERMITIDA

function checkServerIPForClients()
    fetchRemote("http://api.ipify.org/", function(response, errorCode)
        local allow = (errorCode == 0 and response == ALLOWED_IP)
        -- Enviamos a todos los clientes si está permitido
        triggerClientEvent(root, "DileronServerValidationResult", resourceRoot, allow)
    end)
end

addEventHandler("onResourceStart", resourceRoot, function()
    checkServerIPForClients()
end)


 -- recordar poner el nombre de dicho modelo ( EJEMPLO )
 --triggerClientEvent(root, "( Diler ) ARLADO DE onServerValidationResult", resourceRoot, allow)

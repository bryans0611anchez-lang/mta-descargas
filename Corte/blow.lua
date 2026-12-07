-- SparroW MTA : https://sparrow-mta.blogspot.com
-- Facebook : https://www.facebook.com/sparrowgta/
-- İyi oyunlar...

local komutlar = {"turbo", "corte"} -- komut

-- Activar corte automáticamente al entrar como conductor
addEventHandler("onPlayerVehicleEnter", root, function(veh, seat)
	if seat == 0 and isElement(veh) then
		local data = getElementData(veh, "vehicle:upgrades") or {}
		if not data.als then
			setElementData(veh, "vehicle:upgrades", {turbo = data.turbo, als = true})
			outputChatBox("El sistema de corte se activó automáticamente.", source, 0, 255, 0, true)
		end
	end
end)

addEventHandler("onPlayerCommand", root, function(komut)
	if komut == komutlar[1] or komut == komutlar[2] then
		local veh = getPedOccupiedVehicle(source)
		if veh then
			local seat = getPedOccupiedVehicleSeat(source)
			if seat == 0 then
				local data = getElementData(veh, "vehicle:upgrades") or {}
				if komut == komutlar[1] then
					setElementData(veh, "vehicle:upgrades", {turbo = not data.turbo, als = data.als})
					if data.turbo then
						outputChatBox("Se ha eliminado el turbo de su vehiculo.", source, 255, 0, 0, true)
					else
						outputChatBox("Le pusiste turbo a tu vehiculo", source, 0, 255, 0, true)
					end
				else
					setElementData(veh, "vehicle:upgrades", {turbo = data.turbo, als = not data.als})
					if data.als then
						outputChatBox("Se elimino el corte de tu vehículo.", source, 255, 0, 0, true)
					else
						outputChatBox("Agregaste sistema de corte a tu vehículo.", source, 0, 255, 0, true)
					end
				end
			else
				outputChatBox("Debes ser el conductor del vehículo.", source, 255, 0, 0, true)
			end
		end
	end
end)
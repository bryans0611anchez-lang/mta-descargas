local TAG_TEXTO = "[DUEÑO]"
local DISTANCIA_MAX = 60

addEventHandler("onClientRender", root, function()
	local cx, cy, cz = getCameraMatrix()

	for _, player in ipairs(getElementsByType("player")) do
		if isElementStreamedIn(player) and not isPedDead(player) then
			local mostrarTag = getElementData(player, "esAdmin") == true or getElementData(player, "tagDueno") == true
			if mostrarTag then
				local px, py, pz = getElementPosition(player)
				local dist = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

				if dist <= DISTANCIA_MAX then
					local sx, sy = getScreenFromWorldPosition(px, py, pz + 1.35)
					if sx and sy then
						local escala = math.max(0.85, 1.5 - (dist / DISTANCIA_MAX))
						dxDrawText(
							TAG_TEXTO,
							sx + 1, sy + 1,
							sx + 1, sy + 1,
							tocolor(0, 0, 0, 230),
							escala,
							"default-bold",
							"center",
							"center"
						)
						dxDrawText(
							TAG_TEXTO,
							sx, sy,
							sx, sy,
							tocolor(255, 200, 40, 255),
							escala,
							"default-bold",
							"center",
							"center"
						)
					end
				end
			end
		end
	end
end)
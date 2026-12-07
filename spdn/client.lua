local TAG_TEXTO = "[DUEÑO]"
local DISTANCIA_MAX = 25

-- Fuentes bonitas en MTA:SA: "pricedown" (estilo GTA), "bankgothic", "diploma" o "beckett"
local FUENTE_TAG = "pricedown"

local function dibujarTextoConBorde(texto, x, y, escala, fuente, colorTexto, colorBorde)
	local grosor = math.max(1, math.floor(escala * 1.4))

	-- Borde en las 8 direcciones para que se lea claro sobre cualquier cielo o suelo
	for ox = -grosor, grosor, grosor do
		for oy = -grosor, grosor, grosor do
			if ox ~= 0 or oy ~= 0 then
				dxDrawText(texto, x + ox, y + oy, x + ox, y + oy, colorBorde, escala, fuente, "center", "center")
			end
		end
	end

	-- Texto principal encima
	dxDrawText(texto, x, y, x, y, colorTexto, escala, fuente, "center", "center")
end

addEventHandler("onClientRender", root, function()
	local cx, cy, cz = getCameraMatrix()

	for _, player in ipairs(getElementsByType("player")) do
		if isElementStreamedIn(player) and not isPedDead(player) then
			local mostrarTag = getElementData(player, "esAdmin") == true or getElementData(player, "tagDueno") == true
			if mostrarTag then
				local px, py, pz = getElementPosition(player)
				local dist = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

				if dist <= DISTANCIA_MAX and isLineOfSightClear(cx, cy, cz, px, py, pz + 1.3, true, false, false, true, false) then
					local sx, sy = getScreenFromWorldPosition(px, py, pz + 1.35)
					if sx and sy then
						local escala = math.max(0.75, 1.35 - (dist / DISTANCIA_MAX) * 0.5)
						dibujarTextoConBorde(
							TAG_TEXTO,
							sx,
							sy,
							escala,
							FUENTE_TAG,
							tocolor(255, 210, 45, 255),
							tocolor(10, 10, 10, 235)
						)
					end
				end
			end
		end
	end
end)

addCommandHandler("testtag", function()
	local adminVal = getElementData(localPlayer, "esAdmin")
	local duenoVal = getElementData(localPlayer, "tagDueno")
	outputChatBox("esAdmin: " .. tostring(adminVal) .. " | tagDueno: " .. tostring(duenoVal), 255, 215, 0)
end)
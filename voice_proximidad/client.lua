local DISTANCIA_MAX = 15.0
local RADIO_ANILLO = 1.25
local VOLUMEN_MAX = 2.5
local CURVA_SUAVE = 0.5

local COLOR_ANILLO_VERDE = tocolor(0, 255, 70, 235)
local COLOR_BORDE_VERDE = tocolor(0, 255, 90, 255)
local COLOR_TEXTO_VERDE = tocolor(140, 255, 160, 255)
local COLOR_SOMBRA = tocolor(0, 0, 0, 235)

local jugadoresHablando = {}
local texAnillo = fileExists("ring.png") and dxCreateTexture("ring.png", "argb", true, "clamp") or nil
local texMic = fileExists("mic.png") and dxCreateTexture("mic.png", "argb", true, "clamp") or nil

local SEGMENTOS = 36
local ANGULOS = {}
for i = 0, SEGMENTOS do
	local ang = (i / SEGMENTOS) * math.pi * 2
	ANGULOS[i] = { math.cos(ang), math.sin(ang) }
end

addEventHandler("onClientPlayerVoiceStart", root, function()
	if isElement(source) then
		jugadoresHablando[source] = true
	end
end)

addEventHandler("onClientPlayerVoiceStop", root, function()
	jugadoresHablando[source] = nil
end)

addEventHandler("onClientPlayerQuit", root, function()
	jugadoresHablando[source] = nil
end)

addEventHandler("onClientPreRender", root, function()
	if not isElement(localPlayer) then return end

	local lx, ly, lz = getElementPosition(localPlayer)
	local lDim = getElementDimension(localPlayer)
	local lInt = getElementInterior(localPlayer)

	for _, player in ipairs(getElementsByType("player")) do
		if player ~= localPlayer then
			if getElementDimension(player) == lDim and getElementInterior(player) == lInt then
				local px, py, pz = getElementPosition(player)
				local dist = getDistanceBetweenPoints3D(lx, ly, lz, px, py, pz)
				if dist <= DISTANCIA_MAX then
					local lineal = math.max(0, 1 - (dist / DISTANCIA_MAX))
					local factor = math.pow(lineal, CURVA_SUAVE) * VOLUMEN_MAX
					setSoundVolume(player, factor)
				else
					setSoundVolume(player, 0)
				end
			else
				setSoundVolume(player, 0)
			end
		end
	end
end)

local function obtenerAlturaSuelo(player, px, py, pz)
	local hit, _, _, gz = processLineOfSight(
		px, py, pz + 0.5,
		px, py, pz - 5.0,
		true, true, false, true, false, false, false, false, player
	)
	if hit and gz then
		return gz + 0.08
	end
	return pz - 0.92
end

local function dibujarAnilloVerde(x, y, z, radio)
	if texAnillo then
		dxDrawMaterialLine3D(
			x, y - radio, z,
			x, y + radio, z,
			texAnillo,
			radio * 2,
			COLOR_ANILLO_VERDE,
			x, y, z + 1
		)
	end

	local puntos = {}
	for i = 0, SEGMENTOS do
		local dir = ANGULOS[i]
		local wx = x + dir[1] * radio
		local wy = y + dir[2] * radio
		local sx, sy = getScreenFromWorldPosition(wx, wy, z, 0, false)
		if sx and sy then
			puntos[i] = { sx, sy }
		end
	end

	for i = 1, SEGMENTOS do
		local p1 = puntos[i - 1]
		local p2 = puntos[i]
		if p1 and p2 then
			dxDrawLine(p1[1], p1[2], p2[1], p2[2], COLOR_BORDE_VERDE, 5)
		end
	end
end

local function dibujarTextoSombra(texto, x, y, escala, fuente, color)
	dxDrawText(texto, x - 1, y - 1, x - 1, y - 1, COLOR_SOMBRA, escala, fuente, "center", "center")
	dxDrawText(texto, x + 1, y - 1, x + 1, y - 1, COLOR_SOMBRA, escala, fuente, "center", "center")
	dxDrawText(texto, x - 1, y + 1, x - 1, y + 1, COLOR_SOMBRA, escala, fuente, "center", "center")
	dxDrawText(texto, x + 1, y + 1, x + 1, y + 1, COLOR_SOMBRA, escala, fuente, "center", "center")
	dxDrawText(texto, x, y, x, y, color, escala, fuente, "center", "center")
end

addEventHandler("onClientRender", root, function()
	if not isElement(localPlayer) then return end

	local cx, cy, cz = getCameraMatrix()
	local lDim = getElementDimension(localPlayer)
	local lInt = getElementInterior(localPlayer)

	for player, hablando in pairs(jugadoresHablando) do
		if hablando and isElement(player) and getElementType(player) == "player" then
			if getElementDimension(player) == lDim and getElementInterior(player) == lInt
				and isElementStreamedIn(player) and not isPedDead(player) then

				local px, py, pz = getElementPosition(player)
				local dist = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

				if dist <= DISTANCIA_MAX then
					local pisoZ = obtenerAlturaSuelo(player, px, py, pz)
					dibujarAnilloVerde(px, py, pisoZ, RADIO_ANILLO)

					local headX, headY, headZ = getPedBonePosition(player, 8)
					if headX then
						local sx, sy = getScreenFromWorldPosition(headX, headY, headZ + 0.45, 0, false)
						if sx and sy then
							local escala = math.max(0.8, 1.2 - (dist / DISTANCIA_MAX) * 0.35)
							if texMic then
								local size = math.floor(26 * escala)
								dxDrawImage(sx - (size / 2), sy - size - 4, size, size, texMic, 0, 0, 0, COLOR_BORDE_VERDE)
							else
								dxDrawCircle(sx, sy - 14, math.floor(8 * escala), 0, 360, COLOR_BORDE_VERDE, COLOR_BORDE_VERDE, 16)
							end
							dibujarTextoSombra("Hablando...", sx, sy + 8, escala, "default-bold", COLOR_TEXTO_VERDE)
						end
					end
				end
			end
		else
			jugadoresHablando[player] = nil
		end
	end
end)
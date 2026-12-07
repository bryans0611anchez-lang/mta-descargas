local screenX, screenY
local drawTimer
local isDrawing
local sound

function drawHitMarker()
	dxDrawImage(screenX-12, screenY-12, 12, 12, "hitmarker.png")
end

function fireFunc(weapon, ammo, ammoInClip, hitX, hitY, hitZ, hitElement)
	if hitElement then
			if getElementType(hitElement)=="player" or getElementType(hitElement)=="ped" or getElementType(hitElement)=="vehicle" then
		screenX, screenY = getScreenFromWorldPosition(hitX, hitY, hitZ)
		if not screenX then return end 
		if isDrawing then return end 
		isDrawing = true
		
		local sound = playSound("hitmarker-sound.wav")
		setSoundVolume( sound , 0.7 )
	
	
		addEventHandler("onClientRender", root, drawHitMarker) 
		if drawTimer and isTimer(drawTimer) then
			killTimer(drawTimer)
		end
		
		
		drawTimer = setTimer(function() 
			isDrawing = false
			removeEventHandler("onClientRender", root, drawHitMarker) 
		end, 500, 1)
	end
	end
end
addEventHandler("onClientPlayerWeaponFire", localPlayer, fireFunc)

function get_hit()
	fadeCamera(false,1,255,0,0)
	local hit_sound=playSound("hitmarker-sound.wav")
	setSoundVolume(hit_sound,0.5)
	function cam()
	    fadeCamera(true,1)
	end
	setTimer(cam,150,1)
end
addEventHandler("onClientPlayerDamage",getLocalPlayer(),get_hit)
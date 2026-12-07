GUIEditor = {
    staticimage = {}
}


openKey = "f4"
maxdistance = 300
defaultdistance = 50

maxURLNameLength = 250 --Max own url name length
maxURLLength = 1000 --Max own url length

disabledPlayers = {}
disabledPlayers["Suokkola"] = true
disabledPlayers["McNoitti"] = true

myFont = guiCreateFont('font.ttf', 9)

--//Dont edit these
triggerServerEvent ("speakerClientIsReady", getRootElement(), localPlayer)
width, height = guiGetScreenSize ()
speakers = {}
linkTable = {}
selectedURLName = ""

function startScript ()
	--//Create main GUI
	function guiCreateWindow( x2, y2, width2, height2, titleBarText2, relative2 )
	local mainBackground = guiCreateStaticImage ( x2, y2, width2, height2, "background.png", relative2 )
	local mainBackgroundLabel = guiCreateLabel ( 0, 500, 250, 300, titleBarText2, false, mainBackground )
	guiSetFont ( mainBackgroundLabel, newFont )
	guiSetEnabled ( mainBackgroundLabel, false )
	return mainBackground
end
	mainWindow = guiCreateWindow ((width/2) - (650/2), (height/2) - (417/3), 700, 200, "         Sistema de musica                         ", false)

	guiWindowSetSizable (mainWindow, false)
	
	--//Buttons and event handlers

	createButton = guiCreateButton (50, 155, 80, 30, "Reproducir", false, mainWindow)
	addEventHandler ("onClientGUIClick", createButton, onCreateSpeakerClick)

	destroyButton = guiCreateButton (200, 155, 80, 30, "Detener", false, mainWindow)
	addEventHandler ("onClientGUIClick", destroyButton, onDestroySpeakerClick)


	
	
	--//URL Stuff
	urlEdit = guiCreateEdit (340, 99, 240, 35, "", false, mainWindow) --50
	--//Max distance
	guiCreateLabel (85,70, 200, 30, "DistaciaMax(" .. tostring(maxdistance) .. ")", false, mainWindow)
	distanceEdit = guiCreateEdit (107, 90, 50, 35, tostring(defaultdistance), false, mainWindow)


	--
	nowPlayingText = guiCreateLabel (34, 133, 70, 10, "", false, mainWindow)
	guiSetVisible (nowPlayingText, false)
		
	
	
	--//Links
		--//Edit 1
		--//--
	guiSetVisible (mainWindow, false)
	
	--//Add some events
	addEvent ("speakerStuffFromServer", true)
	addEventHandler ("speakerStuffFromServer", getRootElement(), createSpeaker)
	
	addEvent ("destroySpeaker", true)
	addEventHandler ("destroySpeaker", getRootElement(), destroySpeaker)
	
	addEvent ("speakerOnPQuit", true)
	addEventHandler ("speakerOnPQuit", getRootElement(), onPlayerQuit)
	
	addEvent ("createMyLinksGUI", true)
	addEventHandler ("createMyLinksGUI", getRootElement(), createMyLinksGUI)
	
	addEvent ("speakerOnPlayerLogout", true)
	addEventHandler ("speakerOnPlayerLogout", getRootElement(), onPlayerLogout)
	
	addEvent ("destroyAllSpeakers", true)
	addEventHandler ("destroyAllSpeakers", getRootElement(), destroyAllSpeakers)
	
end
addEventHandler ("onClientResourceStart", getResourceRootElement(), startScript)



function openOrCloseGUI ()
	if guiGetVisible (mainWindow) then
		guiSetVisible (mainWindow, false)
		guiSetVisible (linkWindow, false)
		showCursor (false)
	else
		guiSetVisible (mainWindow, true)
		showCursor (true)
	end
end
addCommandHandler ("f4", openOrCloseGUI)
bindKey (openKey, "down", openOrCloseGUI)


function closeGUI ()
	if source == closeButton then
		guiSetVisible (mainWindow, false)
		guiSetVisible (linkWindow, false)
		showCursor (false)
	end
end




function onGUIClick ()
	if source == closeMyLinksButton then
		--//Close and save links
		linkTable = {}
		local rowCount = (guiGridListGetRowCount (myLinksGridlist)) - 1
		for i = 0, rowCount do
			local lname = guiGridListGetItemText (myLinksGridlist, i, myLinksGridlistNameColumn)
			local lurl = guiGridListGetItemText (myLinksGridlist, i, myLinksGridlistUrlColumn)
			linkTable[lname] = lurl
		end
		triggerServerEvent ("saveLinks", getRootElement(), localPlayer, linkTable)
		guiSetVisible (linkWindow, false)
	elseif source == useMyLinkButton then
		--//Use selected link and close window
		seleRow, seleColumn = guiGridListGetSelectedItem (myLinksGridlist)
		if seleRow ~= -1 then
			selectedURLName = guiGridListGetItemText (myLinksGridlist, seleRow, myLinksGridlistNameColumn)
			guiSetText (urlEdit, guiGridListGetItemText (myLinksGridlist, seleRow, myLinksGridlistUrlColumn))
			linkTable = {}
			local rowCount = (guiGridListGetRowCount (myLinksGridlist)) - 1
			for i = 0, rowCount do
				local lname = guiGridListGetItemText (myLinksGridlist, i, myLinksGridlistNameColumn)
				local lurl = guiGridListGetItemText (myLinksGridlist, i, myLinksGridlistUrlColumn)
				linkTable[lname] = lurl
			end
			triggerServerEvent ("saveLinks", getRootElement(), localPlayer, linkTable)
			guiSetVisible (linkWindow, false)
		else
			outputChatBox ("Necesitas un link!", 255, 0, 0)
		end
	elseif source == saveMyLinkButton then
		--//Save link to gridlist
		if guiGetText (linkNameEdit) ~= "" then
			if guiGetText (linkUrlEdit) ~= "" then
				local urlName = guiGetText (linkNameEdit)
				local url = guiGetText (linkUrlEdit)
				if string.len (urlName) < maxURLNameLength then
					if string.len (url) < maxURLLength then
						local row = guiGridListAddRow (myLinksGridlist)
						guiGridListSetItemText (myLinksGridlist, row, myLinksGridlistNameColumn, urlName, false, false)
						guiGridListSetItemText (myLinksGridlist, row, myLinksGridlistUrlColumn, url, false, false)
						guiSetText (linkNameEdit, "")
						guiSetText (linkUrlEdit, "")
					else
						outputChatBox ("URL Es muy largo!", 255, 0, 0)
					end
				else
					outputChatBox ("El nombre de tu URL es muy largo!", 255, 0, 0)
				end
			else
				outputChatBox ("Necesitas un url!", 255, 0, 0)
			end
		else
			outputChatBox ("Necesitas un nombre para tu url!", 255, 0, 0)
		end
	elseif source == deleteMyLinkButton then
		--//Remove link from gridlist
		selRow, selColumn = guiGridListGetSelectedItem (myLinksGridlist)
		if selRow ~= -1 and selColumn ~= -1 then
			guiGridListRemoveRow (myLinksGridlist, selRow)
		else
			outputChatBox ("Necesitas elegir una URL!", 255, 0, 0)
		end
	end
end
addEventHandler ("onClientGUIClick", getRootElement(), onGUIClick)


function onMyLinksButtonClick ()
	if source == myLinksButton then
		guiSetVisible (linkWindow, true)
		guiMoveToBack (mainWindow)
	end
end


function onCreateSpeakerClick ()
	if source == createButton then
		if speakers[player] then
			outputChatBox ("Ya tienes una bocina, si deseas poner otra destruyela.", 0, 0, 0, true)
		else
			local guiText = guiGetText (urlEdit)
			if guiText == "" then
				outputChatBox ("Debes ingresar un link en la caja", 255, 0, 0, true)
			else
				local distance = guiGetText (distanceEdit)
				distance = tonumber (distance)
				if type (distance) ~= "number" then
					outputChatBox ("La distancia tiene que ser un numero.", 255, 0, 0)
				else
					if distance > maxdistance then
						outputChatBox ("La distancia tiene que ser entre 1 - " .. maxdistance .. "!", 255, 0, 0)
						return false
					else
						if distance < 1 then
							outputChatBox ("La distancia tiene que ser entre 1 - " .. maxdistance .. "!", 255, 0, 0)
							return false
						else
							player = localPlayer
							local url = guiGetText (urlEdit)
							local distance = guiGetText (distanceEdit)
							local loopCheck = guiCheckBoxGetSelected (loopCheckBox)
							triggerServerEvent ("onSpeakerCreate", getRootElement(), player, url, distance, loopCheck)
						end
					end
				end
			end
		end
	end
end


function onDestroySpeakerClick()
	if source == destroyButton then
		if not speakers[player] then
			outputChatBox ("No tienes una bocina.", 255, 0, 0, true)
		else
			triggerServerEvent ("onSpeakerDestroy", getRootElement(), player)
		end
	end
end


function createSpeaker (player, url, distance, x, y, z, rotation, loopCheck)
	local url = tostring (url)
	speakers[player] = {}
	if not disabledPlayers[getPlayerName (localPlayer)] then
		speakers[player]["sound"] = playSound3D (url, x, y, z, loopCheck)
		setSoundMaxDistance (speakers[player]["sound"], distance)
	end
	
	if getPedOccupiedVehicle (player) then
		if not disabledPlayers[getPlayerName (localPlayer)] then
			attachElements(speakers[player]["sound"], getPedOccupiedVehicle (player))
		end
		speakers[player]["invehicle"] = "true"
	else
		speakers[player]["object"] = createObject (0, x, y, z, 0, 0, rotation)
		speakers[player]["invehicle"] = "false"
	end
	if string.find (selectedURLName, ":") then
		a, b = string.find (selectedURLName, ":")
		selectedURLName = tostring (string.sub(selectedURLName, 0, b - 1))
	end
	guiSetText (nowPlayingEditLabel, selectedURLName)
	guiSetVisible (nowPlayingText, true)
	guiSetVisible (nowPlayingEditLabel, true)
end


function destroySpeaker (player)
	if isElement (speakers[player]["sound"]) then
		destroyElement (speakers[player]["sound"])
	end
	if speakers[player]["invehicle"] == "false" then
		destroyElement (speakers[player]["object"])
	end
	selectedURLName = "Own URL"
	speakers[player] = false
	guiSetText (nowPlayingEditLabel, "-")
	guiSetVisible (nowPlayingText, false)
	guiSetVisible (nowPlayingEditLabel, false)
end


function onPlayerQuit (player)
	if speakers[player] then
		if isElement (speakers[player]["sound"]) then
			destroyElement (speakers[player]["sound"])
		end
		if speakers[player]["invehicle"] == "false" then
			destroyElement (speakers[player]["object"])
		end
		speakers[player] = false
	end
end


function onDefaultUseClick ()
	if source == defaultUseButton1 then
		guiSetText (urlEdit, defaultlinks[1][2])
		selectedURLName = defaultlinks[1][1]
	elseif source == defaultUseButton2 then
		guiSetText (urlEdit, defaultlinks[2][2])
		selectedURLName = defaultlinks[2][1]
	elseif source == defaultUseButton3 then
		guiSetText (urlEdit, defaultlinks[3][2])
		selectedURLName = defaultlinks[3][1]
	elseif source == defaultUseButton4 then
		guiSetText (urlEdit, defaultlinks[4][2])
		selectedURLName = defaultlinks[4][1]
	elseif source == defaultUseButton5 then
		guiSetText (urlEdit, defaultlinks[5][2])
		selectedURLName = defaultlinks[5][1]
	elseif source == defaultUseButton6 then
		guiSetText (urlEdit, defaultlinks[6][2])
		selectedURLName = defaultlinks[6][1]
	elseif source == defaultUseButton7 then
		guiSetText (urlEdit, defaultlinks[7][2])
		selectedURLName = defaultlinks[7][1]
	elseif source == defaultUseButton8 then
		guiSetText (urlEdit, defaultlinks[8][2])
		selectedURLName = defaultlinks[8][1]
	end
end
addEventHandler ("onClientGUIClick", getRootElement(), onDefaultUseClick)


function onPlayerLogout ()
	guiSetEnabled (myLinksButton, false)
	if guiGetVisible (linkWindow) then
		guiSetVisible (linkWindow, false)
	end
end


function destroyAllSpeakers ()
	for k, speakerTable in pairs (speakers) do
		if isElement (speakerTable["sound"]) then
			destroyElement (speakerTable["sound"])
		end
	end
end
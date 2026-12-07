--// Made by: MoPoMaN  
--// © 2016 Pelinurkka Servers | pelinurkka.com

--//Server-side settings
passengersCanCreate = false -- Set true if passengers should be able to create speaker

--//Dont edit
speakers = {}

function startScript ()
	addEvent ("onSpeakerCreate", true)
	addEventHandler ("onSpeakerCreate", getRootElement(), onSpeakerCreate)
	
	addEvent ("onSpeakerDestroy", true)
	addEventHandler ("onSpeakerDestroy", getRootElement(), onSpeakerDestroy)
	
	addEvent ("speakerClientIsReady", true)
	addEventHandler ("speakerClientIsReady", getRootElement(), onClientReady)
	
	addEvent ("saveLinks", true)
	addEventHandler ("saveLinks", getRootElement(), saveLinks)
	
	--linkTimer = setTimer (enableLinksForPlayers, 500, 0)
end
addEventHandler ("onResourceStart", getResourceRootElement(), startScript)


function onSpeakerCreate (player, url, distance, loopCheck)
	if not passengersCanCreate then
		if getPedOccupiedVehicle (player) then
			if getPedOccupiedVehicleSeat (player) > 0 then
				local accountName = getAccountName (getPlayerAccount(player))
				if not isObjectInACLGroup ("user." .. accountName, aclGetGroup("Admin")) then
					outputChatBox ("#000000[#ffff00Musica#000000] #00FF00Los pasajeros no pueden poner musica", player, 255, 0, 0)
					return false
				end
			end
		end
	end
	local x, y, z = getElementPosition (player)
	local z = z - 0
	local rx, ry, rz = getElementRotation (player)
	
	local rz = rz + 90
	local rz = 0.0174532925 * rz
	local x = (math.cos(rz) * 1.5) + x
	local y = (math.sin(rz) * 1.5) + y
	
	local ox, oy, oz = getElementPosition (player)
	local rotation = findRotation(x, y, ox, oy)
	local rotation = rotation + 180
	
	speakers[player] = {player, url, distance, x, y, z, rotation, loopCheck}
	triggerClientEvent ("speakerStuffFromServer", getRootElement(), player, url, distance, x, y, z, rotation, loopCheck)
end


function onSpeakerDestroy (player)
	speakers[player] = {}
	triggerClientEvent ("destroySpeaker", getRootElement(), player)
end


function onPlayerQuit ()
	local player = source
	speakers[player] = {}
	triggerClientEvent ("speakerOnPQuit", getRootElement(), player)
end
addEventHandler ("onPlayerQuit", getRootElement(), onPlayerQuit)


function findRotation(x1,y1,x2,y2)
	local t = -math.deg(math.atan2(x2-x1,y2-y1))
	if t < 0 then t = t + 360 end;
	return t;
end


function getLinks (player)
	local account = getPlayerAccount (player)
	tableoflinks = getAccountData (account, "speakerURLs")
	if tableoflinks then
		tableoflinks = fromJSON (tableoflinks)
	else
		tableoflinks = {}
	end
	triggerClientEvent (player, "createMyLinksGUI", getRootElement(), tableoflinks)
end


function onPlayerJoin ()
	--//Create speakers to new player
	-- for k, speakerTable in pairs (speakers) do
		-- triggerClientEvent (source, "speakerStuffFromServer", getRootElement(), speakerTable[1], speakerTable[2], speakerTable[3], speakerTable[4], speakerTable[5], speakerTable[6], speakerTable[7], speakerTable[8])
	-- end
end
addEventHandler ("onPlayerJoin", getRootElement(), onPlayerJoin)


function onLogin (previousAccount, currentAccount, autologin)
	local player = source
	getLinks (player)
end
addEventHandler ("onPlayerLogin", getRootElement(), onLogin)


function onLogout ()
	local player = source
	triggerClientEvent (player, "speakerOnPlayerLogout", getRootElement())
end
addEventHandler ("onPlayerLogout", getRootElement(), onLogout)


function saveLinks (player, linkTable)
	local account = getPlayerAccount (player)
	local linkTable = toJSON (linkTable)
	setAccountData (account, "speakerURLs", linkTable)
end


function onClientReady (client)
	--//Try to get links from account data
	local account = getPlayerAccount (client)
	if isGuestAccount (account) == false then
		getLinks (client)
	end
	
	--//Create speakers to new player
	for k, speakerTable in pairs (speakers) do
		triggerClientEvent (client, "speakerStuffFromServer", getRootElement(), speakerTable[1], speakerTable[2], speakerTable[3], speakerTable[4], speakerTable[5], speakerTable[6], speakerTable[7], speakerTable[8])
	end
end


-- function enableClientIsReady ()
	-- clientIsReady = true
-- end


-- function enableLinksForPlayers ()
	-- if clientIsReady == true then
		-- local players = getElementsByType ("player")
		-- for k, player in ipairs (players) do
			-- local account = getPlayerAccount (player)
			-- if isGuestAccount (account) == false then
				-- getLinks (player)
			-- end
		-- end
		-- killTimer (linkTimer)
	-- end
-- end
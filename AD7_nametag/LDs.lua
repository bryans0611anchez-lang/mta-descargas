--]]
    --» sᴄʀɪᴘᴛ ғᴇɪᴛᴏ ᴘᴏʀ » Pedrooooo#1554
--]]

local db = dbConnect('sqlite', 'IDs.sqlite')
dbExec(db, 'Create table if not exists setId(user TEXT, id INTEGER, originalID INTEGER)')

function setTag(player)
    setElementData(player, 'name_color', nil)
    setElementData(player, 'staffAcess', nil)

    for i, v in ipairs(config.acls) do 
        if (isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup(v[1]))) then 
            setElementData(player, 'name_color', v[2])
        break end 
    end

    for i, v in ipairs(config.staffAcls) do 
        if (isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup(v))) then 
            setElementData(player, 'staffAcess', true)
        break end 
    end
end

setTimer(function()
    for i, v in ipairs(getElementsByType('player')) do 
        setTag(v)
    end
end, 10000, 0)

addEventHandler('onPlayerLogin', root, 
    function()
        setTag(source)
    end
)

addEventHandler("onResourceStart", getResourceRootElement(getThisResource()),
    function()
        for _, player in pairs(getElementsByType("player")) do
            local data = dbPoll(dbQuery(db, 'Select * from setId where user = ?', getAccountName(getPlayerAccount(player))), - 1)
            if (#data ~= 0) then 
                setElementData(player, "ID", data[1]['id'])
            else
                local data = dbPoll(dbQuery(db, 'Select * from setId where id = ?', getAccountID(getPlayerAccount(player))), - 1)
                if (#data ~= 0) then
                    setElementData(player, "ID", data[1]['originalID'])
                else 
                    setElementData(player, "ID", getAccountID(getPlayerAccount(player)) or "N/A")
                end
            end
        end
    end
)

addEventHandler("onPlayerLogin", root, 
    function(_, acc) 
        local data = dbPoll(dbQuery(db, 'Select * from setId where user = ?', getAccountName(getPlayerAccount(source))), - 1)
        if (#data ~= 0) then 
            setElementData(source, "ID", data[1]['id'])
        else
            local data = dbPoll(dbQuery(db, 'Select * from setId where id = ?', getAccountID(acc)), - 1)
            if (#data ~= 0) then
                setElementData(source, "ID", data[1]['originalID'])
            else 
                setElementData(source, "ID", getAccountID(acc) or "N/A")
            end
        end
    end
)

addEventHandler('onPlayerJoin', root, 
	function()
		setElementData(source, 'ID', false)
	end
)


addCommandHandler("id",
    function(player, _, id)
    	if tonumber(id) then
    		local thePlayer = getPlayerFromID(tonumber(id))
    		if thePlayer then	
    			outputChatBox ( "#106FE7 #ffffffINFO #106FE7➺ #ffffff Nome do Jogador #106FE7" ..getPlayerName(thePlayer), player, 255, 255, 255, true)
    		end
    	end
    end
)

addCommandHandler('setid', 
    function(player, _, user, id)
        if (config.serials[getPlayerSerial(player)]) then 
            if (user and tonumber(id)) then 
                if (getAccount(user)) then 
                    if (#dbPoll(dbQuery(db, 'Select * from setId where user = ?', user), - 1) == 0) then 
                        dbExec(db, 'Insert into setId(user, id, originalID) Values(?, ?, ?)', user, tonumber(id), getAccountID(getAccount(user)))
                    else
                        dbExec(db, 'Update setId set id = ? where user = ?', tonumber(id), user)
                    end
    			    outputChatBox ( "#00FF00 SUCESSO -> ID setado com sucesso!", player, 255, 255, 255, true)

                    local receiver = getAccountPlayer(getAccount(user))
                    if (isElement(receiver)) then 
                        setElementData(receiver, 'ID', tonumber(id))
                    end
                else
    			    outputChatBox ( "#FF0000 ERRO -> Essa conta não existe!", player, 255, 255, 255, true)
                end
            else
    			outputChatBox ( "#FF0000 ERRO -> Sintax: /setid LOGIN ID", player, 255, 255, 255, true)
            end
        end
    end
)

function getPlayerFromID(id)
	for _, v in pairs(getElementsByType("player")) do
		if getElementData(v, "ID") == id then
			return v
		end
	end
end
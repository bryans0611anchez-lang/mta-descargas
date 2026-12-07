--]]
    --» sᴄʀɪᴘᴛ ғᴇɪᴛᴏ ᴘᴏʀ » Pedrooooo#1554
--]]

config = {
    normal_distance = 18; 
    voiceColor = tocolor(0, 255, 15, 255);

    staffAcls = { -- acls que apareceram a logo em cima 
        'Staff'; 
    }; 
    
    acls = { -- acl, cor
        {'Console', tocolor(255, 69, 0, 255)};
        {'Staff', tocolor(255, 0, 0, 255)};
    }; 

    serials = {
        ['06E8793EC4903220A33385DB363CB844'] = true;
    };
}

r, g, b, a = 244, 148, 23, 90

function message(player, text, type)
    exports['FR_dxmessages']:addBox(player, text, type)
end

function messageC(text, type)
    triggerEvent('addBox', localPlayer, text, type)
end

function formatNumber(number, sep)
    if not (tonumber(number)) then return number end 
	assert(type(tonumber(number))=="number", "Bad argument @'formatNumber' [Expected number at argument 1 got "..type(number).."]")
	assert(not sep or type(sep)=="string", "Bad argument @'formatNumber' [Expected string at argument 2 got "..type(sep).."]")
	local money = number
	for i = 1, tostring(money):len()/3 do
		money = string.gsub(money, "^(-?%d+)(%d%d%d)", "%1"..sep.."%2")
	end
	return money
end
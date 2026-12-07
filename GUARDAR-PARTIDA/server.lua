function Salvar_Dados ( conta )
    if not isGuestAccount ( conta ) then
	    if conta then
		    local source = getAccountPlayer ( conta )
		    local x, y, z = getElementPosition ( source )
		    setAccountData ( conta, "funmodev2-money", tostring ( getPlayerMoney ( source ) ) )
    	    setAccountData ( conta, "funmodev2-skin", tostring ( getPedSkin ( source ) ) )
    	    setAccountData ( conta, "SalvarDados:health", tostring ( getElementHealth ( source ) ) )
    	    setAccountData ( conta, "SalvarDados:armor", tostring ( getPedArmor ( source ) ) )
    	    setAccountData ( conta, "funmodev2-x", x )
    	    setAccountData ( conta, "funmodev2-y", y )
    	    setAccountData ( conta, "funmodev2-z", z )
    	    setAccountData ( conta, "funmodev2-int", getElementInterior ( source ) )
    	    setAccountData ( conta, "funmodev2-dim", getElementDimension ( source ) )
    	    --setAccountData ( conta, "SalvarDados:wantedlevel", getPlayerWantedLevel ( source ) )
    	    setAccountData ( conta, "SalvarDados:weaponID0", getPedWeapon ( source, 0 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID1", getPedWeapon ( source, 1 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID2", getPedWeapon ( source, 2 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID3", getPedWeapon ( source, 3 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID4", getPedWeapon ( source, 4 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID5", getPedWeapon ( source, 5 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID6", getPedWeapon ( source, 6 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID7", getPedWeapon ( source, 7 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID8", getPedWeapon ( source, 8 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID9", getPedWeapon ( source, 9 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID10", getPedWeapon ( source, 10 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID11", getPedWeapon ( source, 11 ) )
    	    setAccountData ( conta, "SalvarDados:weaponID12", getPedWeapon ( source, 12 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo0", getPedTotalAmmo ( source, 0 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo1", getPedTotalAmmo ( source, 1 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo2", getPedTotalAmmo ( source, 2 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo3", getPedTotalAmmo ( source, 3 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo4", getPedTotalAmmo ( source, 4 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo5", getPedTotalAmmo ( source, 5 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo6", getPedTotalAmmo ( source, 6 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo7", getPedTotalAmmo ( source, 7 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo8", getPedTotalAmmo ( source, 8 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo9", getPedTotalAmmo ( source, 9 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo10", getPedTotalAmmo ( source, 10 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo11", getPedTotalAmmo ( source, 11 ) )
    	    setAccountData ( conta, "SalvarDados:weaponAmmo12", getPedTotalAmmo ( source, 12 ) )
		end
	end	
end

--------------------------------------------------------------------------------------------

function Carregar_Dados ( conta )
	if not isGuestAccount ( conta ) then
		if conta then	
			local source = getAccountPlayer ( conta )	
	        local playerMoney = getAccountData ( conta, "funmodev2-money" ) or 1500
            local playerSkin = getAccountData ( conta, "funmodev2-skin" ) or 0
            local playerHealth = getAccountData ( conta, "SalvarDados:health" ) or 100
            local playerArmor = getAccountData ( conta, "SalvarDados:armor" ) or 0
            local playerX = getAccountData ( conta, "funmodev2-x" ) or 1481.00952
            local playerY = getAccountData ( conta, "funmodev2-y" ) or -1770.41858
            local playerZ = getAccountData ( conta, "funmodev2-z" ) or 18.79576
            local playerInt = getAccountData ( conta, "funmodev2-int" ) or 0
            local playerDim = getAccountData ( conta, "funmodev2-dim" ) or 0
            --local playerWanted = getAccountData ( conta, "SalvarDados:wantedlevel" ) or 0
            local playerWeaponID0 = getAccountData ( conta, "SalvarDados:weaponID0" ) or 0
            local playerWeaponID1 = getAccountData ( conta, "SalvarDados:weaponID1" ) or 0
            local playerWeaponID2 = getAccountData ( conta, "SalvarDados:weaponID2" ) or 0
            local playerWeaponID3 = getAccountData ( conta, "SalvarDados:weaponID3" ) or 0
            local playerWeaponID4 = getAccountData ( conta, "SalvarDados:weaponID4" ) or 0
            local playerWeaponID5 = getAccountData ( conta, "SalvarDados:weaponID5" ) or 0
            local playerWeaponID6 = getAccountData ( conta, "SalvarDados:weaponID6" ) or 0
            local playerWeaponID7 = getAccountData ( conta, "SalvarDados:weaponID7" ) or 0
            local playerWeaponID8 = getAccountData ( conta, "SalvarDados:weaponID8" ) or 0
            local playerWeaponID9 = getAccountData ( conta, "SalvarDados:weaponID9" ) or 0
            local playerWeaponID10 = getAccountData ( conta, "SalvarDados:weaponID10" ) or 0
            local playerWeaponID11 = getAccountData ( conta, "SalvarDados:weaponID11" ) or 0
            local playerWeaponID12 = getAccountData ( conta, "SalvarDados:weaponID12" ) or 0
            local playerWeaponAmmo0 = getAccountData ( conta, "SalvarDados:weaponAmmo0" ) or 0
            local playerWeaponAmmo1 = getAccountData ( conta, "SalvarDados:weaponAmmo1" ) or 0
            local playerWeaponAmmo2 = getAccountData ( conta, "SalvarDados:weaponAmmo2" ) or 0
            local playerWeaponAmmo3 = getAccountData ( conta, "SalvarDados:weaponAmmo3" ) or 0
            local playerWeaponAmmo4 = getAccountData ( conta, "SalvarDados:weaponAmmo4" ) or 0
            local playerWeaponAmmo5 = getAccountData ( conta, "SalvarDados:weaponAmmo5" ) or 0
            local playerWeaponAmmo6 = getAccountData ( conta, "SalvarDados:weaponAmmo6" ) or 0
            local playerWeaponAmmo7 = getAccountData ( conta, "SalvarDados:weaponAmmo7" ) or 0
            local playerWeaponAmmo8 = getAccountData ( conta, "SalvarDados:weaponAmmo8" ) or 0
            local playerWeaponAmmo9 = getAccountData ( conta, "SalvarDados:weaponAmmo9" ) or 0
            local playerWeaponAmmo10 = getAccountData ( conta, "SalvarDados:weaponAmmo10" ) or 0
            local playerWeaponAmmo11 = getAccountData ( conta, "SalvarDados:weaponAmmo11" ) or 0
            local playerWeaponAmmo12 = getAccountData ( conta, "SalvarDados:weaponAmmo12" ) or 0
	        spawnPlayer ( source, playerX, playerY, playerZ +1, 0, playerSkin, playerInt, playerDim )
            setPlayerMoney ( source, playerMoney )
            setTimer ( setElementHealth, 500, 1, source, playerHealth )
            setTimer ( setPedArmor, 500, 1, source, playerArmor )
            --setTimer ( setPlayerWantedLevel, 500, 1, source, playerWanted )
            giveWeapon ( source, playerWeaponID0, playerWeaponAmmo0, true )
            giveWeapon ( source, playerWeaponID1, playerWeaponAmmo1, false )
            giveWeapon ( source, playerWeaponID2, playerWeaponAmmo2, false )
            giveWeapon ( source, playerWeaponID3, playerWeaponAmmo3, false )
            giveWeapon ( source, playerWeaponID4, playerWeaponAmmo4, false )
            giveWeapon ( source, playerWeaponID5, playerWeaponAmmo5, false )
            giveWeapon ( source, playerWeaponID6, playerWeaponAmmo6, false )
            giveWeapon ( source, playerWeaponID7, playerWeaponAmmo7, false )
            giveWeapon ( source, playerWeaponID8, playerWeaponAmmo8, false )
            giveWeapon ( source, playerWeaponID9, playerWeaponAmmo9, false )
            giveWeapon ( source, playerWeaponID10, playerWeaponAmmo10, false )
            giveWeapon ( source, playerWeaponID11, playerWeaponAmmo11, false )
            giveWeapon ( source, playerWeaponID12, playerWeaponAmmo12, false )
	        setCameraTarget ( source, source )
            fadeCamera ( source, true, 2.0 )
			setElementData ( source, "HypeSCR_Logado", "Sim" )
		end
	end	
end

addEventHandler ( "onPlayerLogin", root,
	function ( _, acc )
		setTimer ( Carregar_Dados, 50, 1, acc )
	end
)

function Iniciar_Script ( res )
	if res == getThisResource ( ) then
		for i, player in ipairs ( getElementsByType ( "player" ) ) do
			local acc = getPlayerAccount ( player )
			if not isGuestAccount ( acc ) then
				Carregar_Dados ( acc )			
			end
		end
	end
end
addEventHandler ( "onResourceStart", getRootElement ( ), Iniciar_Script )

function Desligar_Script ( res )
    if res == getThisResource ( ) then
		for i, player in ipairs ( getElementsByType ( "player" ) ) do
			local acc = getPlayerAccount ( player )
			if not isGuestAccount ( acc ) then
				Salvar_Dados ( acc )	
			end
		end
	end
end 
addEventHandler ( "onResourceStop", getRootElement ( ), Desligar_Script )

function Sair_do_Servidor ( quitType )
	local acc = getPlayerAccount ( source )
	if not isGuestAccount ( acc ) then
		if acc then
			Salvar_Dados ( acc )
		end
	end
end
addEventHandler ( "onPlayerQuit", getRootElement ( ), Sair_do_Servidor )

function Salvamento_Automatico ( )		
	for i, player in ipairs ( getElementsByType ( "player" ) ) do
        local account = getPlayerAccount ( player )
        if account then
		    if getElementData ( player, "HypeSCR_Logado" ) == "Sim" then
				local acc = account
				local x, y, z = getElementPosition ( player )
				setAccountData ( acc, "funmodev2-money", tostring ( getPlayerMoney ( player ) ) )
				setAccountData ( acc, "funmodev2-skin", tostring ( getPedSkin ( player ) ) )
				setAccountData ( acc, "SalvarDados:health", tostring ( getElementHealth ( player ) ) )
				setAccountData ( acc, "SalvarDados:armor", tostring ( getPedArmor ( player ) ) )
				setAccountData ( acc, "funmodev2-x", x )
				setAccountData ( acc, "funmodev2-y", y )
				setAccountData ( acc, "funmodev2-z", z )
				setAccountData ( acc, "funmodev2-int", getElementInterior ( player ) )
				setAccountData ( acc, "funmodev2-dim", getElementDimension ( player ) )
				--setAccountData ( acc, "SalvarDados:wantedlevel", getPlayerWantedLevel ( player ) )
				setAccountData ( acc, "SalvarDados:weaponID0", getPedWeapon ( player, 0 ) )
				setAccountData ( acc, "SalvarDados:weaponID1", getPedWeapon ( player, 1 ) )
				setAccountData ( acc, "SalvarDados:weaponID2", getPedWeapon ( player, 2 ) )
				setAccountData ( acc, "SalvarDados:weaponID3", getPedWeapon ( player, 3 ) )
				setAccountData ( acc, "SalvarDados:weaponID4", getPedWeapon ( player, 4 ) )
				setAccountData ( acc, "SalvarDados:weaponID5", getPedWeapon ( player, 5 ) )
				setAccountData ( acc, "SalvarDados:weaponID6", getPedWeapon ( player, 6 ) )
				setAccountData ( acc, "SalvarDados:weaponID7", getPedWeapon ( player, 7 ) )
				setAccountData ( acc, "SalvarDados:weaponID8", getPedWeapon ( player, 8 ) )
				setAccountData ( acc, "SalvarDados:weaponID9", getPedWeapon ( player, 9 ) )
				setAccountData ( acc, "SalvarDados:weaponID10", getPedWeapon ( player, 10 ) )
				setAccountData ( acc, "SalvarDados:weaponID11", getPedWeapon ( player, 11 ) )
				setAccountData ( acc, "SalvarDados:weaponID12", getPedWeapon ( player, 12 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo0", getPedTotalAmmo ( player, 0 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo1", getPedTotalAmmo ( player, 1 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo2", getPedTotalAmmo ( player, 2 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo3", getPedTotalAmmo ( player, 3 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo4", getPedTotalAmmo ( player, 4 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo5", getPedTotalAmmo ( player, 5 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo6", getPedTotalAmmo ( player, 6 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo7", getPedTotalAmmo ( player, 7 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo8", getPedTotalAmmo ( player, 8 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo9", getPedTotalAmmo ( player, 9 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo10", getPedTotalAmmo ( player, 10 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo11", getPedTotalAmmo ( player, 11 ) )
				setAccountData ( acc, "SalvarDados:weaponAmmo12", getPedTotalAmmo ( player, 12 ) )
			end
		end
	end
end
setTimer ( Salvamento_Automatico, 60 * 60000, 0 )
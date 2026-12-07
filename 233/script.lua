-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( '233.txd' ) 
engineImportTXD( txd, 233 ) 
dff = engineLoadDFF('233.dff', 233) 
engineReplaceModel( dff, 233 )
end)

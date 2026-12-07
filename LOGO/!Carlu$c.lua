function showClientImage()
   guiCreateStaticImage( 0.41, -0.06, 0.18,  0.20, "logo.png", true, nil)
end

addEventHandler( "onClientResourceStart", getResourceRootElement( getThisResource() ), showClientImage )
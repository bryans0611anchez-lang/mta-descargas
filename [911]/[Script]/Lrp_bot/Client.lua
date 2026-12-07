local tips = {
	"#FFFF00 「ANUNCIO」 #FFFFFFSi necesitas ayuda llama a un /staff!",
	"#FFFF00 「ANUNCIO」 #FFFFFFPara entrar a nuestro Discord usa /discord!",
	"#FFFF00 「ANUNCIO」 #FFFFFFNo hagas spawn; evita ser baneado permanentemente del servidor.",
	"#FFFF00 「ANUNCIO」 #FFFFFFSi quieres comprar una gang o un VIP, entra a nuestro Discord.",
	"#FFFF00 「AYUDA」 #FFFFFFSi observas algún bug o tienes algún problema, repórtalo en nuestro Discord.",
	"#FFFF00 「AYUDA」 #FFFFFFSi quieres reportar a un usuario, abre un ticket en el Discord. Si no sabes cuál es, usa /discord!",
	"#FFFF00 「ANUNCIO」 #FFFFFFDisfruta de este servidor, y únete a nuestro grupo de WhatsApp para ver más cosas del servidor."
}

local ultimoIndice = nil

local function enviarAnuncio()
	if #tips == 0 then return end

	local rand = math.random(1, #tips)
	if #tips > 1 and rand == ultimoIndice then
		rand = (rand % #tips) + 1
	end
	ultimoIndice = rand

	outputChatBox(" ", root, 255, 255, 255, true)
	outputChatBox(" ", root, 255, 255, 255, true)
	outputChatBox(tips[rand], root, 255, 255, 255, true)
	outputChatBox(" ", root, 255, 255, 255, true)
	outputChatBox(" ", root, 255, 255, 255, true)
end

addEventHandler("onResourceStart", resourceRoot, function()
	enviarAnuncio()
	setTimer(enviarAnuncio, 200000, 0)
end)
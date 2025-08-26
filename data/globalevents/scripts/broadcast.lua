function onThink(interval)
	local messages = {"Ayuda a alcanzar la meta semanal para activar eventos especiales! Mas sobre en discord.gg/G8uHTp9kHE", "Si te gusta el servidor, considera hacer una donacion para ayudar!", "Te gusto el servidor? Invita a tus amigos y hazlo crecer aun mas!", "Invita a tus amigos a PokeFans!", "Visita nuestra pagina de Trello para obtener mas informacion sobre el juego trello.com/b/ELrkzeTi/pokefans"}
	broadcastMessage(messages[math.random(1, #messages)], MESSAGE_STATUS_WARNING)
	return true
end

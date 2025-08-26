function onSay(player, words, param)
	if player:isAutoLooting() then
		player:disableAutoLoot()
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Autoloot Desactivado.")
	else
		player:enableAutoLoot()
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Autoloot Activado.")
	end
	return false
end

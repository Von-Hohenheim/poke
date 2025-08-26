function onSay(player, words, param)
	
	if player:getStorageValue(846514) == 1 then
		player:setStorageValue(846514, 0)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Activaste la aparicion de leyendas en la pesca.")
	else
		player:setStorageValue(846514, 1)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Desactivastes la aparicion de leyendas en la pesca.")
	end
	return false
end
	
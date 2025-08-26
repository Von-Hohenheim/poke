function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:remove(100) then
		local tokens = math.random(250, 500)
		player:addTokens(tokens)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usted recibio ".. tokens .." tokens. Comercia con el NPC Token Collector en TC.")
 	elseif item:remove(1) then
		local tokens = math.random(2, 6)
		player:addTokens(tokens)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usted recibio ".. tokens .." tokens. Comercia con el NPC Token Collector en TC.")
	end
	return true
end
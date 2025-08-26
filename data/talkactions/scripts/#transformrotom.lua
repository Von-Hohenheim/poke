function onSay(player, words, param)
	local ball = player:getUsingBall() or 0
	local form = param
	if ball:getSpecialAttribute("pokeName") ~= "Rotom" then player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes cambiar la forma de un Rotom.") return false end
	if ball ~= 0 then
		if ball:setSpecialAttribute("form", form) then
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Cambiaste la forma de tu Rotom, por favor liberalo nuevamente.")
			return false
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "No fue posible cambiar la forma de tu Rotom.")
			return false
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Libera a Rotom para cambiar su forma.")
		return false
	end
	return false
end
	
function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target:isCreature() then
		if target:isPokeball() then
			if target:getSpecialAttribute("expShare") ~= 1 then
				if item:remove(1) then
					target:setSpecialAttribute("expShare", 1)
					player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Su ".. target:getSpecialAttribute("pokeName") .." ahora tienes un exp share. Para eliminar el exp share use un telefono celular.")
					return true
				else
					player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Tu juego tiene errores, contacta a un administrador.")
				end
			else
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Su pokemon ya tiene un exp share. Para remover el exp share utiliza un celular.")
			end
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar exp share en una pokebola.")
		end
	else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar exp share en una pokebola.")
	end
	return true
end
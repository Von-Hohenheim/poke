function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if hasSummons(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tu Pokemon debe estar dentro de la pokebola.")
		return false
	end
	
	if not target:isPokeball() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solo puedes usar esto en una pokebola.")
		return false
	end

	if not target:isCreature() then
		if target:isPokeball() then
			if target:getSpecialAttribute("teraType") and target:getSpecialAttribute("teraType") ~= 0 then
				target:setSpecialAttribute("teraType", math.random(11, 28))
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Cambiastes el tera type de su pokemon.")
				item:remove(1)
			else
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Este pokemon no tiene un Tera Type.")
			end
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo se puede usar un Tera Crystal en una pokebola.")
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo se puede usar un Tera Crystal en una pokebola.")
	end
	return true
end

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
			for i = 1, 8 do
				target:setSpecialAttribute("sketch"..i, 0)
			end
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Has reiniciado los movimientos de tu Smeargle.")
			item:remove(1)
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar Smeargle Reset  en una pokebola.")
		end
	else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar Smeargle Reset  en una pokebola.")
	end
	return true
end

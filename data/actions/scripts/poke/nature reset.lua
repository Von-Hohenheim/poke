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
			local natures = {"Hardy", "Lonely", "Adamant", "Naughty", "Bold", "Docile", "Impish", "Lax", "Modest", "Mild", "Bashful", "Rash", "Calm", "Gentle", "Careful", "Quirky"}
			local nature = target:getSpecialAttribute("nature") or 0
			if nature == 0 then
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Tu pokemon precisa tener una naturaleza.")
				return true
			end
			local add = nature
			while add == nature do
				add = natures[math.random(1, #natures)]
			end
			target:setSpecialAttribute("nature", add)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Cambiaste la naturaleza de tu pokemon.")
			item:remove(1)
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar el nature reset en una pokebola.")
		end
	else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar el nature reset en una pokebola.")
	end
	return true
end

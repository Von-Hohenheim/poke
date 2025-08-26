function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if hasSummons(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tu pokemon necesita estar en su pokebola.")
		return false
	end
	
	if not target:isPokeball() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solo puedes usar esto en una pokebola.")
		return false
	end
	
	if not isInArray(player:getPokeballs(), target) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solo puedes usar esto en una pokebola que sea tuya.")
		return false
	end
	
	if target:isPokeball() then
		if target:getSpecialAttribute("pokeLevel") == 100 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Este pokemon esta al nivel maximo.")
			return false
		end
		if item:remove(1) then
			item:setSpecialAttribute("pokeExperience", getNeededExp(target:getSpecialAttribute("pokeLevel") + 1))
			target:setSpecialAttribute("pokeLevel", target:getSpecialAttribute("pokeLevel") + 1)
		end
	end
	return true
end

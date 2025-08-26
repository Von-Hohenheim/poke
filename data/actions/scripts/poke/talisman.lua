function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if hasSummons(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Su pokemon necesita estar adentro de la pokebola para poder aplicar un talisman.")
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
	
	if not item:getSpecialAttribute('talisman') then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "su talisman no tiene un imprint.")
		return false
	end

	if target:isPokeball() then
		if talismanTable[item:getSpecialAttribute('talisman')] then
			if target:getSpecialAttribute("talisman") and target:getSpecialAttribute("talisman") ~= 0 then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tu pokemon ya tiene un talisman, por favor, remueva el talisman con un celular.")
				return false
			end
			if target:setSpecialAttribute("talisman", item:getSpecialAttribute('talisman')) then
				item:remove()
			end
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Talisman no habilitado de momento.")
			return false
		end
	end
	return true
end

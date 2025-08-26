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
			local evhp = target:getSpecialAttribute("evhp") or 0
			local evatk = target:getSpecialAttribute("evatk") or 0
			local evdef = target:getSpecialAttribute("evdef") or 0
			local evpoints = target:getSpecialAttribute("evpoints") or 0
			target:setSpecialAttribute("evhp", 0)
			target:setSpecialAttribute("evatk", 0)
			target:setSpecialAttribute("evdef", 0)
			target:setSpecialAttribute("evpoints", evhp + evatk + evdef + evpoints)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Reiniciaste los evs de tu pokemon.")
			item:remove(1)
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar ev reset en una pokebola.")
		end
	else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Solo puedes usar ev reset en una pokebola.")
	end
	return true
end

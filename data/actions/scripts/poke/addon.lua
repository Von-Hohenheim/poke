function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getSpecialAttribute("addon") == nil then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Este magical cloth no tiene ningun addon registrado en el .")
		return false
	end
	
	if not hasSummons(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tu Pokemon necesita estar fuera de su pokeball")
		return false
	end
	
	if not isSummon(target) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solo puedes usar esto en tu propio Pokemon.")
		return false
	end
	
	if target ~= player:getSummon() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solo puedes usarlo en uno de tus pokemon.")
		return false
	end
	local pokename = target:getName()
	-- pokename = string.gsub(pokename, "Mega ", "")
	if pokename ~= addonnumber[tonumber(item:getSpecialAttribute("addon"))].poke then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Solamente los pokemon "..addonnumber[tonumber(item:getSpecialAttribute("addon"))].poke.." pueden utilizar ese addon.")
		return false
	end

	if target == player:getSummon() then
		local addonId = item:getSpecialAttribute("addon")
		local addons = player:getUsingBall():getSpecialAttribute("addons") or 0
		if player:getUsingBall():getSpecialAttribute("pokeName"):lower() == "ditto" then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Ditto no puede utilizar addons.")
			return true
		end
		if addons ~= 0 then
			player:getUsingBall():setSpecialAttribute("addons", player:getUsingBall():getSpecialAttribute("addons")..""..addonId..",")
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Agregastes el addon "..addonnumber[tonumber(item:getSpecialAttribute("addon"))].poke..".")
			item:remove(1)
			return true
		else
			player:getUsingBall():setSpecialAttribute("addons", ","..addonId..",")
			item:remove(1)
			return true
		end
	end
	return true
end

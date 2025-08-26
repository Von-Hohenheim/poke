function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:addItem(39315, 5)
	player:addItem(39316, 1)
	player:addItem(39317, 1)
	if player:getSex() == PLAYERSEX_MALE then
		player:addOutfit(4019)
	else
		player:addOutfit(4018)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Gracias por ayudar al servidor, recibiste: 5 Tapetes, 1 Ursin, 1 Bag y 1 Outfit.")
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	item:remove(1)
	return true
end
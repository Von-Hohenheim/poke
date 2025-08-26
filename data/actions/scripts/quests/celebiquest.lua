function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:hasKilledLegendaryPokemon() then
		player:giveQuestPrize(item.uid)
	else
		self:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Debes contribuir a matar al Pokemon para abrir el cofre.")
	end
	return true
end

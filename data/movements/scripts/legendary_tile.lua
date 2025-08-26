function onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() then
		return false
	end

	if not creature:hasKilledLegendaryPokemon() then
		creature:sendTextMessage(MESSAGE_INFO_DESCR, "Primero debes derrotar al Pokemon legendario.")
		creature:teleportTo(fromPosition, true)
		return false
	end

	return true
end

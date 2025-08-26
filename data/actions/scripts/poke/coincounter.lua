function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local msg = "Dinero en cuenta: " .. player:getBankBalance() .. "\nTokens: " .. player:getTokens()
	player:showTextDialog(item:getId(), msg)
	return true
end

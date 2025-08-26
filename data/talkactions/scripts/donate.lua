function onSay(player, words, param)
	if not player:getGroup():getAccess() then
		return true
	end

	if player:getAccountType() < ACCOUNT_TYPE_GOD then
		return true
	end

	local split = param:split(",")
	local targetName = split[1]

	local target = Player(targetName)
	if target == nil then
		player:sendCancelMessage("A player with that name is not online.")
		return false
	end

	local qt = split[2]
	if qt == nil then
		qt = 0
	end
	
	target:getInbox():addItem(38942, qt, INDEX_WHEREEVER, FLAG_NOLIMIT)

	target:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Usted recibio " .. qt .. " packs de pies, recogelos en tu depot.")
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Usted Entrego "..qt.." packs de pies al jugador: "..targetName..".")
	return false
end

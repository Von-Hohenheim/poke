function onSay(player, words, param)
	local prizes = {"mewtwo", "rayquaza", "giratina", "empty masterball"}
	if not isInArray(prizes, param:lower()) then
		local txt = ""
		for i = 1, #prizes do
			txt = txt .. firstToUpper(prizes[i]) .. ", "
		end
		print('x')
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Elige uno de los premios a continuacion y participa !johto xxxxxx.")
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, txt)
	elseif isInArray(prizes, param:lower()) then
		if param:lower() == "empty masterball" then
			if player:removeItem(26194, 1) then
				player:addItem(param, 1)
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Recibistes "..param..".")
				return false
			else
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "No tienes un johto prize shell.")
				return false
			end
		else
			if player:removeItem(26194, 1) then
					local monsterType = MonsterType(param)
					local maxHealth = monsterType:getMaxHealth()
				local addPokeball = player:getInbox():addItem(26661, 1, INDEX_WHEREEVER, FLAG_NOLIMIT)
				addPokeball:setSpecialAttribute("pokeName", firstToUpper(param))
				addPokeball:setSpecialAttribute("pokeLevel", 1)
				addPokeball:setSpecialAttribute("pokeExperience", 0)
				addPokeball:setSpecialAttribute("pokeBoost", 0)
				addPokeball:setSpecialAttribute("pokeMaxHealth", maxHealth)
				addPokeball:setSpecialAttribute("pokeHealth", maxHealth)
				addPokeball:setSpecialAttribute("pokeLove", 100)
				addPokeball:setSpecialAttribute("evhp", 0)
				addPokeball:setSpecialAttribute("evatk", 0)
				addPokeball:setSpecialAttribute("evdef", 0)
				addPokeball:setSpecialAttribute("evpoints", 0)
				addPokeball:setSpecialAttribute("evkills", 0)
				addPokeball:setSpecialAttribute("teraType", math.random(11, 28))
				addPokeball:setSpecialAttribute("nature", 'Modest')
				
				if param == "giratina" then
					player:addItem("Griseous Orb", 1)
				end
				player:refreshPokemonBar({}, {})
				player:save()
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Recibistes "..param..".")
				return false
			else
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "No tienes un johto prize shell.")
				return false
			end
		end
	end
	return false
end
	
function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not hasSummons(player) then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Tu Pokemon necesita estar listo para evolucionar.")
		return false
	end
	
	if not isSummon(target) then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Solo puedes usar esto en tu propio Pokemon.")
		return false
	end
	
	if target ~= player:getSummon() then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Solo puedes evolucionar a uno de tus pokemon.")
		return false
	end
	
	if target:isEvolving() then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Tu pokemon ya esta evolucionando.")
		return false
	end

	local ball = player:getUsingBall()
	if not ball then return false end
	
	local ditto = ball:getSpecialAttribute("pokeName")
	if ditto == "Ditto" then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Tu ditto no puede evolucionar.")
		return false
	end
	
	local summonName = target:getName()
	local monsterType = MonsterType(summonName)
	if not monsterType then
		print("WARNING! Monster " .. summonName .. " with bug on evolution!")
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Este problema ha sido informado a los administradores.")
		return false
	end
	local evolutionList = monsterType:getEvolutionList()
	if #evolutionList >= 1 then
		for i = 1, #evolutionList do
			local evolution = evolutionList[i]
			local evolutionName = evolution.name
			if evolutionName ~= "" then
				local levelneeded = evolution.level
				local loveneeded = evolution.love
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, loveneeded)
				if loveneeded ~= 0 and ball:getSpecialAttribute("pokeLove") >= loveneeded then
					if summonName == "Eevee" then
						if ball:getSpecialAttribute("pokeLove") >= 75 then
							doEvolveSummon(target:getId(), "Sylveon", false)
							-- player:sendTextMessage(MESSAGE_INFO_DESCR, "Sylveon ainda nao esta liberado.")
							return false
						else
							local worldTime = getWorldTime()
							local hours = math.floor(worldTime / 60)
							if hours > 18 and hours < 6 then
								doEvolveSummon(target:getId(), "Umbreon", false)
								return false
							else
								doEvolveSummon(target:getId(), "Espeon", false)
								return false
							end
						end
					end
					doEvolveSummon(target:getId(), evolutionName, false)
					return false
				end
				if levelneeded ~= 1000 and ball:getSpecialAttribute("pokeLevel") >= levelneeded then
					doEvolveSummon(target:getId(), evolutionName, false)
					return false
				elseif levelneeded ~= 1000 and ball:getSpecialAttribute("pokeLevel") < levelneeded then
					player:sendTextMessage(MESSAGE_INFO_DESCR, "Tu pokemon no tiene el nivel requerido.")
					return false
				end
			end
		end
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, "Este pokemon no evoluciona.")
		return false
	end
	return false
end

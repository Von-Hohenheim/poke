local priceLinearSlope = 12
local priceLinearIntercept = 1900
local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)              npcHandler:onCreatureAppear(cid)            end
function onCreatureDisappear(cid)           npcHandler:onCreatureDisappear(cid)         end
function onCreatureSay(cid, type, msg)      npcHandler:onCreatureSay(cid, type, msg)    end
function onThink()                          npcHandler:onThink()                        end

function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end
	msg = firstToUpper(msg)

	if msgcontains(msg, 'bye') then
		selfSay('Bueno entonces nos vemos luego.', cid)
		npcHandler:releaseFocus(cid)
	elseif msgcontains(msg, 'muk') and Player(cid):getStorageValue(65024) < 1 then
		selfSay('Bueno, ella sigue quejandose todo el tiempo de que no le gusta, de como huele, etc... Pero no entiende lo {fuerte} que es en realidad..', cid)
	elseif msgcontains(msg, 'fuerte') and Player(cid):getStorageValue(65024) < 1 then
		selfSay('Si, pero ella insiste en que quiere un Pokemon {hada} ahora, ni siquiera se que hacer con este Muk.', cid)
	elseif msgcontains(msg, 'hada') and Player(cid):getStorageValue(65024) < 1 then
		selfSay('Realmente cambiarias un Pokemon hada por Muk?', cid)
	elseif (msgcontains(msg, 'yes') or msgcontains(msg, 'si'))  and Player(cid):getStorageValue(65024) < 1 then
		selfSay('Que pokemon te gustaria entregar?', cid)
		npcHandler.topic[cid] = 1
	elseif msg and npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65024) < 1 then
		local player = Player(cid)
		local monsterType = MonsterType(msg:lower())
		if monsterType and (monsterType:getRaceName() == "fairy" or monsterType:getRace2Name() == "fairy") then
			local balls = player:getPokeballs()
			for i=1, #balls do
				local ball = balls[i]
				local name = firstToUpper(ball:getSpecialAttribute("pokeName"))
				local teratype = ball:getSpecialAttribute("teraType") or 0
				if name == msg then
					local isBallBeingUsed = ball:getSpecialAttribute("isBeingUsed")
					if isBallBeingUsed and isBallBeingUsed == 1 then
						selfSay('Lo siento, No es posible mientras se usa el Pokemon', cid)
						return true
					end
					if ball:remove() then
						selfSay('Obrigado, cuide bem do Muk, acredito que seja importante um pokemon ser amado!', cid)
						doAddPokeball(player:getId(), "Alolan Muk", 1, 0, getBallKey(ball:getId()), false, 0, teratype)
						player:giveQuestPrize(65024)
						return true
					end
					return true
				end
			end
			selfSay('No me trajiste un pokemon hada, vuelve cuando traigas uno.', cid)
			npcHandler:releaseFocus(cid)
		end
	else
		selfSay('Cuida bien de Muk por mi!', cid)
		npcHandler:releaseFocus(cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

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
	elseif msgcontains(msg, 'dugtrio') and Player(cid):getStorageValue(65020) < 1 then
		selfSay('No podrias bajar a esta cueva y {capturar} un Sandslash por mi? Tengo miedo de la oscuridad...', cid)
	elseif (msgcontains(msg, 'capturar') or msgcontains(msg, 'yes') or msgcontains(msg, 'si')) and Player(cid):getStorageValue(65020) < 1 then
		selfSay('Muchas gracias, estare esperando que regreses con el {Sandslash}.', cid)
		npcHandler.topic[cid] = 1
	elseif msgcontains(msg, 'sandslash') and npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65020) < 1 then
		local player = Player(cid)
		local monsterType = MonsterType("sandslash")
		if monsterType then
			local balls = player:getPokeballs()
			for i=1, #balls do
				local ball = balls[i]
				local name = firstToUpper(ball:getSpecialAttribute("pokeName"))
				local teratype = ball:getSpecialAttribute("teraType") or 0
				if name == "Sandslash" then
					local isBallBeingUsed = ball:getSpecialAttribute("isBeingUsed")
					if isBallBeingUsed and isBallBeingUsed == 1 then
						selfSay('Sorry, not possible while using the Pokemon.', cid)
						return true
					end
					if ball:remove() then
						selfSay('Que? No sale el Sandslash de aqui del hielo? bueno, una promesa es una promesa, aqui esta Dugtrio.', cid)
						doAddPokeball(player:getId(), "Alolan Dugtrio", 1, 0, getBallKey(ball:getId()), false, 0, teratype)
						player:giveQuestPrize(65020)
						return true
					end
					return true
				end
			end
			selfSay('No me trajiste un Sandslash, vuelve cuando traigas uno.', cid)
			npcHandler:releaseFocus(cid)
		end
	else
		selfSay('Cuida bien de Dugtrio por mi!', cid)
		npcHandler:releaseFocus(cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

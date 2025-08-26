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
		selfSay('Okay entonces hasta luego.', cid)
		npcHandler:releaseFocus(cid)
	elseif msgcontains(msg, 'ninetales') and Player(cid):getStorageValue(65018) < 1 then
		selfSay('Que? Nunca has visto un Ninetales de Alola? Son hermosos, son blancos como la nieve y tienen el tipo hielo/hada. No me importaria {intercambiar} uno contigo.', cid)
	elseif msgcontains(msg, 'intercambiar') and Player(cid):getStorageValue(65018) < 1 then
		selfSay('Y por supuesto, no sin que antes me demuestres que eres un gran fan de los Ninetales. Tienes el {registro} y la {captura} de Ninetales?', cid)
	elseif (msgcontains(msg, 'registro') or msgcontains(msg, 'captura')) and Player(cid):getStorageValue(65018) < 1 then
		if Player(cid):getStorageValue(180564038) >= 1 and Player(cid):getStorageValue(180567038) >= 0 then
			selfSay('Wow, Realmente eres un gran fanatico de Ninetales. Bueno, estoy dispuesto a intercambiar contigo, solo traeme un {Arcanine} e intercambiaremos.', cid)
			npcHandler.topic[cid] = 1
		else
			selfSay('Parece que aun no eres un gran fan de Ninetales, vuelve cuando tengas el registro y su captura.', cid)
			npcHandler:releaseFocus(cid)
		end
	elseif msgcontains(msg, 'arcanine') and npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65018) < 1 then
		local player = Player(cid)
		local monsterType = MonsterType("arcanine")
		if monsterType then
			local balls = player:getPokeballs()
			for i=1, #balls do
				local ball = balls[i]
				local name = firstToUpper(ball:getSpecialAttribute("pokeName"))
				local teratype = ball:getSpecialAttribute("teraType") or 0
				if name == "Arcanine" then
					local isBallBeingUsed = ball:getSpecialAttribute("isBeingUsed")
					if isBallBeingUsed and isBallBeingUsed == 1 then
						selfSay('Sorry, not possible while using the Pokemon.', cid)
						return true
					end
					if ball:remove() then
						selfSay('Gracias, siempre me gusto mucho Arcanine, pero nunca fui lo suficientemente fuerte como para intentar capturar uno. Disfruta de tus Ninetales!', cid)
						doAddPokeball(player:getId(), "Alolan Ninetales", 1, 0, getBallKey(ball:getId()), false, 0, teratype)
						player:giveQuestPrize(65018)
						return true
					end
					return true
				end
			end
			selfSay('No me trajiste un Arcanine, vuelve cuando traigas uno.', cid)
			npcHandler:releaseFocus(cid)
		end
	elseif Player(cid):getStorageValue(65018) >= 1 then
		selfSay('Cuida bien de Ninetales por mi!', cid)
		npcHandler:releaseFocus(cid)
	else
		selfSay('No entendi puede repetirlo?', cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

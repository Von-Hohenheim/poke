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
	elseif msgcontains(msg, 'gatos') and Player(cid):getStorageValue(65021) < 1 then
		selfSay('A-ha! ¡Lo sabia, nunca cometo errores! ¿Podrias ayudarme con un {favor}?', cid)
	elseif msgcontains(msg, 'favor') and Player(cid):getStorageValue(65021) < 1 then
		selfSay('Podrias traerme algunos articulos? Te dare una recompensa si aceptas!', cid)
	elseif msgcontains(msg, 'yes') and Player(cid):getStorageValue(65021) < 1 then
		selfSay('Vale, necesito 100 {wool ball}s para mis gatos, jaja. Avisame cuando los traigas.', cid)
		npcHandler.topic[cid] = 1
	elseif msgcontains(msg, 'wool ball') and npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65021) < 1 then
		local player = Player(cid)
		if Player(cid):removeItem('wool ball', 100) then
			selfSay('Gracias, necesitaba mucho estos wool balls, las persianas se me acabaron muy rapido. ¡Ah, por supuesto, tu recompensa! Aqui tienes un persa de otra region, ¡te garantizo que no encontraras otro aqui!', cid)
			Player(cid):giveQuestPrize(65021)
			return true
		else
			selfSay('No trajiste 100 {wool ball}s Para mi, vuelve cuando lo traigas.', cid)
			npcHandler:releaseFocus(cid)
		end
	else
		selfSay('Cuida bien del persa por mi!', cid)
		npcHandler:releaseFocus(cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

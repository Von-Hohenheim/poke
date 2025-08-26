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
	elseif msgcontains(msg, 'descubrimientos') and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Sabias que el golem de Alola es de un tipo diferente al golem que tenemos aqui?', cid)
	elseif (msgcontains(msg, 'yes') or msgcontains(msg, 'si')) and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Bueno, ya que sabes sobre el golem de alola, deberias saber sobre los otros pokemons de alola. Respondes un {quiz} y te dare un Alola Golem?', cid)
	elseif msgcontains(msg, 'quiz') and Player(cid):getStorageValue(65023) < 1 then
		selfSay('¿A que Pokemon de Kanto se le cambio el tipo a planta/dragon en Alola?', cid)
	elseif msgcontains(msg, 'Exeggutor') and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Correcto! ¿Que habilidad hace que Alola Marowak sea inmune al daño electrico?', cid)
	elseif msgcontains(msg, 'Lightning Rod') and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Correcto! ¿A que pajaro legendario de Kanto se le cambio el tipo a psiquico/volador en Alola?', cid)
		npcHandler.topic[cid] = 1
	elseif (msgcontains(msg, 'ninguno') or msgcontains(msg, 'none')) and npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Correcto! Vaya, realmente sabes todo sobre Alola. Aqui esta Alola Golem!!', cid)
		Player(cid):giveQuestPrize(65023)
		npcHandler:releaseFocus(cid)
	elseif npcHandler.topic[cid] == 1 and Player(cid):getStorageValue(65023) < 1 then
		selfSay('Incorreto, intente de nuevo!', cid)
		npcHandler:releaseFocus(cid)
	elseif Player(cid):getStorageValue(65023) >= 1 then
		selfSay('Cuida bien de Golem por mi!', cid)
		npcHandler:releaseFocus(cid)
	else
		selfSay('No entendi, puedes repetir?', cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

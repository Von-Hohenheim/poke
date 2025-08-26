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
		selfSay('...', cid)
		npcHandler:releaseFocus(cid)
	elseif (msgcontains(msg, 'ayuda') or msgcontains(msg, 'help') or msgcontains(msg, 'mission')) and Player(cid):getStorageValue(65033) < 1 then
		selfSay('Solo soy un {espiritu} condenado a quedarme aqui por el resto de la eternidad.', cid)
	elseif msgcontains(msg, 'espiritu') and Player(cid):getStorageValue(65033) < 1 then
		selfSay('Mi barco se hundio aqui hace mucho tiempo, hoy dedico mi tiempo a ofrecer {recompensas} a aventureros experimentados.', cid)
	elseif msgcontains(msg, 'recompensas') and Player(cid):getStorageValue(65033) < 1 then
		selfSay('Doy recompensas a los jugadores que tengan un registro de todos los pokemons raros que provienen de la pesca y tengan un nivel de pesca de 105, ¿cumples con estos requisitos?', cid)
	elseif (msgcontains(msg, 'yes') or msgcontains(msg, 'si')) and Player(cid):getStorageValue(65033) < 1 then
		local dexneed = {"Greninja", "Primarina", "Crawdaunt", "Sharpedo", "Whiscash", "Relicanth", "Walrein", "Uxie", "Azelf", "Mesprit", "Kyogre", "Frogadier", "Brionne", "Gastrodon", "Gorebyss", "Huntail", "Floatzel", "Froakie", "Popplio", "Bibarel", "Lumineon", "Luvdisc", "Magikarp"}
		for i = 1, #dexneed do
			if Player(cid):getStorageValue(180567000 + MonsterType(dexneed[i]):dexEntry()) < 0 then
				selfSay('No tienes registrados en tu pokedex los pokemones raros de la pesca.', cid)
				npcHandler:releaseFocus(cid)
			end
		end
		if Player(cid):getSkillLevel(SKILL_FISHING) < 105 then
			selfSay('No tienes el nivel de pesca necessario.', cid)
			npcHandler:releaseFocus(cid)
		end
		player:giveQuestPrize(65033)
		selfSay('Tienes mucha experiencia, toma este regalo.', cid)
		npcHandler:releaseFocus(cid)
	else
		selfSay('...', cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

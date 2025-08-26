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
	
	if msgcontains(msg, 'bye') or msgcontains(msg, 'no') or msgcontains(msg, 'nao') then
		selfSay('Talvez en otro momento.', cid)
		npcHandler:releaseFocus(cid)
	elseif msgcontains(msg, 'aventurar') or msgcontains(msg, 'yes') or msgcontains(msg, 'si') then
		selfSay('El costo para ingresar a la {zona de distorsion} es de 500 tokens, solo puedes volar alli si eres premium; de lo contrario, usa surf, quieres ingresar de todos modos?', cid)
	elseif msgcontains(msg, 'yes') or msgcontains(msg, 'si') or msgcontains(msg, 'zona de distorsion') then
		if Player(cid):removeTokens(500) then
			Player(cid):teleportTo(Position(2577, 60, 7))
			npcHandler:releaseFocus(cid)
		else
			selfSay('No tienes 500 tokens para pagar este viaje.', cid)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

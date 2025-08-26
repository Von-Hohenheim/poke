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
	if getGlobalStorageValue(3000) == "close" then
		selfSay('No trabajamos hoy, vuelva a consultar los siguientes dias: {viernes} o {sabado}. A las {11:00} o a las {21:00}. ', cid)
		npcHandler:releaseFocus(cid)
	end
	
	if msgcontains(msg, 'bye') or msgcontains(msg, 'no') or msgcontains(msg, 'nao') then
		selfSay('Talvez en otro momento.', cid)
		npcHandler:releaseFocus(cid)
	elseif msgcontains(msg, 'registrar') then
		selfSay('Para participar en el evento, simplemente quedate dentro del cuadrado marcado y espera a que comience el evento. Recuerda, no hay reanimaciones ni pociones ahi, ¿eh?', cid)
		npcHandler:releaseFocus(cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

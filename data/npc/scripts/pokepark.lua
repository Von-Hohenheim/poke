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
	elseif msgcontains(msg, 'registrar') then
		selfSay('El costo para ingresar al PokePark es 1 {pokepark ticket}, Estas seguro de que quieres entrar?', cid)
	elseif msgcontains(msg, 'pokepark ticket') then
		if Player(cid):getItemCount(39142) >= 1 and Player(cid):removeItem(39142, 1) then
			Player(cid):teleportTo(Position(942, 1725, 13))
			Player(cid):addItem(39132, 50)
			local condition = Condition(CONDITION_PARK)
			condition:setTicks(-1)
			Player(cid):addCondition(condition)
			npcHandler:releaseFocus(cid)
		else
			selfSay('No tienes entradas para PokePark, puedes comprar entradas para Pokepark en nuestra tienda o ganarlos en dungeons.', cid)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

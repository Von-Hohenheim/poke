local priceTokens = 1000
local levelMinimum = 100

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
	elseif msgcontains(msg, 'sell') or msgcontains(msg, 'buy') or msgcontains(msg, 'comprar') or msgcontains(msg, 'vender') or msgcontains(msg, 'help') then
		selfSay('Has decidido que destino seguir? Puedo ayudarte a convertirte en {hunter}, {catcher}, {healer}, {blocker} o {explorer}.', cid)
	elseif msgcontains(msg, 'hunter') then
		selfSay('Estas seguro de que quieres convertirte en hunter? el precio de ese curso es de ' .. priceTokens .. ' tokens!', cid)
		npcHandler.topic[cid] = 1
	elseif msgcontains(msg, 'catcher') then
		selfSay('Estas seguro de que quieres convertirte en catcher? el precio de ese curso es de ' .. priceTokens .. ' tokens!', cid)
		npcHandler.topic[cid] = 2
	elseif msgcontains(msg, 'healer') then
		selfSay('Estas seguro de que quieres convertirte en healer? el precio de ese curso es de ' .. priceTokens .. ' tokens!', cid)
		npcHandler.topic[cid] = 3
	elseif msgcontains(msg, 'blocker') then
		selfSay('Estas seguro de que quieres convertirte en blocker? el precio de ese curso es de ' .. priceTokens .. ' tokens!', cid)
		npcHandler.topic[cid] = 4
	elseif msgcontains(msg, 'explorer') then
		selfSay('Estas seguro de que quieres convertirte en explorer? el precio de ese curso es de ' .. priceTokens .. ' tokens!', cid)
		npcHandler.topic[cid] = 5
	elseif (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) and npcHandler.topic[cid] == 1 then
		local player = Player(cid)
		if player:getLevel() >= levelMinimum then		
		if player:removeTokens(priceTokens) then
			selfSay('Felicidades! Aprovecha al maximo tu nueva profesion.', cid)
			player:setVocation("Hunter")
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		else
			selfSay('no tienes suficientes tokens para pagar!', cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end

		else
			selfSay('Lo siento, necesitas tener al menos nivel ' .. levelMinimum .. ".", cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	elseif (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) and npcHandler.topic[cid] == 2 then
		local player = Player(cid)
		if player:getLevel() >= levelMinimum then		
			if player:removeTokens(priceTokens) then
				selfSay('Felicidades! Aprovecha al maximo tu nueva profesion.', cid)
				player:setVocation("Catcher")
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			else
				selfSay('no tienes suficientes tokens para pagar!', cid)
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			end
		else
			selfSay('Lo siento, necesitas tener al menos nivel ' .. levelMinimum .. ".", cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	elseif (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) and npcHandler.topic[cid] == 3 then
		local player = Player(cid)
		if player:getLevel() >= levelMinimum then
			if player:removeTokens(priceTokens) then
				selfSay('Felicidades! Aprovecha al maximo tu nueva profesion.', cid)
				player:setVocation("Healer")
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			else
				selfSay('no tienes suficientes tokens para pagar!', cid)
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			end
		else
			selfSay('Lo siento, necesitas tener al menos nivel ' .. levelMinimum .. ".", cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	elseif (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) and npcHandler.topic[cid] == 4 then
		local player = Player(cid)
		if player:getLevel() >= levelMinimum then		
			if player:removeTokens(priceTokens) then
				selfSay('Felicidades! Aprovecha al maximo tu nueva profesion.', cid)
				player:setVocation("Blocker")
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			else
				selfSay('no tienes suficientes tokens para pagar!', cid)
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			end
		else
			selfSay('Lo siento, necesitas tener al menos nivel ' .. levelMinimum .. ".", cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	elseif (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) and npcHandler.topic[cid] == 5 then
		local player = Player(cid)
		if player:getLevel() >= levelMinimum then		
			if player:removeTokens(priceTokens) then
				selfSay('Felicidades! Aprovecha al maximo tu nueva profesion.', cid)
				player:setVocation("Explorer")
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			else
				selfSay('no tienes suficientes tokens para pagar!', cid)
				npcHandler.topic[cid] = 0
				npcHandler:releaseFocus(cid)
			end
		else
			selfSay('Lo siento, necesitas tener al menos nivel ' .. levelMinimum .. ".", cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

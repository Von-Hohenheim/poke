local pokemon
local price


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
	elseif msgcontains(msg, 'daycare') then
		selfSay('Bueno, contratamos a un entrenador profesional para capturar todos los Pokemon por nosotros, para que podamos producir cualquier huevo de Pokemon con nuestros Dittos. Nuestros huevos son especiales, los pokemon que nacen de ellos ya nacen en su forma evolucionada, aun no sabemos por que. Para producir un huevo, solo dime el {nombre} del pokemon que quieres.', cid)
	elseif MonsterType(msg) and not isInArray({"ditto", "smeargle"}, msg:lower()) and not isInArray(legendaryPokemons, firstToUpper(msg)) and not string.find(msg, "Mega ") then
		pokemon = firstToUpper(msg)
		local monsterType = MonsterType(pokemon)
		-- price = math.abs(((monsterType:getHealth()/100) + (monsterType:getBaseSpeed() - 100) + monsterType:getMeleeDamage(self) + monsterType:getDefense() + monsterType:getMoveMagicAttackBase() + monsterType:getMoveMagicDefenseBase())* 12 - 1900)
		price = math.abs(((monsterType:getHealth()/100) + (monsterType:getBaseSpeed() - 100) + monsterType:getMeleeDamage(self) + monsterType:getDefense() + monsterType:getMoveMagicAttackBase() + monsterType:getMoveMagicDefenseBase())* 1000 - 1900)
		selfSay('Para producir un huevo '..msg..', Costara: '..price..' gold coins cada uno, ¿te gustaría continuar?', cid)
		npcHandler.topic[cid] = 1
	elseif npcHandler.topic[cid] == 1 and (msgcontains(msg, 'si') or msgcontains(msg, 'yes')) then
		local player = Player(cid)
		if player:removeMoney(price) then
			local egg = player:addItem(36570, 1, false)
			egg:setSpecialAttribute("eggname", pokemon)
			egg:setSpecialAttribute("steps", 0)
		else
			selfSay('No tienes el dinero necesario!', cid)
			npcHandler.topic[cid] = 0
			npcHandler:releaseFocus(cid)
		end
	else
		selfSay('Disculpa, no entendi.', cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
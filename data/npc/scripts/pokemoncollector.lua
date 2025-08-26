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
		selfSay('Nos vemos luego.', cid)
		npcHandler:releaseFocus(cid)
	elseif msgcontains(msg, 'name') or msgcontains(msg, 'sell') or msgcontains(msg, 'buy') then
		selfSay('Solo di el nombre del pokemon que quieres venderme.', cid)
	else
		local player = Player(cid)
		local monsterType = MonsterType(msg)
		if msgcontains(msg, 'Mega')  then
			selfSay('No compro mega pokemons, debes venderlos al Mega Collector, en el piso superior.', cid)
		end
		if monsterType then
			local balls = player:getPokeballs()
			for i=1, #balls do
				local ball = balls[i]
				local name = firstToUpper(ball:getSpecialAttribute("pokeName"))
				if name == msg then
					local isBallBeingUsed = ball:getSpecialAttribute("isBeingUsed")
					if isBallBeingUsed and isBallBeingUsed == 1 then
						selfSay('Lo sentimos, no es posible mientras usas el Pokemon.', cid)
						return true
					end
					local boost = ball:getSpecialAttribute("pokeBoost") or 0
					local level = ball:getSpecialAttribute("pokeLevel")
					local rawPrice = math.abs(((monsterType:getHealth()/100) + (monsterType:getBaseSpeed() - 100) + monsterType:getMeleeDamage(self) + monsterType:getDefense() +
monsterType:getMoveMagicAttackBase() + monsterType:getMoveMagicDefenseBase())* priceLinearSlope - priceLinearIntercept)
					local price = math.floor((rawPrice / 50) * level)
					if ball:remove() then
						selfSay('Toma ' .. price .. ' gold por ' .. name .. ', level ' .. level .. '. Thanks!', cid)
						player:addMoney(price)
						player:refreshPokemonBar({}, {})
					end
					return true
				end
			end
			selfSay('no tienes ese pokemon.', cid)
		else
			selfSay('no me gusta ese pokemon.', cid)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

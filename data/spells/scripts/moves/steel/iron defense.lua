function onCastSpell(creature, variant)
	local defense = Condition(CONDITION_DEFENSEPLUS)
	defense:setParameter(CONDITION_PARAM_TICKS, 10000)
	creature:addCondition(defense)
	creature:getPosition():sendMagicEffect(960)
	return true
end

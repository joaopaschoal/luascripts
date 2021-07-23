targetCreatures = { "rotworm", "carrion worm" }
minHealthPercentToStopAtk = 40

-- General Purpose Functions
function findStrInList(list, item)
  for _,v in pairs(list) do
    if v and item and v:lower() == item:lower() then
      return item
    end
  end
end

function getManaPercent()
	return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

function attackHighestHpCreature(module)
	attackRange = attackRange or 1
	local highestHpCreature = nil
	for _,c in Creature.iMonsters(attackRange) do
		if c:isAlive() and c:isOnScreen() and findStrInList(targetCreatures, c:Name()) then
			if not highestHpCreature or c:HealthPercent() > highestHpCreature:HealthPercent() then
				highestHpCreature = c
			end
		end
	end
	if highestHpCreature and not highestHpCreature:isTarget() then
		highestHpCreature:Attack()
	end
	module:Delay(800)
end

function stopAttackSingleHighHpCreature(module)
    local singleCreature = nil
	local monstersCount = 0
	for _,c in Creature.iMonsters() do
		if c:isAlive() and c:isOnScreen() and findStrInList(targetCreatures, c:Name()) then
			monstersCount = monstersCount + 1
			singleCreature = c
		end
	end
	if monstersCount == 1 and singleCreature:HealthPercent() > minHealthPercentToStopAtk then
		Self.StopAttack()
	end
	module:Delay(800)
end

Module.New("attackHighestHpCreature", attackHighestHpCreature, true)
Module.New("stopAttackSingleHighHpCreature", stopAttackSingleHighHpCreature, true)
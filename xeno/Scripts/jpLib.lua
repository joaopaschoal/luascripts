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

function travelToCity(placeToTravel)
	position = Self.Position()
	while (Self.DistanceFromPosition(position.x, position.y, position.z) < 5) do
		Self.SayToNpc({"hi", placeToTravel, "yes"}, 65)
		wait(2000)
	end
end

-- Supplies Functions
function getAllSupplies()
    local supplies = {}
	if (potions ~= nil) then
		for _,v in ipairs(potions) do 
			table.insert(supplies, v)
		end
	end
	if (runes ~= nil) then
		for _,v in ipairs(runes) do 
			table.insert(supplies, v)
		end
	end
	if (food ~= nil) then
		for _,v in ipairs(food) do 
			table.insert(supplies, v)
		end
	end
    return supplies
end

function isSuppliesBelowMin(supplies)
    supplies = supplies or getAllSupplies()
	for _,v in ipairs(supplies) do
		if (Self.ItemCount(Item.GetID(v["name"])) < v["min"]) then
			return true
		end
	end
	return false
end

function isSuppliesBelowMax(supplies)
	supplies = supplies or getAllSupplies()
	for _,v in ipairs(supplies) do
		if (Self.ItemCount(Item.GetID(v["name"])) < v["max"]) then
			return true
		end
	end
	return false
end

function buySupplies(supplies)
	supplies = supplies or getAllSupplies()
	for _,v in ipairs(supplies) do
		if (Self.ItemCount(Item.GetID(v["name"])) < v["max"]) then
			buyItems(Item.GetID(v["name"]), v["max"])
		end
	end
end

function calcMoneyToSupplies(supplies)
	supplies = supplies or getAllSupplies()
	moneyToWithdraw = 0
	for _,v in ipairs(supplies) do
		moneyToWithdraw = moneyToWithdraw + (math.max(v["max"] - Self.ItemCount(Item.GetID(v["name"])), 0) * v["cost"])
	end
	moneyToWithdraw = math.ceil(moneyToWithdraw)
	return moneyToWithdraw
end

function buyItems(itemId, count)
	wait(800)
	if (Self.ItemCount(itemId) < count) then
		Self.ShopBuyItem(itemId, (count - Self.ItemCount(itemId)))
		wait(200)
	end
end

function shopSellAllItemsFixed(itemId)
    local count = countInEquipment(itemId)
    while Self.ShopGetItemSaleCount(itemId) - count > 0 do
        Self.ShopSellItem(itemId, Self.ShopGetItemSaleCount(itemId) - count)
		wait(50)
    end
    return 1, 0
end

function countInEquipment(itemId)
    local count = 0
    local id = Item.GetItemIDFromDualInput(itemId)
    local slots = {Self.Head, Self.Armor, Self.Legs, Self.Feet, Self.Amulet, Self.Weapon, Self.Ring, Self.Shield, Self.Ammo}
    for i = 1, #slots do
        local slot = slots[i]()
        if (slot.id == id) then
            count = count + math.max(slot.count, 1)
        end
    end
 
    return count
end

-- Module Functions:
function organizeSupplies(module)
	local supplies = getAllSupplies()
	local bp1 = Container(mainBP)
	for spot, item in bp1:iItems() do
		for _,v in ipairs(supplies) do
			if (Item.GetID(v["name"]) == item.id and not Item.isFood(item.id)) then
				bp1:MoveItemToContainer(spot, Container.New(suppliesBP):Index())
				break
			end
			module:Delay(200)
		end
	end
	module:Delay(1000)
end

function keepManaHigh(module)
	minManaPercent = minManaPercent or 99
	monsterCount = getMonsterCount()
	if (getManaPercent() < minManaPercent and monsterCount == 0) then
		Walker.Stop()
		while (getManaPercent() < minManaPercent) do
			Self.UseItemWithMe(Item.GetID(manaPotion))
			module:Delay(200)
		end
		Walker.Start()
	end
	module:Delay(1000)
end

function useCoins(module)  
	local goldId = 3031
	local platinumId = 3035
    local cont = Container.GetFirst()
    while (cont:isOpen()) do
        for spot = 0, cont:ItemCount() do
            local item = cont:GetItemData(spot)
            if ((item.id == goldId or item.id == platinumId) and item.count == 100) then
				cont:UseItem(spot, True)
            end
			module:Delay(200)
        end
        cont = cont:GetNext()
    end
	module:Delay(1000)
end

function summon(module)
	if Self.Mana() >= summonMana then
	    Self.Cast(summonSpell)
		module:Delay(1000)
		hasSummoned = false
		for i = CREATURES_LOW, CREATURES_HIGH do
			local creature = Creature.GetFromIndex(i)
			if creature:isValid() and creature:ID() ~= Self.ID() then
				if creature:isOnScreen() and creature:isVisible() and creature:isAlive() then
					local name = creature:Name()
					if creature:Name():lower() == summonName then
						hasSummoned = true
					end
				end
			end
		end
		if hasSummoned then
			module:Delay(5 * 60 * 1000)
		end
	end
	module:Delay(10 * 1000)
end

function dropVials(module)
	pos = Self.Position()
	Self.DropFlasks(pos.x, pos.y, pos.z)
	module:Delay(5 * 60 * 1000)
end

function getMonsterCount(monsterList, range)
    monsterList = monsterList or {}
    local count = 0
    for i = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(i)
        if (creature:isValid()) and creature:ID() ~= Self.ID() and not creature:isPlayer() then
            if (creature:isOnScreen() and creature:isVisible() and creature:isAlive()) then
				if (not flgSummon or not summonName or creature:Name():lower() ~= summonName:lower()) and (not range or creature:DistanceFromSelf() <= range) then
					if(#monsterList == 0) then
						count = count + 1
					elseif (findStrInList(monsterList, creature:Name())) then
						count = count + 1
					end
				end
            end
        end
    end
    return count
end

function equipSoftBoots(module)
    if (getManaPercent() <= manaToUp) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0 and Self.isInPz() == false) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (getManaPercent() >= manaToUp) or (Self.Feet().id == 6530) and (Self.Feet().id ~= Item.GetID(NormalBoots)) then
        Self.Equip(Item.GetID(normalBoots), "feet")
        module:Delay(1000)
    end
    if Self.isInPz() then
        Self.Equip(Item.GetID(normalBoots), "feet")
    end
end
 
function attackHighestHpCreature(module)
	attackRange = attackRange or 4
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

function castUtitoTempo(module)
	local monsterCount = getMonsterCount(targetCreatures, 1)
	if (monsterCount >= utitoMinCreatures and Self.CanCastSpell("utito tempo") and (not utitoEndTime or os.time() > utitoEndTime)) then
		Self.Cast("utito tempo")
		utitoEndTime = os.time() + 10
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

function castSpellWhenManaFull(module)
	if (getManaPercent() > 99) then
		Self.Cast(spellWhenManaFull)
	end
	module:Delay(500)
end

Module.New("attackHighestHpCreature", attackHighestHpCreature, false)
Module.New("stopAttackSingleHighHpCreature", stopAttackSingleHighHpCreature, false)
Module.New("equipSoftBoots", equipSoftBoots, false)
Module.New("useCoins", useCoins, false)
Module.New("dropVials", dropVials, false)
Module.New("keepManaHigh", keepManaHigh, false)
Module.New("castSpellWhenManaFull", castSpellWhenManaFull, false)
Module.New("castUtitoTempo", castUtitoTempo, false)
Module.New("summon", summon, false)
Module.New("organizeSupplies", organizeSupplies, false)
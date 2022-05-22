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

function getHPPercent()
	return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end

function openDoor(direction)
	local doorPos = Self.Position()
	local maxAttempts = 20
	if (direction == NORTH) then
		doorPos.y = doorPos.y - 1
	elseif (direction == SOUTH) then
		doorPos.y = doorPos.y + 1
	elseif (direction == WEST) then
		doorPos.x = doorPos.x - 1
	elseif (direction == EAST) then
		doorPos.x = doorPos.x + 1
	end
	local attempts = 0
	while ((Self.Position().x ~= doorPos.x or Self.Position().y ~= doorPos.y) and attempts < maxAttempts) do
		Self.UseDoor(doorPos.x, doorPos.y, doorPos.z)
		sleep(200)
		Self.Step(direction)
		attempts = attempts + 1
	end
end

function follow(name, durationMs)
	durationMs = durationMs or nil
	for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				if (creature:isPlayer() or creature:isNpc()) and creature:Name():lower() == name:lower() and not creature:isFollowed() then
					creature:Follow()
					if (durationMs) then
						sleep(durationMs)
						Self.StopFollow()
					end
				end
			end
		end
	end
end


function travelToCity(placeToTravel)
	position = Self.Position()
	while (Self.DistanceFromPosition(position.x, position.y, position.z) < 5) do
		Self.SayToNpc({"hi", placeToTravel, "yes"}, 65)
		wait(2000)
	end
end

function splitStr(inputStr, separator)
	if separator == nil then
		separator = "%s"
	end
	local t = {}
	for str in string.gmatch(inputStr, "([^"..separator.."]+)") do
			table.insert(t, str)
	end
	return t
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
	if (ammo ~= nil) then
		for _,v in ipairs(ammo) do 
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

function shopSellAllItemsFixed(item)
    local count = countInEquipment(item)
    while Self.ShopGetItemSaleCount(item) - count > 0 do
        Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item) - count)
		wait(50)
    end
    return 1, 0
end

function sellLoot(itemsToSell)
	Self.SayToNpc({ "hi", "trade"}, 65)
	sleep(500)
	for key, itemToSell in pairs(itemsToSell) do 
		shopSellAllItemsFixed(itemToSell)
		sleep(500)
	end
end

function sellEmptyFlasks()
	Self.SayToNpc({ "hi", "trade"}, 65)
	sleep(500)
	shopSellAllItemsFixed(285)
	sleep(500)
	shopSellAllItemsFixed(284)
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

function detectVoc()
	local startMana = Self.Mana()
	Self.Cast("utani tempo hur")
	wait(200)
	if (Self.Mana() < startMana) then
		return "knight"
	end
	Self.Cast("exana mort")
	wait(200)
	if (Self.Mana() < startMana) then
		return "paladin"
	end
	Self.Cast("exana flam")
	wait(200)
	if (Self.Mana() < startMana) then
		return "druid"
	end
	Self.Cast("utani gran hur")
	wait(200)
	if (Self.Mana() < startMana) then
		return "sorcerer"
	end
	
end

-- Module Functions:
function organizeSupplies(module)
	local supplies = getAllSupplies()
	local bp1 = Container(mainBP)
	for spot, item in bp1:iItems() do
		for _,v in ipairs(supplies) do
			if (Item.GetID(v["name"]) == item.id and not Item.isFood(item.id)) then
				local targetBp = suppliesBP
				if ammoBP and item.id == Item.GetID("crystalline arrow") then
					targetBp = ammoBP
				end
				if v["bp"] then
					targetBp = v["bp"]
				end
				bp1:MoveItemToContainer(spot, Container.New(targetBp):Index())
				module:Delay(500)
				break
			end
		end
		if ((item.id == 3031 or item.id == 3035 or item.id == 3043) and goldBP) then
			bp1:MoveItemToContainer(spot, Container.New(goldBP):Index())
			module:Delay(500)
			break
		end
		module:Delay(200)
	end
	module:Delay(1000)
end

function keepManaHigh(module)
	minManaPercent = minManaPercent or 99
	monsterCount = getMonsterCount()
	if (getManaPercent() < minManaPercent and monsterCount == 0) then
		print("Filling mana up to "..minManaPercent.."%")
		Walker.Stop()
		while (getManaPercent() < minManaPercent) do
			Self.UseItemWithMe(Item.GetID(manaPotion))
			module:Delay(1000)
		end
		Walker.Start()
	end
	module:Delay(400)
end

function keepHPHigh(module)
	minHPPercent = minHPPercent or 99
	monsterCount = getMonsterCount()
	if (getHPPercent() < minHPPercent and monsterCount == 0) then
		print("Filling HP up to "..minHPPercent.."%")
		Walker.Stop()
		while (getHPPercent() < minHPPercent) do
			Self.Cast(healSpell)
			module:Delay(1000)
		end
		Walker.Start()
	end
	module:Delay(400)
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
				module:Delay(450)
            end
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
	module:Delay(2 * 60 * 1000)
end

function equipSoftBoots(module)
	local softBootsId = 6529
	local softBootsWornId = 6530
	local softBootsInUseId = 3549
    if (getManaPercent() <= manaToUp) and (Self.Feet().id ~= softBootsInUseId) and (Self.ItemCount(softBootsId) > 0 and Self.isInPz() == false) then
        Self.Equip(softBootsId, "feet")
        module:Delay(1000)
    elseif (getManaPercent() >= manaToUp) or (Self.Feet().id == softBootsWornId) and (Self.Feet().id ~= Item.GetID(normalBoots)) then
        Self.Equip(Item.GetID(normalBoots), "feet")
        module:Delay(1000)
    end
    if Self.isInPz() then
        Self.Equip(Item.GetID(normalBoots), "feet")
		module:Delay(1000)
    end
	module:Delay(500)
end

function emergencyEquip(module)
	-- global params: emergencyItemId, placeToEquip, emergencyTrigger, hpToEquip, hpToDequip, creaturesToEquip, creaturesToDequip, bpToDequip, targetCreatures
	local mightRingId = 3048
	emergencyItemId = emergencyItemId or mightRingId
	emergencyItemUsingId = emergencyItemUsingId or emergencyItemId
	placeToEquip = placeToEquip or "ring"
	emergencyTrigger = emergencyTrigger or "lowhp"
	hpToEquip = hpToEquip or 30
	hpToDequip = hpToDequip or 75
	creaturesToEquip = creaturesToEquip or 6
	creaturesToDequip = creaturesToDequip or 3
	bpToDequip = bpToDequip or mainBP
	
	
	local monsterCount = getMonsterCount(targetCreatures, 2)
	local equipedItemId = placeToEquip == "amulet" and Self.Amulet().id or Self.Ring().id
	local currentManaPct = getManaPercent()
    if (
		((emergencyTrigger == "lowhp" and getHPPercent() <= hpToEquip) or (emergencyTrigger == "trapped" and monsterCount >= creaturesToEquip))
			and equipedItemId ~= emergencyItemUsingId
			and Self.ItemCount(emergencyItemId) > 0
			and not Self.isInPz()
	) then
        Self.Equip(emergencyItemId, placeToEquip)
		useItemEndTime = os.time() + 1
        module:Delay(1000)
    elseif (
		(((emergencyTrigger == "lowhp" and getHPPercent() >= hpToDequip) or (emergencyTrigger == "trapped" and (monsterCount <= creaturesToDequip or currentManaPct <= 25))) and equipedItemId == emergencyItemUsingId and (useItemEndTime == nil or os.time() > useItemEndTime)) or Self.isInPz()
	) then
        Self.Dequip(placeToEquip, Container.New(bpToDequip))
        module:Delay(1000)
    end
	module:Delay(350)
end
 
function attackHighestHpCreature(module)
	-- global params: attackRange, targetCreatures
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

function attackClosestCreature(module)
	-- global params: targetCreatures
	local closestCreature = nil
	for _,c in Creature.iMonsters() do
		if c:isAlive() and c:isOnScreen() and findStrInList(targetCreatures, c:Name()) then
			if not closestCreature or c:DistanceFromSelf() < closestCreature:DistanceFromSelf() then
				closestCreature = c
			end
		end
	end
	if closestCreature and not closestCreature:isTarget() then
		closestCreature:Attack()
	end
	module:Delay(800)
end

function castUtitoTempo(module)
	-- global params: targetCreatures, utitoMinCreatures
	local monsterCount = getMonsterCount(targetCreatures, 1)
	if (monsterCount >= utitoMinCreatures and Self.CanCastSpell("utito tempo") and (not utitoEndTime or os.time() > utitoEndTime)) then
		Self.Cast("utito tempo")
		utitoEndTime = os.time() + 10
	end
	module:Delay(900)
end

function castUturaMasSio(module)
	if (Self.CanCastSpell("utura mas sio") and (not uturaEndTime or os.time() > uturaEndTime)) then
		Self.Cast("utura mas sio")
		uturaEndTime = os.time() + 120
	end
	module:Delay(10000)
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

function equipLastFromContainers(itemId, placeToEquip, amount)
	local amount = amount or 1
	local lastSlot = -1
	local bp = nil
	for i = 0, #Container.GetIndexes() - 1 do
		local c = Container.GetFromIndex(i)
		for s = 0, c:ItemCount() - 1 do
			if (itemId == c:GetItemData(s).id and s > lastSlot) then
				bp = c
				lastSlot = s
			end
		end
	end
	if (lastSlot >= 0) then
		bp:MoveItemToEquipment(lastSlot, placeToEquip)
	end
end

function makeDiamondArrows(module)
	local diamondArrowId = 25757
	if Self.Ammo().id == 0 then
		if Self.ItemCount(diamondArrowId) > 0 then
			--Self.Equip(diamondArrowId, "ammo", 100)
			equipLastFromContainers(diamondArrowId, "ammo", 100)
		else
			Self.Equip(Item.GetID(defaultArrow), "ammo", 10)
		end
	elseif Self.CanCastSpell("exevo gran con hur") and Self.ItemCount(Item.GetID(diamondArrowId)) < maxArrowAmount then
		Self.Say("exevo gran con hur")
	elseif Self.Ammo().id == Item.GetID(defaultArrow) and Self.ItemCount(diamondArrowId) > 0 then
		--Self.Equip(diamondArrowId, "ammo", 100)
		equipLastFromContainers(diamondArrowId, "ammo", 100)
	end
	module:Delay(1000)
end

function castSpellWhenManaFull(module)
	if (getManaPercent() > 99) then
		Self.Cast(spellWhenManaFull)
	end
	module:Delay(500)
end

function equipRing(module)
	bp1HasRing = false
	bp1 = Container(0)
    for spot, item in bp1:iItems() do
		if (item.id == Item.GetID(ringToEquip)) then
			if (Self.Ring().id == 0) then
				bp1:MoveItemToEquipment(spot, "ring")
				module:Delay(500)
			else
				bp1HasRing = true
			end
		end
	end

    for i = 0, #Container.GetIndexes() - 1 do
		local c = Container.GetFromIndex(i)
		if c:isOpen() and (c:Name():find("The") or c:Name():find("Demonic") or c:Name():find("Dead") or c:Name():find("Slain") or c:Name():find("Dissolved") or c:Name():find("Remains") or c:Name():find("Elemental")) then
			for s = 0, c:ItemCount() - 1 do
				if (Item.GetID(ringToEquip) == c:GetItemData(s).id) then
					if (Self.Ring().id == 0) then
						c:MoveItemToEquipment(s, "ring")
					elseif (not bp1HasRing) then
						c:MoveItemToContainer(s, bp1)
					end
					module:Delay(500)
				end
				
			end
		end
	end
    module:Delay(500)
end

function equipAmulet(module)
	bp1 = Container(0)
	bp1HasAmulet = false
    for spot, item in bp1:iItems() do
		if (item.id == Item.GetID(amuletToEquip)) then
			if (Self.Amulet().id == 0) then
				bp1:MoveItemToEquipment(spot, "amulet")
				module:Delay(500)
			else
				bp1HasAmulet = true
			end
		end
	end

    for i = 0, #Container.GetIndexes() - 1 do
		local c = Container.GetFromIndex(i)
		if c:isOpen() and (c:Name():find("The") or c:Name():find("Demonic") or c:Name():find("Dead") or c:Name():find("Slain") or c:Name():find("Dissolved") or c:Name():find("Remains") or c:Name():find("Elemental")) then
			for s = 0, c:ItemCount() - 1 do
				if (Item.GetID(amuletToEquip) == c:GetItemData(s).id) then
					if (Self.Amulet().id == 0) then
						c:MoveItemToEquipment(s, "amulet")
					elseif (not bp1HasAmulet) then
						c:MoveItemToContainer(s, bp1)
					end
					module:Delay(500)
				end
				
			end
		end
	end
    module:Delay(500)
end

Module.New("attackHighestHpCreature", attackHighestHpCreature, false)
Module.New("attackClosestCreature", attackClosestCreature, false)
Module.New("stopAttackSingleHighHpCreature", stopAttackSingleHighHpCreature, false)
Module.New("makeDiamondArrows", makeDiamondArrows, false)
Module.New("equipSoftBoots", equipSoftBoots, false)
Module.New("emergencyEquip", emergencyEquip, false)
Module.New("equipRing", equipRing, false)
Module.New("equipAmulet", equipAmulet, false)
Module.New("useCoins", useCoins, false)
Module.New("dropVials", dropVials, false)
Module.New("keepManaHigh", keepManaHigh, false)
Module.New("keepHPHigh", keepHPHigh, false)
Module.New("castSpellWhenManaFull", castSpellWhenManaFull, false)
Module.New("castUtitoTempo", castUtitoTempo, false)
Module.New("castUturaMasSio", castUturaMasSio, false)
Module.New("summon", summon, false)
Module.New("organizeSupplies", organizeSupplies, false)
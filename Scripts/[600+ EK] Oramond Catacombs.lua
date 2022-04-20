dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Backpack of Holding"
suppliesBP = "Grey backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"

----------- Supplies Setup -----------
potions = {
    { name = "mana potion", min = 300, max = 2200, cost = 50 },
	{ name = "ultimate health potion", min = 50, max = 400, cost = 310 }
}

----------- Healer Setup -----------
healthPotion = "ultimate health potion"
manaPotion = "mana potion"
flgKeepManaHigh = true
minManaPercent = 95
flgKeepHPHigh = true
minHPPercent = 98
healSpell = "exura ico"
flgCastSpellWhenManaFull = false
spellWhenManaFull = "utani hur"

----------- Soft Boots -----------
flgEquipSoftBoots = true
manaToUp = 70
normalBoots = "Cobra Boots"
flgEquipRing = true
ringToEquip = "Ring Of Healing"

----------- Food Setup -----------
flgWithdrawFood = false
foodDepotBox = 16
foodItem = "brown mushroom"
foodBPTarget = 0
foodAmount = 100

----------- Summon Setup -----------
flgSummon = false
summonName = "Skullfrost"
summonSpell = "utevo gran res eq"
summonMana = 1000

------------ Targeting --------------
targetCreatures = { "Demon", "Grim Reaper", "Metal Gargoyle" }
flgAttackHighestHpCreature = true
flgStopAttackSingleHighHpCreature = false
minHealthPercentToStopAtk = 40
attackRange = 1

------------ Utito Setup --------------
flgCastUtitoTempo = true
utitoMinCreatures = 2


------------ Sell Items Setup --------
flgSellItems = true
itemsSellToFlint = { "Metal Bat", "Alloy Legs" }
itemsSellToEdmund = { "Small Ruby", "Small Topaz", "Small Amethyst", "Small Emerald" }

--------- Weapon Switch Settings -----
flgSwitchWeapons = true
weapon1 = "Cobra Axe"
isWeapon1TwoHanded = false
weapon2 = "Falcon Battleaxe"
isWeapon2TwoHanded = true
shield = "Falcon Escutcheon"

----------- Extra Settings -----------
minCap = 200
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true
flgOrganizeSupplies = true

flgGoGiantRoom = true
--------------------------------------
--------------------------------------


Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Oramond Catacombs!")

wait(1000)

function onLabel(label)
	print(label)
	-- Check needs to resupply
	if (label == "CheckResupply") then
		Walker.ConditionalGoto(isSuppliesBelowMax(), "Resupply", "GoHunt")
		
	elseif (label == "ChkGoGiantRoom") then
		Walker.ConditionalGoto(not flgGoGiantRoom, "Leave4")
		
	elseif (label == "EnteredSpawn") then
		if (flgDropVials) then
			Module.Start("dropVials")
		end
		if (flgKeepManaHigh) then
			Module.Start("keepManaHigh")
		end
		if (flgKeepHPHigh) then
			Module.Start("keepHPHigh")
		end
		if (flgCastSpellWhenManaFull) then
			Module.Start("castSpellWhenManaFull")
		end
		if (flgSummon) then
			Module.Start("summon")
		end
		if (flgEquipSoftBoots) then
			Module.Start("equipSoftBoots")
		end
		if (flgEquipRing) then
			Module.Start("equipRing")
		end
		if (flgSwitchWeapons) then
			Module.Start("switchWeapons")
		end
		if (flgAttackHighestHpCreature) then
			Module.Start("attackHighestHpCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Start("stopAttackSingleHighHpCreature")
		end
		if (flgCastUtitoTempo) then
			Module.Start("castUtitoTempo")
		end
		
	elseif (label == "LeftSpawn") then
		if (flgDropVials) then
			Module.Stop("dropVials")
		end
		if (flgKeepManaHigh) then
			Module.Stop("keepManaHigh")
		end
		if (flgKeepHPHigh) then
			Module.Stop("keepHPHigh")
		end
		if (flgCastSpellWhenManaFull) then
			Module.Stop("castSpellWhenManaFull")
		end
		if (flgSummon) then
			Module.Stop("summon")
		end
		if (flgEquipSoftBoots) then
			Module.Stop("equipSoftBoots")
		end
		if (flgEquipRing) then
			Module.Stop("equipRing")
		end
		if (flgSwitchWeapons) then
			Module.Stop("switchWeapons")
		end
		if (flgAttackHighestHpCreature) then
			Module.Stop("attackHighestHpCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Stop("stopAttackSingleHighHpCreature")
		end
		if (flgCastUtitoTempo) then
			Module.Stop("castUtitoTempo")
		end

	
		
	-- Check while hunting
	elseif (label == "CheckKeepHunting") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave", "KeepHunting")
	elseif (label == "CheckKeepHunting1") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave1")
	elseif (label == "CheckKeepHunting2") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave2")
	elseif (label == "CheckKeepHunting3") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave3")
	elseif (label == "CheckKeepHunting4") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave4")
		
	
	elseif (label == "CheckStamina") then
		Walker.ConditionalGoto(Self.Stamina() <= minStamina, "Logout", "CheckResupply")
		
	elseif (label == "ChkSellItems") then
		Walker.ConditionalGoto(not flgSellItems, "DontSellItems")
	
	elseif (label == "Logout") then
		ExitClient:Delay(5000)
		
	elseif (label == "Backpacks") then
		Walker.Stop()
		print("Reseting Backpacks...")
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true}, {Item.GetID(stackBP), true}, {Item.GetID(rareBP), true}, {Item.GetID(goldBP), true})
		wait(1000)
		Walker.Start()
	
	elseif (label == "BankNPC") then
		print("Go Bank...")
		local moneyToWithdraw = calcMoneyToSupplies()
		
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (moneyToWithdraw > 0) then
			Self.SayToNpc({"withdraw " .. moneyToWithdraw, "yes"}, 65)   
		end  
		wait(1000)
		Walker.Start()
		
 	elseif (label == "PotionsNPC") then
		Walker.Stop()
		print("Buying potions...")
		sellEmptyFlasks()
		if (isSuppliesBelowMax(potions)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(potions)
		end
		Walker.Start()
		
	-- Buy Runes
 	elseif (label == "RunesNPC") then
		Walker.Stop()
		print("Buying runes...")
		if (isSuppliesBelowMax(runes)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(runes)
		end
		Walker.Start()
		
	-- Sell Items Flint
	elseif  (label == "SellItemsFlint") then
		sellLoot(itemsSellToFlint)
		
	-- Sell Items Edmund
	elseif  (label == "SellItemsEdmund") then
		sellLoot(itemsSellToEdmund)
		
	-- Withdraw Food
 	elseif (label == "WithdrawFood") then
		Walker.Stop()
		print("Withdrawing food...")
		local foodItemId = Item.GetID(foodItem)
		if (flgWithdrawFood and Self.ItemCount(foodItemId) < foodAmount) then
			Self.WithdrawItems(foodDepotBox, {foodItemId, foodBPTarget, (foodAmount - Self.ItemCount(foodItemId))})
		end
		Walker.Start()
		
	--Transfer Money
	elseif(label == "TransferMoney") then
		Walker.Stop()
		moneyInBp = Self.Money()
		manaInBP = Self.ItemCount(Item.GetID(_manaPotions))
		healthInBP = Self.ItemCount(Item.GetID(_healthPotions))
		allSupplies = getAllSupplies()
		huntCost = 0
		for _,v in ipairs(allSupplies) do
			supplyInBp = Self.ItemCount(Item.GetID(v["name"]))
			huntCost = huntCost + ((v["max"] - supplyInBp) * v["cost"])
		end
		transferAmount = moneyInBp - huntCost
		if (transferAmount > 0) then
			Self.SayToNpc({"hi", "deposit all", "yes", "transfer", tostring(transferAmount), "Cumpade Washingtom", "yes"}, 65)
		end
		Walker.Start()
	
	-- Wait if MonsterCount > 0
	elseif (label == "W8IfMonsterCount") then
		if (getMonsterCount() > 0) then
			wait(3*1000)
		end
		
		
	-- Walker Checks:	
	elseif (label == "Door1") then
		openDoor(NORTH)
	elseif (label == "Door2") then
		openDoor(SOUTH)
		
	elseif (label == "Door3") then
		openDoor(WEST)
	elseif (label == "Door4") then
		openDoor(EAST)
	
	-- Last onLabel end:
	end
end

function switchWeapons(module)
	local bp1 = Container(0)
	local demonCount = getMonsterCount({"Demon"}, 2)
	local grimReaperCount = getMonsterCount({"Grim Reaper"}, 2)
	local attempts = 0
	if (grimReaperCount > demonCount) then
		-- Equip Falcon Axe
		while (Self.Weapon().id ~= Item.GetID(weapon2) and (isWeapon2TwoHanded or Self.Shield().id ~= shield) and attempts < 10) do
			if (isWeapon2TwoHanded) then
				Self.Dequip('shield', bp1)
				module:Delay(100)
			end
			Self.Equip(weapon2, 'weapon')
			if (not isWeapon2TwoHanded) then
				Self.Equip(shield, 'shield')
				module:Delay(100)
			end
			sleep(500)
			attempts = attempts + 1
		end
	else
		-- Equip Cobra Axe
		while (Self.Weapon().id ~= Item.GetID(weapon1) and (isWeapon1TwoHanded or Self.Shield().id ~= shield) and attempts < 10) do
			if (isWeapon1TwoHanded) then
				Self.Dequip('shield', bp1)
				module:Delay(100)
			end
			Self.Equip(weapon1, 'weapon')
			if (not isWeapon1TwoHanded) then
				Self.Equip(shield, 'shield')
				module:Delay(100)
			end
			module:Delay(200)
			attempts = attempts + 1
		end
	end
    module:Delay(500)
end

Module.New("switchWeapons", switchWeapons, false)

if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end
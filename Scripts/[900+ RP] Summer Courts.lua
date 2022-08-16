dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Backpack of Holding"
suppliesBP = "Grey backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"
mightRingBP = "Beach Backpack"
ammoBP = "Red Backpack"

----------- Supplies Setup -----------
potions = {
	{ name = "ultimate spirit potion", min = 60, max = 1000, cost = 350 }
}
runes = {
	{ name = "avalanche rune", min = 200, max = 1400, cost = 45 }
}
ammo = {
	{ name = "crystalline arrow", min = 300, max = 900, cost = 20, bp = ammoBP }
}

----------- Healer Setup -----------
healthPotion = ""
manaPotion = "ultimate spirit potion"
flgKeepManaHigh = true
minManaPercent = 70
flgCastSpellWhenManaFull = true
spellWhenManaFull = "utani hur"

----------- Soft Boots -----------
flgEquipSoftBoots = true
manaToUp = 80
normalBoots = "Dragon Scale Boots"

----------- Rings and Amulets -----------
flgEquipRing = false
ringToEquip = "Ring Of Blue Plasma"

----------- EmergencyEquip --------------
flgEmergencyEquip = true
--emergencyItemId = 3051 -- energy ring
--emergencyItemUsingId = 3088 -- energy ring using
--placeToEquip = "ring"
--emergencyTrigger = "trapped"
--creaturesToEquip = 8
--creaturesToDequip = 5
--bpToDequip = mightRingBP
flgEmergencyEquip = true
emergencyItemId = 3048 -- might ring
placeToEquip = "ring"
emergencyTrigger = "lowhp"
hpToEquip = 20
hpToDequip = 80
bpToDequip = mightRingBP

----------- Food Setup -----------
flgWithdrawFood = true
foodDepotBox = 16
foodItem = "brown mushroom"
foodBPTarget = 0
foodAmount = 100

----------- Summon Setup -----------
flgSummon = false
summonName = "Emberwing"
summonSpell = "utevo gran res sac"
summonMana = 2000

------------ Targeting --------------
targetCreatures = { "Arachnophobica", "Crazed Summer Rearguard", "Crazed Summer Vanguard", "Insane Siren", "Thanatursus" }
flgAttackHighestHpCreature = false
flgAttackClosestCreature = true
flgStopAttackSingleHighHpCreature = false
minHealthPercentToStopAtk = 40
attackRange = 6
flgMakeDiamondArrows = true
defaultArrow = "Crystalline Arrow"
maxArrowAmount = 1000

------------ Sell Items Setup --------
flgSellItems = true
itemsSellToValindara = { "empty potion flasks", "small enchanted ruby", "violet crystal shard", "red crystal fragment", "wood cape", "small enchanted sapphire", "small diamond", "rainbow quartz" }

----------- Extra Settings -----------
minCap = 200
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true
flgOrganizeSupplies = true

--------------------------------------
--------------------------------------


Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("RP Summer Courts!")

wait(1000)

function onLabel(label)
	print(label)
	-- Check needs to resupply
	if (label == "CheckResupply") then
		Walker.ConditionalGoto(isSuppliesBelowMax(), "Resupply", "GoHunt")
	
	elseif (label == "DequipRing") then
		Self.Dequip('ring', Container.New(goldBP))
		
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
		if (flgEmergencyEquip) then
			Module.Start("emergencyEquip")
		end
		if (flgEquipRing) then
			Module.Start("equipRing")
		end
		if (flgEquipAmulet) then
			Module.Start("equipAmulet")
		end
		if (flgAttackHighestHpCreature) then
			Module.Start("attackHighestHpCreature")
		end
		if (flgAttackClosestCreature) then
			Module.Start("attackClosestCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Start("stopAttackSingleHighHpCreature")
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
		if (flgEmergencyEquip) then
			Module.Stop("emergencyEquip")
		end
		if (flgEquipRing) then
			Module.Stop("equipRing")
		end
		if (flgEquipAmulet) then
			Module.Stop("equipAmulet")
		end
		if (flgSwitchWeapons) then
			Module.Stop("switchWeapons")
		end
		if (flgAttackHighestHpCreature) then
			Module.Stop("attackHighestHpCreature")
		end
		if (flgAttackClosestCreature) then
			Module.Stop("attackClosestCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Stop("stopAttackSingleHighHpCreature")
		end

	
		
	-- Check while hunting
	elseif (label == "CheckKeepHunting") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave", "KeepHunting")
		
	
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
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true}, {Item.GetID(stackBP), true}, {Item.GetID(rareBP), true}, {Item.GetID(goldBP), true}, {Item.GetID(mightRingBP), true}, {Item.GetID(ammoBP), true})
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
		
 	elseif (label == "RunesNPC") then
		Walker.Stop()
		print("Buying runes...")
		if (isSuppliesBelowMax(runes)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(runes)
		end
		Walker.Start()
		
	elseif (label == "AmmoNPC") then
		Walker.Stop()
		print("Buying ammunition...")
		if (isSuppliesBelowMax(ammo)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(ammo)
		end
		Walker.Start()
		
	-- Withdraw Food
 	elseif (label == "WithdrawFood") then
		Walker.Stop()
		print("Withdrawing food...")
		local foodItemId = Item.GetID(foodItem)
		if (flgWithdrawFood and Self.ItemCount(foodItemId) < foodAmount) then
			Self.WithdrawItems(foodDepotBox, {foodItemId, foodBPTarget, (foodAmount - Self.ItemCount(foodItemId))})
		end
		Walker.Start()
	
	-- Withdraw Emeralds
	elseif (label == "WithdrawEmeralds") then
		Walker.Stop()
		local smallEmeraldID = Item.GetID("small emerald")
		local smallEmeraldBox = 8
		print("Withdrawing small emeralds...")
		if (Self.ItemCount(smallEmeraldID) == 0) then
			Self.WithdrawItems(smallEmeraldBox, {smallEmeraldID, stackBP, 1})
		end
		Walker.Start()
		
	elseif (label == "WithdrawMightRings") then
		Walker.Stop()
		local ringsAmout = 20
		local mightRingID = Item.GetID("might ring")
		local mightRingBox = 8
		print("Withdrawing might rings...")
		if (Self.ItemCount(mightRingBP) < ringsAmout) then
			Self.WithdrawItems(mightRingBox, {mightRingID, mightRingBP, (ringsAmout - Self.ItemCount(mightRingID))})
		end
		Walker.Start()
		
	-- Enter TP Using Small Emerald
	elseif (label == "SmallEmeraldTP") then
		Self.UseItemWithGround(3032, 32974, 32226, 7)
	
	-- Wait if MonsterCount > 0
	elseif (label == "W8IfMonsterCount") then
		if (getMonsterCount() > 0) then
			wait(3*1000)
		end
		
	-- Sell Items Flint
	elseif  (label == "SellItemsValindara") then
		sellLoot(itemsSellToValindara)
		
	-- Walker Checks:	
	elseif (label == "Door1") then
		openDoor(NORTH)
	
	-- Last onLabel end:
	end
end


if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end
if (flgMakeDiamondArrows) then
	Module.Start("makeDiamondArrows")
end
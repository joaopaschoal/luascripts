dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Backpack of Holding"
suppliesBP = "Grey backpack"
ammoBP = "Red Backpack"


----------- Supplies Setup -----------
potions = {
    { name = "strong mana potion", min = 100, max = 1000, cost = 80 },
	{ name = "ultimate spirit potion", min = 30, max = 100, cost = 350 }
}
runes = {
	{ name = "avalanche rune", min = 100, max = 1700, cost = 45 }
}
ammo = {
	{ name = "crystalline arrow", min = 150, max = 900, cost = 20, bp = ammoBP }
}

----------- Healer Setup -----------
healthPotion = ""
manaPotion = "strong mana potion"
flgKeepManaHigh = true
minManaPercent = 70
flgCastSpellWhenManaFull = true
spellWhenManaFull = "utani hur"

----------- Soft Boots -----------
flgEquipSoftBoots = true
manaToUp = 90
normalBoots = "Dragon Scale Boots"

----------- Food Setup -----------
flgWithdrawFood = true
foodDepotBox = 16
foodItem = "brown mushroom"
foodBPTarget = 0
foodAmount = 100

----------- Summon Setup -----------
flgSummon = true
summonName = "Emberwing"
summonSpell = "utevo gran res sac"
summonMana = 2000

------------ Targeting --------------
targetCreatures = { "ravenous lava lurker" }
flgAttackHighestHpCreature = true
flgStopAttackSingleHighHpCreature = true
minHealthPercentToStopAtk = 40
attackRange = 6

----------- Ammo Setup ---------------
flgMakeDiamondArrows = true
defaultArrow = "Crystalline Arrow"
maxArrowAmount = 1000

----------- Extra Settings -----------
minCap = 100
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true
flgOrganizeSupplies = true

--------------------------------------
--------------------------------------


Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Lava Lurkers!")

wait(1000)

function onLabel(label)
	print(label)
	-- Check needs to resupply
	if (label == "CheckResupply") then
		Walker.ConditionalGoto(isSuppliesBelowMax(), "Resupply", "GoHunt")
		
	elseif (label == "EnteredSpawn") then
		Targeting.Start()
		Looter.Start()
		if (flgDropVials) then
			Module.Start("dropVials")
		end
		if (flgKeepManaHigh) then
			Module.Start("keepManaHigh")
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
		if (flgAttackHighestHpCreature) then
			Module.Start("attackHighestHpCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Start("stopAttackSingleHighHpCreature")
		end
		
	elseif (label == "LeftSpawn") then
		Targeting.Stop()
		Looter.Stop()
		if (flgDropVials) then
			Module.Stop("dropVials")
		end
		if (flgKeepManaHigh) then
			Module.Stop("keepManaHigh")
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
		if (flgAttackHighestHpCreature) then
			Module.Stop("attackHighestHpCreature")
		end
		if (flgStopAttackSingleHighHpCreature) then
			Module.Stop("stopAttackSingleHighHpCreature")
		end

	
		
	-- Check while hunting
	elseif (label == "CheckKeepHunting") then
		Walker.ConditionalGoto(Self.Cap() <= minCap or isSuppliesBelowMin(), "Leave", "KeepHunting")
	
	elseif (label == "CheckStamina") then
		Walker.ConditionalGoto(Self.Stamina() <= minStamina, "Logout", "CheckResupply")
	
	elseif (label == "Logout") then
		ExitClient:Delay(5000)
		
	elseif (label == "Backpacks") then
		Walker.Stop()
		print("Reseting Backpacks...")
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true}, {Item.GetID(stackBP), true}, {Item.GetID(rareBP), true}, {Item.GetID(goldBP), true}, {Item.GetID(ammoBP), true})
		wait(1000)
		Walker.Start()
	
	-- Deposit and withdraw money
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
		
	elseif (label == "TicketNPC") then
		print("Renew Ticket...")
		Walker.Stop()
		Self.SayToNpc({"hi", "ticket", "yes"}, 65)
		Walker.Start()
		
	elseif (label == "TravelSvar") then
		Walker.Stop()
		travelToCity("Svargrond")
		Walker.Start()
		
	elseif (label == "TravelKaz") then
		Walker.Stop()
		travelToCity("Kazordoon")
		Walker.Start()
		
	-- Buy Potions
 	elseif (label == "PotionsNPC") then
		Walker.Stop()
		print("Buying potions...")
		if (isSuppliesBelowMax(potions)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(potions)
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
		
	-- Buy Runes
 	elseif (label == "RunesNPC") then
		Walker.Stop()
		print("Buying runes...")
		if (isSuppliesBelowMax(runes)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(runes)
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
	
	-- Wait if MonsterCount > 0
	elseif (label == "W8IfMonsterCount") then
		if (getMonsterCount() > 0) then
			wait(3*1000)
		end
		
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
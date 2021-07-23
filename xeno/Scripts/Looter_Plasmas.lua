dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Brocade Backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"
suppliesBP = "Purple backpack"

----------- Supplies Setup -----------
potions = {
    { name = "mana potion", min = 30, max = 800, cost = 50 },
	{ name = "ultimate health potion", min = 15, max = 300, cost = 310 }
}
runes = {
}
food = {
	{ name = "fish", min = 0, max = 0, cost = 6 }
}

----------- Healer Setup -----------
healthPotion = "ultimate health potion"
manaPotion = "mana potion"
flgKeepManaFull = true
minPercent = 90

----------- Soft Boots -----------
flgEquipSoftBoots = false
manaToUp = 70
normalBoots = "Boots Of Haste"

----------- Food Setup -----------
flgWithdrawFood = false
foodDepotBox = 16
foodItem = "ham"
foodBPTarget = 0
foodAmount = 20

----------- Summon Setup -----------
flgSummon = true
summonName = "Skullfrost"
summonSpell = "utevo gran res eq"
summonMana = 1000

------------ Targeting --------------
targetCreatures = { "Breach Brood", "Dread Intruder", "Sparkion" }
flgAttackHighestHpCreature = false
attackRange = 4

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
print("Looter: Plasma!")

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
		if (flgKeepManaFull) then
			Module.Start("keepManaFull")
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
		
	elseif (label == "LeftSpawn") then
		Targeting.Stop()
		Looter.Stop()
		if (flgDropVials) then
			Module.Stop("dropVials")
		end
		if (flgKeepManaFull) then
			Module.Stop("keepManaFull")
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
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true}, {Item.GetID(stackBP), true}, {Item.GetID(rareBP), true}, {Item.GetID(goldBP), true})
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
		
	-- Buy Potions
 	elseif (label == "PotionsNPC") then
		Walker.Stop()
		print("Buying potions...")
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
		
	-- Buy Food
 	elseif (label == "FoodNPC") then
		Walker.Stop()
		print("Buying food...")
		if (isSuppliesBelowMax(food)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(food)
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
		
	-- Last onLabel end:
	end
end

if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end
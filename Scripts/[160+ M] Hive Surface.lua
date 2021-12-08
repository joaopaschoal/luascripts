dofile('ssLib.lua')
dofile('[CONFIG] M Hive Surface.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("HIVE SURFACE. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Stop()
--Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack,true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
		wait(200, 400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "Teleport1") then
		SolidScripts.Teleport(SOUTH, "BeforeTeleport1")
	elseif(label == "Teleport2") then
		SolidScripts.Teleport(EAST, "BeforeTeleport2")
	elseif(label == "tel3") then
		SolidScripts.Teleport(NORTH, "b4tel3")	
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false, true)
		SolidScripts.BuyRunes()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({14086, 10}, {14088, 10}, {14089, 10}, {14087, 10}, {3326, 10}, {8084, 10}, {3279, 10}, {3037, 10})
        Self.DepositItems({14225, 11}, {3010, 11}, {14080, 11}, {3027, 11}, {3032, 11}, {9057, 11}, {14079, 11}, {14081, 11}, {14083, 11}, {14076, 11})
	elseif(label == "Rope1") then
		SolidScripts.UseRope(33188, 31988)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(33453, 31345)
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Scrutinon", {"hi", "travel", "venore"}, "Travel1")
	elseif(label == "Travel|GrayIsland") then
		SolidScripts.Travel("Captain Fearless", {"hi", "gray island", "yes"}, "Travel2")
	elseif(label == "SellItems") then
		SolidScripts.SellItems("Rock In A Hard Place", {14225, 14080, 14079, 14081, 14083, 14076}, "creature products")
	end
end

if(_dropVials) then
	Module.Start('vial-dropper')
end

if(_refillMana) then
	Module.Start('mana-refiller')
end

if(_useSoftBoots) then
	Module.Start('equip-softs')
end

if (_sortSupplies) then
	Module.Start('sort-supplies')
end

if _useRecoverySpell then
	Module.Start('recovery-caster')
end
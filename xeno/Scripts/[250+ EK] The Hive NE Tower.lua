dofile('ssLib.lua')
dofile('[CONFIG] The Hive NE Tower.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")

Targeting.Start()
Looter.Start()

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
		Self.DepositItems({14088, 13}, {14089, 13}, {14087, 13}, {3326, 13}, {8084, 13}, {3279, 13}, {3037, 13}, {3055, 13}, {3053, 13}, {3038, 13}, {3391, 13}, {14086, 13})
        Self.DepositItems({14225, 14}, {3010, 14}, {14080, 14}, {3027, 14}, {3032, 14}, {9057, 14}, {14079, 14}, {14081, 14}, {14083, 14}, {14076, 14}, {238, 14}, {3033, 14}, {3053, 14}, {239, 14})
	elseif(label == "Rope1") then
		SolidScripts.UseRope(33188, 31988)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(33453, 31345)
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Scrutinon", {"hi", "travel", "venore"}, "Travel1")
	elseif(label == "Travel|GrayIsland") then
		SolidScripts.Travel("Captain Fearless", {"hi", "gray island", "yes"}, "Travel2")
	elseif(label == "SellItems") then
		if(_sellItems) then
			SolidScripts.SellItems("Rock In A Hard Place", {14225, 7440, 9058, 14082, 14077, 14078, 14080, 7643, 9057, 14079, 14081, 14083, 14076}, "creature products")
		end
	elseif(label == "SellItems2") then
		if (_sellRares) then
			wait(500,900)
			SolidScripts.SellItems("Rock In A Hard Place", {14249, 14088, 14089, 14086, 14087, 14012, 12730, 14011, 14017}, "local equipment")
		end
	elseif (label == "Continue") then
		Cavebot.Stop()
		Self.StopAttack()
		wait(750, 1000)
		loadSettings("[250+ EK] The Hive NE Tower EXTRA", "Targeting")
		wait(750, 1000)
		Cavebot.Start()
	elseif (label == "Leave") or (label == "GoHunt") then
		Cavebot.Stop()
		Self.StopAttack()
		wait(750, 1000)
		loadSettings("[250+ EK] The Hive NE Tower EXTRA2", "Targeting")
		wait(750, 1000)
		Cavebot.Start()
	elseif(label == "TransferMoney") then
		Walker.Stop()
		moneyInBp = Self.Money()
		manaInBP = Self.ItemCount(Item.GetID(_manaPotions))
		healthInBP = Self.ItemCount(Item.GetID(_healthPotions))
		huntCost = ((_manaMaximum - manaInBP) * 50) + ((_healthMaximum - healthInBP) * 310)
		transferAmount = moneyInBp - huntCost
		if (transferAmount > 0) then
			Self.SayToNpc({"hi", "deposit all", "yes", "transfer", tostring(transferAmount), "Cumpade Washingtom", "yes"}, 65)
		end
		Walker.Start()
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

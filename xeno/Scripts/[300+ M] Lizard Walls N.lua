dofile('[CONFIG] Lizard Walls N.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Lizard Walls North")


_lureFile = "[300+ M] Lizard Walls N EXTRA"
_normalFile = "[300+ M] Lizard Walls N EXTRA2"
_monstersLureList = {"Lizard Dragon Priest", "Lizard High Guard", "Lizard Legionnaire", "Lizard Zaogun", "Draken Warmaster", "Draken Spellweaver"}

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(300,600)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack,true}, {_stackBackpack,true}, {_rareBackpack,true}, {_goldBackpack,true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
		wait(200,400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "door1") then
		SolidScripts.CheckDoors(33012, 31488, SOUTH, "b4door1")
	elseif(label == "door2") then
		SolidScripts.CheckDoors(33008, 31492, WEST, "b4door2")
	elseif(label == "door3") then
		SolidScripts.CheckDoors(33010, 31537, NORTH, "b4door3")
	elseif(label == "door4") then
		SolidScripts.CheckDoors(33010, 31537, SOUTH, "b4door4")
	elseif(label == "door5") then
		SolidScripts.CheckDoors(33062, 31529, NORTH, "b4door5")
	elseif(label == "door6") then
		SolidScripts.CheckDoors(32990, 31547, NORTH, "b4door6")
	elseif(label == "door7") then
		SolidScripts.CheckDoors(33061, 31529, SOUTH, "b4door7")
	elseif(label == "door8") then
		SolidScripts.CheckDoors(33032, 31530, EAST, "b4door8")
	elseif(label == "door9") then
		SolidScripts.CheckDoors(33032, 31530, WEST, "b4door9")
	elseif(label == "door10") then
		SolidScripts.CheckDoors(33037, 31538, SOUTH, "b4door10")
	elseif(label == "door11") then
		SolidScripts.CheckDoors(33037, 31538, NORTH, "b4door11")
	elseif(label == "DoorLC1") then
		Self.UseDoor(33086, 31199, 7)
		wait(100,400)
		Self.Step(WEST)
		wait(200,500)
	elseif(label == "DoorLC2") then
		Self.UseDoor(33073, 31170, 7)
		wait(200,500)
		Self.Step(NORTH)
		wait(200,400)
	elseif(label == "DoorLC3") then
		Self.UseDoor(33073, 31170, 7)
		wait(200,400)
		Self.Step(SOUTH)
		wait(200,500)
	elseif(label == "DoorLC4") then
		SolidScripts.CheckDoors(33086, 31199, EAST, "b4DoorLC4")
	elseif(label == "ex1") then
		SolidScripts.Levitate(NORTH, "up", "b4ex1")
	elseif(label == "ex2") then
		SolidScripts.Levitate(EAST, "down", "b4ex2")
	elseif(label == "ex3") then
		SolidScripts.Levitate(NORTH, "down", "b4ex3")
	elseif(label == "ex4") then
		SolidScripts.Levitate(WEST, "up", "b4ex4")
	elseif(label == "ex5") then
		SolidScripts.Levitate(SOUTH, "down", "b4ex5")
	elseif(label == "checkShortcut") then
		Walker.ConditionalGoto(_useShortcut==true, "goShortcut", "noShortcut")
	elseif(label == "checkSellItems") then
		Walker.ConditionalGoto(_sellItems==true, "goSellItems", "noSellItems")
	elseif(label == "lev1") then
		SolidScripts.UseLever(33062, 31527)
	elseif(label == "lev2") then
		SolidScripts.UseLever(32992, 31539)
	elseif(label == "lev3") then
		SolidScripts.UseLever(32994, 31547)
	elseif(label == "tel1") then
		SolidScripts.Teleport(NORTH, "b4tel1")
	elseif(label == "tel2") then
		SolidScripts.Teleport(NORTH, "b4tel2")
	elseif(label == "tel3") then
		SolidScripts.Teleport(NORTH, "b4tel3")	
	elseif(label == "TpWest") then
		SolidScripts.Teleport(WEST, "b4TpWest")
	elseif(label == "TpNorth") then
		SolidScripts.Teleport(NORTH, "b4TpNorth")
	elseif(label == "TpLcWest") then
		SolidScripts.Teleport(WEST, "b4TpLcWest")
	elseif(label == "TpLcWest2") then
		SolidScripts.Teleport(WEST, "b4TpLcWest2")	
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
		SolidScripts.BuyRunes()
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check("Leave", "Continue")
	elseif(label == "Check2") then
		SolidScripts.Check("Leave", "Continue2")
	elseif(label == "CheckTower6") then
		SolidScripts.Check("LeaveTower6", "ContinueTower6")	
	elseif(label == "CheckTowerLast") then
		SolidScripts.Check("LeaveTowerLast", "ContinueTowerLast")
	elseif(label == "CheckLast") then
		SolidScripts.Check("LeaveAll", "ContinueLast")	
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10387, 12}, {10384, 12}, {10439, 12}, {3428, 12}, {8043, 12}, {10386, 12}, {3071, 12}, {10438, 12}) -- Non Stackable
		Self.DepositItems({10413, 13}, {10415, 13}, {5881, 13}, {239, 13}, {10444, 13}, {10414, 13}, {5876, 13}, {10416, 13}, {236, 13}, {10408, 13}, {10328, 13}, {3052, 13}, {10289, 13}, {10397, 13}, {11658, 13}, {12307, 13}, {12549, 13}) -- Stackables
		Self.DepositItems({3006, 14}, {3037, 14}, {10398, 14}, {3038, 14}) -- Others
		Self.DepositItems({3030, 15}, {3032, 15}, {3033, 15}) -- Sellable Jewls
		Self.DepositItems({3052, 2})
	elseif(label == "sellItems") then
		SolidScripts.SellItems("Esrik", {10387, 10384, 10388, 10386, 10405, 10404, 10414, 10404, 10405, 10408, 10416 })
	elseif(label == "FarToCor") then
		SolidScripts.Travel("Thorgrin", {"hi", "cormaya", "yes"}, "b4FarToCor")
	elseif(label == "CorToEdr") then
		SolidScripts.Travel("Pemaret", {"hi", "edron", "yes"}, "b4CorTOEdr")
	elseif(label == "EdrToVen") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "venore", "yes"}, "b4EdrToVen")
	elseif(label == "VenToEdr") then
		SolidScripts.Travel("Captain Fearless", {"hi", "edron", "yes"}, "b4VenToEdr")
	elseif(label == "EdrToCor") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "cormaya", "yes"}, "b4EdrToCor")
	elseif (label == "CorToFar") then
		SolidScripts.Travel("Captain Gurbasch", {"hi", "farmine", "yes"}, "b4CorToFar")
	elseif (label == "CheckPosDoor2") then
		Walker.Stop()
		Targeting.Stop()
		if (Self.Position().x > 33071) and (Self.Position().y > 31170) then
			wait(100)
		else
			Walker.Goto("AfterPosDoor2")
		end
		Targeting.Start()
		Walker.Start()
	elseif (label == "CheckPosDoor3") then
		Walker.Stop()
		Targeting.Stop()
		if not ((Self.Position().x > 33071) and (Self.Position().y > 31170) and (Self.Position().x < 33078)) then
			wait(100)
		else
			Walker.Goto("AfterPosDoor3")
		end
		Targeting.Start()
		Walker.Start()
	elseif (label == "checkPosDoor5") then
		if (Self.Position().y > 31529) then
			Walker.Stop()
			wait(200,400)
			Walker.Goto("b4door5")
		end
		Walker.Start()
	elseif (label == "Continue") then
		Targeting.Stop()
		Walker.Stop()
		Module.Start("lure-monsters")
		wait(2000,4000)
		Walker.Start()
		Targeting.Start()
	elseif (label == "Leave2") then
		Targeting.Stop()
		Walker.Stop()
		Module.Stop("lure-monsters")
		wait(1500,3500)
		loadSettings(_normalFile, "Targeting")
		wait(1500,3000)
		Walker.Start()
		Targeting.Start()
	elseif (label == "b4TpWest") then
		Targeting.Stop()
		Walker.Stop()
		loadSettings(_normalFile, "Targeting")
		wait(800,1700)
		Walker.Start()
		Targeting.Start()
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

if(_screenLevel) then
	Module.Start('screen-shooter')
end
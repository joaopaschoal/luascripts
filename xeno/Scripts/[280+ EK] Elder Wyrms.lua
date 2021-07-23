dofile('[CONFIG] Elder Wyrms.lua')
dofile('ssLib.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("ELDER WYRMS. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true}, {_suppliesBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(true)
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({9665, 10}, {3028, 10}, {236, 10}, {237, 10}, {5944, 10})
		Self.DepositItems({8027, 11}, {8043, 11}, {8092, 11}, {8045, 11}, {7430, 11}, {9304, 11}, {8093, 11}, {816, 11}, {3349, 11}, {822, 11}, {820, 11}, {825, 11}, {7451, 11}, {9304, 11})
		
	elseif(label == "Hole") then
		SolidScripts.UseShovel(32997, 32397, beforeHole, 607)
	elseif(label == "Rope") then
		SolidScripts.UseRope(Self.Position().x, Self.Position().y)
	elseif(label == "Rope1") then
		SolidScripts.UseRope(33027, 32420)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(33026, 32417)
	elseif(label == "Rope3") then
		SolidScripts.UseRope(33027, 32417)
	elseif(label == "checkPos1") then
		SolidScripts.CheckPositionZ(9, "Pos1")
	elseif(label == "checkPos2") then
		SolidScripts.CheckPositionZ(8, "Pos2")
	elseif(label == "checkPos3") then
		SolidScripts.CheckPositionZ(7, "Pos3")
	elseif(label == "checkStairs1") then
		SolidScripts.CheckPositionZ(11, "skipStairs1")
	elseif(label == "CheckDoors1") then
		SolidScripts.CheckDoors(33231, 32412, NORTH, "Doors1")
	elseif(label == "CheckDoors2") then
		SolidScripts.CheckDoors(33231, 32406, NORTH, "Doors2")
	elseif(label == "CheckDoors3") then
		SolidScripts.CheckDoors(33224, 32398, WEST, "Doors3")
	elseif(label == "CheckDoors4") then
		SolidScripts.CheckDoors(33221, 32394, NORTH, "Doors4")
	elseif(label == "CheckDoors5") then
		SolidScripts.CheckDoors(33221, 32394, SOUTH, "Doors5")
	elseif(label == "CheckDoors6") then
		SolidScripts.CheckDoors(33221, 32400, SOUTH, "Doors6")
	elseif(label == "CheckDoors7") then
		SolidScripts.CheckDoors(33221, 32400, NORTH, "Doors7")
	elseif(label == "CheckDoors8") then
		SolidScripts.CheckDoors(33224, 32398, EAST, "Doors8")
	elseif(label == "CheckDoors9") then
		SolidScripts.CheckDoors(33231, 32406, SOUTH, "Doors9")
	elseif(label == "CheckDoors10") then
		SolidScripts.CheckDoors(33231, 32412, SOUTH, "Doors10")
	elseif(label == "open60Door") then
		SolidScripts.CheckDoors(33032, 32398, EAST, "before60Door")
	elseif(label == "open60Door2") then
		SolidScripts.CheckDoors(33032, 32398, WEST, "before60Door2")
	elseif(label == "Leave") then
		Walker.Stop()
		wait(200,500)
		loadSettings("[280+ EK] Elder Wyrms EXTRA", "Targeting")
		wait(200,500)
		Walker.Start()
		Targeting.Start()
	elseif(label == "City|ToHunt") then
		Walker.Stop()
		wait(200,500)
		loadSettings("[280+ EK] Elder Wyrms EXTRA2", "Targeting")
		wait(200,500)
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

if(_screenLevel) then
	Module.Start('screen-shooter')
end

if(_sortSupplies) then
	Module.Start('sort-supplies')
end

if(_monsterAlarm) then
	Module.Start('monster-alarm')
end
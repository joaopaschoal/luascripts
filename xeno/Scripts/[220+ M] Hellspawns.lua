dofile("ssLib.lua")
dofile("[CONFIG] Hellspawns M.lua")
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("HELLSPAWNS AVALANCHE. CHECK OUT WWW.Solid-Scripts.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "RunesNPC") then
		SolidScripts.BuyRunes()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "FixSoft") then
		SolidScripts.RepairSofts()		
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check1") then
		SolidScripts.Check("Leave1", "Continue1")
	elseif(label == "Check2") then
		SolidScripts.Check("Leave2", "Continue2")
	elseif(label == "Check3") then
		SolidScripts.Check("Leave3", "Continue3")	
	elseif(label == "checkMiddle") then
		SolidScripts.CheckVariable(_Middle==true, "goMiddle", "noMiddle")
	elseif(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({5887, 10}, {5889, 10}, {7439, 10}, {6499, 10}, {3010, 10}, {5888, 10}, {10304, 10}, {7643, 10}, {9057, 10}, {3033, 10}, {239, 10}, {3017, 10}, {7368, 10}, {5944, 10})
		Self.DepositItems({3332, 11}, {3554, 11}, {7421, 11}, {2958, 11}, {7452, 11}, {9040, 11}, {9034, 11}, {3369, 11}, {9035, 11}, {3371, 11}, {9039, 11}, {3279, 11}, {3265, 11}, {3305, 11}, {3092, 11}, {3093, 11}, {3413, 11}, {3282, 11}, {3409, 11})
	elseif(label == "DoorShip") then
		SolidScripts.CheckDoors(32817, 31275, SOUTH, "b4DoorShip")
	elseif(label == "DoorShip2") then
		SolidScripts.CheckDoors(32817, 31275, SOUTH, "b4DoorShip2")
	elseif(label == "TravelVenore") then
		SolidScripts.Travel("Karith", {"hi", "venore", "yes"}, "b4TravelVenore")
	elseif(label == "TravelVenore2") then
		SolidScripts.Travel("Karith", {"hi", "venore", "yes"}, "b4TravelVenore2")
	elseif(label == "TravelVenore3") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "venore", "yes"}, "b4TravelVenore3")
	elseif(label == "TravelYalahar") then
		SolidScripts.Travel("Captain Fearless", {"hi", "yalahar", "yes"}, "b4TravelYalahar")
	elseif(label == "TravelYalahar2") then
		SolidScripts.Travel("Captain Fearless", {"hi", "yalahar", "yes"}, "b4TravelYalahar2")	
	elseif(label == "TravelEdron") then
		SolidScripts.Travel("Captain Fearless", {"hi", "edron", "yes"}, "b4TravelEdron")
	elseif(label == "loadNormal") then
		Walker.Stop()
		wait(500,900)
		loadSettings("[220+ M] Hellspawns EXTRA", "Targeting")
		wait(1000,2000)
		Walker.Start()
	elseif(label == "loadStuck") then
		Walker.Stop()
		wait(500,900)
		loadSettings("[220+ M] Hellspawns EXTRA2", "Targeting")
		wait(500,900)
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

if(_screenLevel) then
	Module.Start('screen-shooter')
end

if(_dropGold) then
	Module.Start('drop-gold')
end

Module.Start('sort-supplies')


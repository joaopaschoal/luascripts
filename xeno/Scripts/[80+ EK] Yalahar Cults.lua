dofile("[CONFIG] EK Yalahar Cults.lua")
dofile("ssLib.lua")


registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("YALAHAR CULTS. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

_extra = 1000

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "WithdrawFood") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "WithdrawRings") then
		SolidScripts.WithdrawItems(true, 3097, 3, 2, 0)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10294, 0}, {10313, 1}, {9694, 1}, {12548, 0}, {3566, 0}, {3567, 0}, {7426, 0}, {3408, 0}, {3324, 0}, {7424, 0}, {5801, 0}, {9653, 0}, {5668, 0}, {3071, 0}, {3067, 0}, {3055, 0}, {3065, 0}, {3415, 0}, {3418, 0}, {3069, 0}, {6090, 0}, {5810, 0}, {3290, 0}, {3265, 0}, {6089, 0}, {3275, 0}, {6088, 0}, {3051, 0}, {3311, 0}, {3062, 0}, {3353, 0}, {3307, 0}, {3305, 0}, {3084, 0}, {3085, 0}, {5940, 0}, {3053, 0}, {3012, 0}, {3413, 0}, {3282, 0}, {3409, 0}, {3052, 0}, {3078, 0}, {3054, 0}, {3083, 0}, {3038, 0}, {3574, 0}, {827, 0}, {3330, 0})
		Self.DepositItems({11652, 1}, {8052, 0}, {8074, 0}, {238, 1}, {3392, 0}, {3407, 0}, {3381, 0}, {3369, 0}, {7386, 0}, {7456, 1}, {3428, 0}, {11455, 1}, {10280, 1}, {3027, 1}, {9638, 1}, {3029, 1}, {3032, 1}, {3033, 1}, {10276, 1}, {9639, 1}, {11512, 1}, {237, 1}, {9647, 1}, {11513, 1}, {11492, 1}, {9652, 1}, {5910, 1}, {11486, 1}, {11470, 1})
	elseif(label == "TravelVenore") then
		SolidScripts.Travel("Karith", {"hi", "venore", "yes"}, "b4TravelVenore")
	elseif(label == "TravelYalahar") then
		SolidScripts.Travel("Captain Fearless", {"hi", "yalahar", "yes"}, "b4TravelYalahar")
	elseif(label == "Doors1") then
		SolidScripts.CheckDoors(32825, 31093, NORTH, "B4Doors1")
	elseif(label == "Doors2") then
		SolidScripts.CheckDoors(32819, 31085, WEST, "B4Doors2")
	elseif(label == "Doors3") then
		SolidScripts.CheckDoors(32819, 31085, EAST, "B4Doors3")
	elseif(label == "Doors4") then
		SolidScripts.CheckDoors(32825, 31093, SOUTH, "B4Doors4")
	elseif(label == "CheckHardcore") then
		SolidScripts.CheckVariable(_Hardcore, "GoHardcore", "SkipHardcore")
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

if(_useRecoverySpell) then
	Module.Start('recovery-caster')
end

Module.Start('dwarven-ring-equipper')
Module.Start('sort-supplies')
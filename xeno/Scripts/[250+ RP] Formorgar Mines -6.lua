dofile('ssLib.lua')
dofile('[CONFIG] Formorgar Mines -6.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("FORMORGAR MINES -6. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true}, {_ammoBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(6)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
		wait(200, 400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({3366, 0}, {3414, 0}, {3057, 0}, {3039, 0}, {7393, 0}, {5741, 0}, {7382, 0}, {3364, 0}, {3079, 0}, {3554, 0}, {3420, 0}, {3332, 0}, {3281, 0}, {7419, 0}, {7396, 0}, {3567, 0}, {7427, 0}, {3342, 0}, {3063, 0}, {3320, 0}, {2958, 0}, {7407, 0}, {7426, 0}, {3428, 0}, {3324, 0}, {7424, 0}, {3370, 0}, {3371, 0}, {7413, 0}, {5668, 0}, {6525, 0}, {3067, 0}, {3071, 0}, {829, 0}, {7437, 0}, {3055, 0}, {3065, 0}, {7290, 0}, {3016, 0}, {3279, 0}, {3284, 0}, {6299, 0}, {3356, 0}, {3432, 0}, {6090, 0}, {3060, 0}, {7449, 0}, {3373, 0}, {3081, 0}, {5810, 0}, {3265, 0}, {3008, 0}, {6089, 0}, {3357, 0}, {3383, 0}, {3351, 0}, {3275, 0}, {3048, 0}, {6088, 0}, {3058, 0}, {3049, 0}, {3051, 0}, {3062, 0}, {3311, 0}, {3305, 0}, {3093, 0}, {6087, 0}, {3074, 0}, {3084, 0}, {3053, 0}, {3097, 0}, {3085, 0}, {3098, 0}, {3092, 0}, {3282, 0}, {3409, 0}, {3377, 0}, {3304, 0}, {3054, 0}, {3083, 0}, {3052, 0}, {3372, 0})
		Self.DepositItems({5887, 1}, {11652, 1}, {5879, 1}, {5889, 1}, {10298, 1}, {9057, 1}, {5930, 1}, {5893, 1}, {5954, 1}, {6499, 1}, {3010, 1}, {5888, 1}, {11455, 1}, {10316, 1}, {10312, 1}, {10306, 1}, {10298, 1}, {3034, 1}, {7643, 1}, {3028, 1}, {11447, 1}, {9638, 1}, {3027, 1}, {9661, 1}, {3029, 1}, {3032, 1}, {3033, 1}, {239, 1}, {3026, 1}, {3017, 1}, {9639, 1}, {238, 1}, {7368, 1}, {11492, 1}, {5944, 1}, {236, 1}, {5887, 1}, {5888, 1})
	elseif(label == "ex1") then
		SolidScripts.Levitate(WEST, "up", "b4ex1")
	elseif(label == "ex2") then
		SolidScripts.Levitate(WEST, "up", "b4ex2")
	elseif(label == "ex3") then
		SolidScripts.Levitate(WEST, "up", "b4ex3")
	elseif(label == "ex4") then
		SolidScripts.Levitate(WEST, "up", "b4ex4")
	elseif(label == "ex5") then
		SolidScripts.Levitate(WEST, "up", "b4ex5")
	elseif(label == "ex6") then
		SolidScripts.Levitate(EAST, "down", "b4ex6")
	elseif(label == "ex7") then
		SolidScripts.Levitate(EAST, "down", "b4ex67")
	elseif(label == "ex8") then
		SolidScripts.Levitate(EAST, "down", "b4ex8")
	elseif(label == "ex9") then
		SolidScripts.Levitate(EAST, "down", "b4ex9")
	elseif(label == "ex10") then
		SolidScripts.Levitate(EAST, "down", "b4ex10")
	elseif(label == "tel1") then
		SolidScripts.Teleport(EAST, "b4tel1")
	elseif(label == "tel2") then
		SolidScripts.Teleport(EAST, "b4tel2")
	elseif(label == "tel3") then
		SolidScripts.Teleport(EAST, "b4tel3")
	elseif(label == "tel4") then
		SolidScripts.Teleport(EAST, "b4tel4")
	elseif(label == "lev1") then
	    SolidScripts.UseLeverID(32156, 31125, 2772)
	elseif(label == "lev2") then
	    SolidScripts.UseLeverID(32156, 31125, 2773)
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Breezelda", {"hi", "venore", "yes"}, "Travel3")
	elseif(label == "Travel|Svargrond2") then
		SolidScripts.Travel("Captain Fearless", {"hi", "svargrond", "yes"}, "Travel4")
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "door1") then
		SolidScripts.CheckDoors(32134, 31095, SOUTH, "b4door1")
	elseif(label == "door2") then
		SolidScripts.CheckDoors(32134, 31095, NORTH, "b4door2")
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "targetON") then
		Cavebot.Stop()
		wait(200,500)
		loadSettings("[250+ RP] Formorgar Mines -6", "Targeting")
		wait(200,500)
		Cavebot.Start()
	elseif(label == "targetOFF") then
		Cavebot.Stop()
		wait(200,500)
		loadSettings("[250+ RP] Formorgar Mines -6 extra", "Targeting")
		wait(200,500)
		Cavebot.Start()
	end
end

if(_dropVials) then
	Module.Start('vial-dropper')
end

if(_refillMana) then
	Module.Start('mana-refiller')
end

if(_useRecoverySpell) then
        Module.Start('recovery-caster')
end

if(_castMasExevoSan) then
	Module.Start('exevo-mas-san')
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
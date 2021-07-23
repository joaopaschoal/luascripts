dofile("ssLib.lua")
dofile("[CONFIG] M Tarpit Tomb -3.lua")
registerEventListener(WALKER_SELECTLABEL, "onLabel")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, _foodID, 50, 2)
	elseif(label == "RunesNPC") then
		SolidScripts.BuyRunes()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check2") then
		SolidScripts.Check("Leave", "None", false)
	elseif(label == "Check") then
		SolidScripts.Check("Leave", "Continue")
	elseif(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(4)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10290, 0}, {3079, 0}, {3434, 0}, {7456, 0}, {8073, 0}, {10244, 0}, {3324, 0}, {3574, 0}, {3415, 0}, {3271, 0}, {3284, 0}, {3429, 0}, {3313, 0}, {3373, 0}, {3265, 0}, {3357, 0}, {3007, 0}, {3311, 0}, {3062, 0}, {3353, 0}, {3305, 0}, {3413, 0}, {3441, 0}, {3377, 0}, {3367, 0}, {3299, 0}, {3052, 0}, {3078, 0}, {3054, 0}, {3056, 0}, {3372, 0}, {3046, 0}, {3300, 0}, {3045, 0}, {3411, 0}, {3338, 0}, {3337, 0}, {3476, 0}, {3115, 0}, {2920, 0}, {3474, 0}, {3661, 0}, {3475, 0}, {3114, 0}, {2902, 0})
		Self.DepositItems({5925, 1}, {3010, 1}, {5914, 1}, {11449, 1}, {3028, 1}, {3027, 1}, {9685, 1}, {11475, 1}, {10277, 1}, {10320, 1}, {3017, 1}, {5913, 1}, {236, 1}, {9649, 1}, {9647, 1}, {237, 1}, {11474, 1}, {11467, 1}, {10283, 1}, {266, 1}, {11466, 1}, {10291, 1}, {11484, 1}, {3287, 1}, {3298, 1}, {3492, 1}, {3732, 1}, {3448, 1}, {3147, 1})
	elseif(label == "Rope") then
		SolidScripts.UseRope(33233, 32704)
	elseif(label == "hole1") then
		SolidScripts.UseShovel(33233, 32704)
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Sinbeard", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|Ank") then
		SolidScripts.Travel("Captain Fearless", {"hi", "ankrahmun", "yes"}, "Travel2")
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
dofile('[CONFIG] RP Yalahar Zombies.lua')
dofile('ssLib.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("YALAHAR ZOMBIES. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(4)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({12304, 0}, {3079, 0}, {3567, 0}, {7456, 0}, {7427, 0}, {8073, 0}, {7407, 0}, {3324, 0}, {3435, 0}, {3574, 0}, {3055, 0}, {820, 0}, {9028, 0}, {3373, 0}, {3269, 0}, {8042, 0}, {3351, 0}, {3007, 0}, {3311, 0}, {3062, 0}, {3305, 0}, {3084, 0}, {3098, 0}, {3052, 0}, {3568, 0}, {3286, 0}, {3354, 0})
		Self.DepositItems({3027, 1}, {11475, 1}, {10320, 1}, {3026, 1}, {9659, 1}, {268, 1})
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Cookie", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|Yalahar") then
		SolidScripts.Travel("Captain Fearless", {"hi", "yalahar", "yes"}, "Travel2")
	elseif(label == "NPC|Gate1") then
		Self.SayToNpc({"hi", "pass", "cemetery"}, 75)
		wait(750, 1250)
		if (Self.DistanceFromPosition(32804, 31103, 7) < 3) then
			Walker.Goto("bPass1")
		end
	elseif(label == "NPC|Gate4") then
		Self.SayToNpc({"hi", "pass", "magician"}, 75)
		wait(750, 1250)
		if (Self.DistanceFromPosition(32799, 31103, 7) < 3) then
			Walker.Goto("bPass4")
		end
	elseif(label == "Doors3") then
		SolidScripts.CheckDoors(32817, 31275, SOUTH, "BeforeDoors3")
	elseif(label == "SellItems") then
		SolidScripts.SellItems("None", {3269, 3351})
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
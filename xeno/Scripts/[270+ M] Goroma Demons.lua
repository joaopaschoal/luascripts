dofile('[CONFIG] M Goroma Demons.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("GOROMA DEMONS. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

_extra = 10000

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "Withdraw") then
		SolidScripts.ReachDepot()
		SolidScripts.WithdrawItems(_useRing, 3097, 2, 2, 3)
		wait(500,900)
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(true)
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({3030, 7}, {3032, 7}, {3033, 7}, {3034, 7}, {3731, 7}, {5954, 7}, {6499, 7}, {7368, 7}, {7642, 7}, {7643, 7}, {9057, 7}, {239, 7}, {3027, 7}, {3582, 7}, {5910, 7}, {5914, 7}, {5925, 7}, {5944, 7}, {6499, 7}, {7368, 7}, {9057, 7}, {9058, 7}, {9637, 7}, {236, 7}, {3029, 7}, {3061, 7}, {3450, 7}, {3583, 7}, {3732, 7}, {5882, 7}, {5948, 7}, {7378, 7}, {238, 7}, {2848, 8}, {3039, 8}, {3048, 8}, {3049, 8}, {3055, 8}, {3060, 8}, {3063, 8}, {3098, 8}, {3281, 8}, {3284, 8}, {3306, 8}, {3320, 8}, {3356, 8}, {3364, 8}, {3366, 8}, {3414, 8}, {3420, 8}, {7382, 8}, {7393, 8}, {821, 8}, {826, 8}, {827, 8}, {3071, 8}, {3271, 8}, {3280, 8}, {3281, 8}, {3318, 8}, {4871, 8}, {6553, 8}, {7421, 8}, {7426, 8}, {2903, 8}, {3280, 8}, {3373, 8}, {3386, 8}, {3392, 8}, {3428, 8}, {7399, 8}, {7402, 8})
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Jack Fate", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|LB") then
		SolidScripts.Travel("Captain Fearless", {"hi", "liberty bay", "yes"}, "Travel2")
	elseif(label == "Travel|Goroma") then
		SolidScripts.Travel("Jack Fate", {"hi", "goroma", "yes"}, "Travel3")
	elseif(label == "Travel|LB2") then
		SolidScripts.Travel("Jack Fate", {"hi", "liberty bay", "yes"}, "Travel4")
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Rope1") then
		SolidScripts.UseRope(32086, 32577)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(32097, 32576)
	elseif(label == "Hole1") then
		SolidScripts.CheckPositionZ(8, "BeforeHole1")
	elseif(label == "CheckPos1_1") then
		SolidScripts.CheckPositionZ(7, "Rope1")
	elseif(label == "CheckPos1") then
		SolidScripts.CheckPosition(32091, 32576, 8, "BeforePos1")
	elseif(label == "Hole2") then
		SolidScripts.CheckPositionZ(8, "BeforeHole2")
	elseif(label == "CheckPos2_2") then
		SolidScripts.CheckPositionZ(7, "Rope2")
	elseif(label == "CheckPos2") then
		SolidScripts.CheckPosition(32091, 32576, 8, "BeforePos2")
	elseif(label == "Tel1") then
		SolidScripts.Teleport(NORTH, "b4Tel1")
	elseif(label == "Tel2") then
		SolidScripts.Teleport(NORTH, "b4Tel2")	
	elseif(label == "Check") then
		SolidScripts.Check("Leave", "Continue", false)
	elseif(label == "CheckEast") then
		SolidScripts.CheckVariable(_eastCave, "GoEast", "NoEast")
	elseif(label == "CheckMorgaroth") then
		SolidScripts.CheckVariable(_morgarothCave, "GoMorgaroth", "NoMorgaroth")
	elseif(label == "CheckHellhound") then
		SolidScripts.CheckVariable(_hellhoundCave, "GoHellhound", "NoHellhound")
	elseif(label == "NoHellhound") then
		Targeting.Start()
		Looter.Start()
	elseif(label == "equipRing") then
		if (Self.ItemCount(3097) > 0) and _useRing then
			local tries = 0
			repeat
				tries = tries + 1
				Self.Equip(3097, "ring")
				wait(500, 750 + Self.Ping())
			until (Self.Ring().id == Item.GetRingActiveID(3097)) or (tries > 5)
		end
		wait(1250, 1250 + Self.Ping())
		Self.Say("utana vid")
		Looter.Stop()
	elseif(label == "unequipRing") then
		if (Self.ItemCount(_normalRing) > 0) and _useRing then
			local tries = 0
			repeat
				tries = tries + 1
				Self.Equip(_normalRing, "ring")
				wait(500, 750 + Self.Ping())
			until (Self.Ring().id == Item.GetRingActiveID(_normalRing)) or (tries > 5)
		end
		Looter.Start()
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

Module.Start('sort-supplies')

if(_antiLure) then
	_lureMonstersCount = 2	--equal to this to trigger
	_monstersLureList =  {"Hellhound"}
	_lureLabel = "AntiHellhound"
	Module.Start('lure-leave')
end

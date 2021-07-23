dofile('[CONFIG] RP Drillworms.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("DRILLWORMS WEST AND EAST. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

_edron = true
_extra = 1000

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
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "CheckW") then
		SolidScripts.Check("LeaveW", "ContinueW")
	elseif(label == "CheckE") then
		SolidScripts.Check("LeaveE", "ContinueE")
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10426, 0}, {10422, 0}, {3370, 0}, {3371, 0}, {3071, 0}, {3055, 0}, {7408, 0}, {7425, 0}, {828, 0}, {3039, 0}, {3265, 0}, {814, 0}, {3357, 0}, {3351, 0}, {3007, 0}, {3283, 0}, {3557, 0}, {3053, 0}, {3050, 0}, {3372, 0})
		Self.DepositItems({5879, 1}, {236, 1}, {5880, 1}, {3010, 1}, {10310, 1}, {9644, 1}, {9057, 1}, {3029, 1}, {9632, 1}, {10305, 1}, {10315, 1}, {16122, 1}, {16133, 1}, {16123, 1}, {16135, 1}, {16124, 1})
	elseif(label == "Travel|Cormaya") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "go", "cormaya", "yes"}, "Travel3")
	elseif(label == "Travel|Kazordo") then
		SolidScripts.Travel("Gurbasch", {"hi", "kazordoon", "yes"}, "Travel4")
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|Edron") then
		SolidScripts.Travel("Captain Fearless", {"hi", "edron", "yes"}, "Travel2")
	elseif(label == "Travel|Cormaya2") then
		SolidScripts.Travel("Brodrosch", {"hi", "cormaya", "yes"}, "Travel5")
	elseif(label == "Travel|Edron2") then
		SolidScripts.Travel("Pemaret", {"hi", "edron", "yes"}, "Travel5")
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Rope1") then
		SolidScripts.UseRope(32668, 31978)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(32667, 31980)
	elseif(label == "Rope3") then
		SolidScripts.UseRope(32569, 32049)
	elseif(label == "Rope4") then
		SolidScripts.UseRope(32680, 32061)
    elseif(label == "Rope5") then
		SolidScripts.UseRope(32658, 32011)
	elseif(label == "CheckWest") then
		SolidScripts.CheckVariable(_westSide, "GoWest", "SkipWest")
	elseif(label == "CheckEast") then
		SolidScripts.CheckVariable(_eastSide, "GoEast", "SkipEast")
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

if(_useSoftBoots) then
	Module.Start('equip-softs')
end

if(_dropGold) then
	Module.Start('drop-gold')
end

if(_screenLevel) then
	Module.Start('screen-shooter')
end

Module.Start('sort-supplies')
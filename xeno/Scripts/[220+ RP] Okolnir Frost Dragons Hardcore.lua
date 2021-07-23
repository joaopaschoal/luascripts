dofile('[CONFIG] Okolnir Frost Dragons.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("OKOLNIR FROST DRAGONS HARDCORE. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack,true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true}, {_ammoBackpack, true})
			wait(200,400)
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
		SolidScripts.Check("LeaveWest", "ContinueWest")
	elseif(label == "CheckE") then
		SolidScripts.Check("LeaveEast", "ContinueEast")
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({3386, 0}, {3392, 0}, {7402, 0}, {3428, 0}, {8072, 0}, {7290, 0}, {3284, 0}, {3373, 0}, {2903, 0}, {3051, 0}, {7444, 0}, {7441, 0}, {7442, 0})
		Self.DepositItems({9661, 1}, {3029, 1}, {3061, 1}, {3732, 1}, {3450, 1}, {3583, 1})
	elseif(label == "Travel|Okolnir") then
		SolidScripts.Travel("Buddel", {"hi", "go", "okolnir", "yes"}, "Travel1")
		SolidScripts.CheckPosition(32224, 31381, 7, "TravelFail1")
	elseif(label == "Travel|Svargrond1") then
		SolidScripts.Travel("Buddel", {"hi", "go", "Svargrond", "yes"}, "Travel2")
		SolidScripts.CheckPosition(32256, 31197, 7, "TravelFail2")
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Breezelda", {"hi", "venore", "yes"}, "Travel3")
	elseif(label == "Travel|Svargrond2") then
		SolidScripts.Travel("Captain Fearless", {"hi", "svargrond", "yes"}, "Travel4")
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Rope1") then
		SolidScripts.UseRope(32155, 31439)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(32173, 31455)
	elseif(label == "Rope3") then
		SolidScripts.UseRope(32167, 31445)
	elseif(label == "Rope4") then
		SolidScripts.UseRope(32262, 31356)
    elseif(label == "Rope5") then
		SolidScripts.UseRope(32269, 31347)
	elseif(label == "Rope6") then
		SolidScripts.UseRope(32247, 31419)
	elseif(label == "Rope7") then
		SolidScripts.UseRope(32259, 31428)
	elseif(label == "Rope8") then
		SolidScripts.UseRope(32257, 31410)
	elseif(label == "Rope9") then
		SolidScripts.UseRope(32292, 31425)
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
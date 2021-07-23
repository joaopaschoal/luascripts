dofile('[CONFIG] Treasure Island Zombies.lua')
dofile('ssLib.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_stackBackpck, true}, {_rareBackpack, true}, {_goldBackpack, true}, {_suppliesBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawMaps, 5706, 3, 2)
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "BankNPC") then
		_extra = 1000
		SolidScripts.WithdrawMoney()
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
		SolidScripts.CheckItem(3725, 1)
	elseif(label == "Continue") then
		Module.Start('adv-shooter')
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({3052, 0}, {3269, 0}, {3351, 0})
		Self.DepositItems({9659, 1}, {10291, 1})
	elseif(label == "sellRare") then
		SolidScripts.SellItems(false, {3269, 3351})
	elseif(label == "sellStack") then
		SolidScripts.SellItems("Malunga", {9659, 10291})
	elseif(label == "checkSell") then
		SolidScripts.CheckVariable(_sellItems, "goSell", "skipSell")
	elseif(label == "rope1") then
		SolidScripts.UseRope(32098, 32911)
	elseif(label == "rope2") then
		SolidScripts.UseRope(32135, 32914)
	elseif(label == "rope3") then
		SolidScripts.UseRope(32144, 32947)
	elseif(label == "checkPos1") then
		SolidScripts.CheckPositionZ(8, "bHole1")
	elseif(label == "hole1") then
		SolidScripts.UseShovel(32144, 32947, "bHole1", 5731)
	elseif(label == "Travel|TI") then
		SolidScripts.Travel("Captain Waverider", {"hi", "passage", "yes"}, "Travel3")
	elseif(label == "Travel|LB2") then
		SolidScripts.Travel("Captain Waverider", {"hi", "liberty bay", "yes"}, "Travel4")
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Captain Sinbeard", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|LB") then
		SolidScripts.Travel("Captain Fearless", {"hi", "liberty bay", "yes"}, "Travel2")
	elseif(label == "FixSofts") then
		SolidScripts.RepairSofts()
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
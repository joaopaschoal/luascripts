dofile('[CONFIG] EK Deeplings Hardcore.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Hardcore Deeplings by SolidScripts, enable Walker to start!")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack,true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200,400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
		wait(200,400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "checkTower") then
		SolidScripts.CheckVariable(_tower==true, "goTower", "noTower")
	elseif(label == "checkLibrary") then
		SolidScripts.CheckVariable(_library==true, "goLibrary", "noLibrary")
	elseif(label == "checkCoral") then
		SolidScripts.CheckVariable(_library==true, "goCoral", "noCoral")
	elseif(label == "checkCoralN") then
		SolidScripts.CheckVariable(_coralNorth==true, "goCoralN", "noCoralN")
	elseif(label == "checkBoxes") then
		SolidScripts.CheckVariable(_boxSpawn==true, "goBoxes", "noBoxes")
	elseif(label == "checkSellItems") then
		SolidScripts.CheckVariable(_sellItems==true, "goSellItems", "noSellItems")
	elseif(label == "tel1") then
		SolidScripts.Teleport(NORTH, "b4tel1")
	elseif(label == "tel2") then
		SolidScripts.Teleport(NORTH, "b4tel2")
	elseif(label == "tel3") then
		SolidScripts.Teleport(EAST, "b4tel3")
	elseif(label == "hole1") then
		SolidScripts.Teleport(SOUTH, "b4hole1")
	elseif(label == "hole2") then
		SolidScripts.Teleport(EAST, "b4hole2")	
	elseif(label == "rope1") then
		SolidScripts.UseRope(33453, 31345)
	elseif(label == "rope2") then
		SolidScripts.UseRope(33188, 31988)
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false, true)
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check1") then
		SolidScripts.Check("Leave1", "Continue1")
	elseif(label == "Check2") then
		SolidScripts.Check("Leave2", "Continue2")
	elseif(label == "Check3") then
		SolidScripts.Check("Leave3", "Continue3")
	elseif(label == "Check4") then
		SolidScripts.Check("Leave4", "Continue4")
	elseif(label == "Check5") then
		SolidScripts.Check("Leave5", "Continue5")
	elseif(label == "CheckSTCoral1") then
		SolidScripts.Check("CheckSTCoral4", "CheckSTCoral2")
	elseif(label == "CheckSTCoral3") then
		SolidScripts.CheckVariable(_stayCoral==true, "Continue3", "CheckSTCoral4")	
	elseif(label == "CheckSTNorth1") then
		SolidScripts.Check("CheckSTNorth4", "CheckSTNorth2")
	elseif(label == "CheckSTNorth3") then
		SolidScripts.CheckVariable(_stayNorth==true, "Continue1", "CheckSTNorth4")
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({5895, 12}, {14044, 12}, {14041, 12}, {14013, 12}, {3029, 12}, {3032, 12}, {14010, 12}, {14012, 12}, {12730, 12}, {239, 12}, {14011, 12}, {14017, 12}, {3052, 12}, {9016, 12}, {238, 12})
		Self.DepositItems({14142, 13}, {14247, 13}, {14040, 13}, {14248, 13}, {14042, 13}, {14043, 13}, {14250, 13}, {13987, 13}, {13990, 13}, {12683, 13}, {14009, 13}, {14008, 13})
	elseif(label == "sellItems") then
		SolidScripts.SellItems("Rock In A Hard Place", {14247, 14040, 14042, 14043, 14250, 13987, 13990}, "local equipment")
		wait(500,900)
		SolidScripts.SellItems("Rock In A Hard Place", {14044, 14041, 14009, 14013, 14008, 14010, 14012, 12730, 14011, 14017}, "creature products")
	elseif(label == "GrayToVenore") then
		SolidScripts.Travel("Scrutinon", {"hi", "travel", "venore"}, "b4GrayToVenore")
	elseif(label == "VenoreToGray") then
		SolidScripts.Travel("Captain Fearless", {"hi", "gray island", "yes"}, "b4VenoreToGray")
	elseif(label == "Leave1") then
		Walker.Stop()
		Targeting.Stop()
		wait(4000,6000)
		local mobs = Self.GetTargets(1)
		if (#mobs > 2) then
			Targeting.Start()
		end
		local mobs2 = Self.GetTargets(6)
		if (#mobs2 > 0) then 
			wait(3000,5000)
			Targeting.Start()
		end
		Targeting.Start()
		Walker.Start()
	elseif(label == "TransferMoney") then
		Walker.Stop()
		moneyInBp = Self.Money()
		manaInBP = Self.ItemCount(Item.GetID(_manaPotions))
		healthInBP = Self.ItemCount(Item.GetID(_healthPotions))
		huntCost = ((_manaMaximum - manaInBP) * 50) + ((_healthMaximum - healthInBP) * 310)
		transferAmount = moneyInBp - huntCost
		if (transferAmount > 0) then
			Self.SayToNpc({"hi", "deposit all", "yes", "transfer", tostring(transferAmount), "Cumpade Washingtom", "yes"}, 65)
		end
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

if (_sortSupplies) then
	Module.Start('sort-supplies')
end

if(_screenLevel) then
 Module.Start('screen-shooter')
end
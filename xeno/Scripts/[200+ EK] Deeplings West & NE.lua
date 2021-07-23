dofile('ssLib.lua')
dofile("[CONFIG] Deeplings West & NE.lua")

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Deeplings WEST & NE by SolidScripts. Find more on WWW.SOLID-SCRIPTS.COM")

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
	elseif(label == "checkStage1") then
		SolidScripts.CheckVariable(_stage1==true, "noStage2")	
	elseif(label == "checkEast") then
		SolidScripts.CheckVariable(_northEast==true, "goEast", "noEast")
	elseif(label == "checkStage1NE") then
		SolidScripts.CheckVariable(_northEast==true, "goStage1NE", "noStage1NE")
	elseif(label == "Stage1AFterNE") then
		SolidScripts.CheckVariable(_stage1==true, "LeaveStage1NE")
	elseif(label == "checkWorker") then
		SolidScripts.CheckVariable(_workerSpawn==true, "goWorker", "noWorker")
	elseif(label == "checkWorker2") then
		SolidScripts.CheckVariable(_workerSpawn==true, "goWorker2", "noWorker2")
	elseif(label == "checkTower") then
		SolidScripts.CheckVariable(_tower==true, "goTower", "noTower")
	elseif(label == "checkTowerWest") then
		SolidScripts.CheckVariable(_tower==true, "goTowerWest", "noTowerWest")
	elseif(label == "checkFloor1") then
		SolidScripts.CheckVariable(_floor1==true, "goFloor1", "noFloor2")
	elseif(label == "checkFloor11") then
		SolidScripts.CheckVariable(_floor1==true, "goFloor11", "noFloor22")
	elseif(label == "checkFloor2") then
		SolidScripts.CheckVariable(_floor2==true, "goFloor2", "noFloor2")
	elseif(label == "checkFloor22") then
		SolidScripts.CheckVariable(_floor2==true, "goFloor22", "noFloor22")
	elseif(label == "checkFloor3") then
		SolidScripts.CheckVariable(_floor3==true, "goFloor3", "noFloor3")
	elseif(label == "checkFloor33") then
		SolidScripts.CheckVariable(_floor3==true, "goFloor33", "noFloor33")
	elseif(label == "CheckForSpiral") then
		SolidScripts.CheckVariable(_forSpiral==true, "GoForSpiral", "NoForSpiral")	
	elseif(label == "CheckForSpiral2") then
		SolidScripts.CheckVariable(_forSpiral==true, "GoForSpiral2", "NoForSpiral2")	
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
		SolidScripts.Check("Leave1", "Continue1", false)
	elseif(label == "Check2") then
		SolidScripts.Check("Leave2", "Continue2", false)
	elseif(label == "Check3") then
		SolidScripts.Check("Leave3", "Continue3", false)
	elseif(label == "Check4") then
		SolidScripts.Check("Leave4", "Continue4", false)
	elseif(label == "Check5") then
		SolidScripts.Check("Leave5", "Continue5", false)
	elseif(label == "Check6") then
		SolidScripts.Check("Leave6", "Continue6", false)
	elseif(label == "Check7") then
		SolidScripts.Check("Leave1", "Continue7")
	elseif(label == "Check8") then
		SolidScripts.Check("Leave8", "Continue8", false)
	elseif(label == "Check9") then
		SolidScripts.Check("Leave8", "Continue9")	
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({5895, 10}, {14044, 10}, {14041, 10}, {14013, 10}, {3029, 10}, {3032, 10}, {14010, 10}, {14012, 10}, {12730, 10}, {239, 10}, {14011, 10}, {14017, 10}, {3052, 10}, {9016, 10}, {238, 10})
		Self.DepositItems({14142, 11}, {14247, 11}, {14040, 11}, {14248, 11}, {14042, 11}, {14043, 11}, {14250, 11}, {13987, 11}, {13990, 11}, {12683, 11}, {14009, 11}, {14008, 11})
	elseif(label == "sellItems") then
		SolidScripts.SellItems("Rock In A Hard Place", {14247, 14040, 14042, 14250, 13987, 13990, 14043}, "local equipment")
		wait(500,900)
		SolidScripts.SellItems("Rock In A Hard Place", {14044, 14041, 14009, 14013, 14008, 14010, 14012, 12730, 14011, 14017}, "creature products")
	elseif(label == "GrayToVenore") then
		SolidScripts.Travel("Scrutinon", {"hi", "travel", "venore"}, "b4GrayToVenore")
	elseif(label == "VenoreToGray") then
		SolidScripts.Travel("Captain Fearless", {"hi", "gray island", "yes"}, "b4VenoreToGray")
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
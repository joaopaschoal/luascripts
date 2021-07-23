dofile('ssLib.lua')
dofile("[CONFIG] Deeplings Zoo M.lua")

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Deeplings Zoo & South by SolidScripts. Find more on WWW.SOLID-SCRIPTS.COM")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200,400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack,true}, {_stackBackpck, true}, {_rareBackpack, true}, {_goldBackpack, true})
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
	elseif(label == "checkDownstair") then
		SolidScripts.CheckVariable(_downstairs==true, "goDownstairs", "noDownstairs")	
	elseif(label == "checkSouth") then
		SolidScripts.CheckVariable(_south==true, "goSouth", "noSouth")
	elseif(label == "checkXTSouth") then
		SolidScripts.CheckVariable(_extendedSouth==true, "goXTSouth", "noXTSouth")
	elseif(label == "checkWestUp") then
		SolidScripts.CheckVariable(_upWest==true, "goWestUp", "noWestUp")
	elseif(label == "checkEastUp") then
		SolidScripts.CheckVariable(_upEast==true, "goEastUp", "noEastUp")
	elseif(label == "checkWaySouth") then
		SolidScripts.CheckVariable(_waySouth==true, "goWaySouth", "noWaySouth")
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
	elseif(label == "ExDown1") then
		SolidScripts.Levitate(EAST, "down", "b4ExDown1")
	elseif(label == "rope1") then
		SolidScripts.UseRope(33453, 31345)
	elseif(label == "rope2") then
		SolidScripts.UseRope(33188, 31988)
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(true, true)
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Checker1") then
		SolidScripts.Check("Leave1", "Continue1")
	elseif(label == "Checker2") then
		SolidScripts.Check("Leave2", "Continue2")
	elseif(label == "Checker3") then
		SolidScripts.Check("Leave3", "Continue3")
	elseif(label == "Checker4") then
		SolidScripts.Check("Leave4", "Continue4")
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems(5895, 14044, 14041, 14013, 3029, 3032, 14010, 14012, 12730, 239, 14011, 14017, 3052, 9016)
		Self.DepositItems({14142, 1}, {14247, 1}, {14040, 1}, {14248, 1}, {14042, 1}, {14043, 1}, {14250, 1}, {13987, 1}, {13990, 1}, {12683, 1}, {14009, 1}, {14008, 1})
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

if(_dropGold) then
	Module.Start('drop-gold')
end
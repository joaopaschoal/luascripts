dofile('[CONFIG] EK Deeplings Stage 3.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Stage 3 Deeplings by SolidScripts. Find more on WWW.SOLID-SCRIPTS.COM")

Targeting.Start()
Looter.Start()

function onLabel(label)
	print(label)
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
	elseif(label == "CheckShortExit") then
		SolidScripts.CheckVariable(_anchorExit==true, "GoShortExit", "NoShortExit")	
	elseif(label == "checkManta") then
		SolidScripts.CheckVariable(_mantaCave==true, "goManta", "noManta")
	elseif(label == "checkLManta") then
		SolidScripts.CheckVariable(_stayManta==true, "continueManta", "leaveManta")
	elseif(label == "checkTanjis") then
		SolidScripts.CheckVariable(_tanjisCave==true, "goTanjis", "noTanjis")
	elseif(label == "checkLTanjis") then
		SolidScripts.CheckVariable(_stayTanjis==true, "continueTanjis", "leaveTanjis")	
	elseif(label == "checkObujos") then
		SolidScripts.CheckVariable(_obojusCave==true, "goObujos", "noObujos")
	elseif(label == "checkLObujos") then
		SolidScripts.CheckVariable(_stayObujos==true, "continueObujos", "leaveObujos")	
	elseif(label == "checkJaul") then
		SolidScripts.CheckVariable(_jaulCave==true, "goJaul", "noJaul")	
	elseif(label == "checkStayJaul") then
		SolidScripts.CheckVariable(_stayJaul==true, "continueJaul", "leaveJaul")
	elseif(label == "checkSellItems") then
		SolidScripts.CheckVariable(_sellItems==true, "goSellItems", "noSellItems")		
	elseif(label == "ex1") then
		Targeting.Stop()
		wait(300,500)
		SolidScripts.Levitate(EAST, "down", "b4ex1")
		wait(300,500)
		Targeting.Start()
	elseif(label == "ex2") then
		Targeting.Stop()
		wait(300,500)
		SolidScripts.Levitate(WEST, "up", "b4ex2")	
		wait(300,500)
		Targeting.Start()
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
		SolidScripts.Check("leaveManta", "Continue5", false)
	elseif(label == "Check6") then
		SolidScripts.Check("leaveTanjis", "Continue6", false)
	elseif(label == "Check7") then
		SolidScripts.Check("leaveObujos", "Continue7", false)
	elseif(label == "Check8") then
		SolidScripts.Check("leaveJaul", "Continue8", false)
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({5895, 12}, {14044, 12}, {14041, 12}, {14013, 12}, {3029, 12}, {3032, 12}, {14010, 12}, {14012, 12}, {12730, 12}, {239, 12}, {14011, 12}, {14017, 12}, {3052, 12}, {9016, 12}, {238, 12})
		Self.DepositItems({14142, 13}, {14247, 13}, {14040, 13}, {14248, 13}, {14042, 13}, {14043, 13}, {14250, 13}, {13987, 13}, {13990, 13}, {12683, 13}, {14009, 13}, {14008, 13})
	elseif(label == "sellItems") then
		SolidScripts.SellItems("Rock In A Hard Place", {14247, 14040, 14042, 14250, 13987, 13990}, "local equipment")
		wait(500,900)
		SolidScripts.SellItems("Rock In A Hard Place", {14044,14043, 14041, 14009, 14013, 14008, 14010, 14012, 12730, 14011, 14017}, "creature products")
	elseif(label == "GrayToVenore") then
		SolidScripts.Travel("Scrutinon", {"hi", "travel", "venore"}, "b4GrayToVenore")
	elseif(label == "VenoreToGray") then
		SolidScripts.Travel("Captain Fearless", {"hi", "gray island", "yes"}, "b4VenoreToGray")
	elseif(label == "checkDeepManta") then
		SolidScripts.CheckVariable(_goDeepManta==true, "goDeepManta", "dontGoDeepManta")
	elseif(label == "checkDeepJaul") then
		SolidScripts.CheckVariable(_goDeepJaul==true, "goDeepJaul", "dontGoDeepJaul")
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

_lureFile = "[325+ EK] Deeplings EXTRA"
_normalFile = "[325+ EK] Deeplings EXTRA2"
_monstersLureList = {'Deepling Guard','Deepling Spellsinger','Deepling Warrior','Deepling Master Librarian','Deepling Elite','Deepling Tyrant','Shark'}

Module.Start("lure-monsters")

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
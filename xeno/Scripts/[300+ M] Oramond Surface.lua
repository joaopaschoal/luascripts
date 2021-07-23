dofile('[CONFIG] M Oramond Surface.lua')
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Oramond Surface by SolidScripts")

_lureFile = "[300+ M] Oramond Surface EXTRA"
_normalFile = "[300+ M] Oramond Surface EXTRA2"
_monstersLureList = {"Devourer", "Blood Beast", "Rot Elemental", "Bog Raider", "Quara Predator Scout", "Quara Pincher Scout", "Bog Raider", "Glooth Blob"}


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
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2) 
		--Self.WithdrawItem(3, {3577, 0, 20})
		wait(200,400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "BankNPC") then
		loadSettings("[300+ M] Oramond Surface EXTRA", "Targeting")
		wait(200,400)
		SolidScripts.WithdrawMoney()
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "RunesNPC") then
		SolidScripts.BuyRunes()
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		Self.DepositItems({21194, 10}, {21195, 10}, {9640, 10}, {3028, 10}, {3030, 10}, {3032, 10}, {9057, 10}, {3034, 10}, {21182, 10}, {3033, 10}, {3029, 10}, {11487, 10}, {5895, 10}, {11488, 10}, {3027, 10}, {3026, 10}, {11490, 10}, {3061, 10}, {11491, 10},
		{21183, 11}, {21179, 11}, {21180, 11}, {21178, 11}, {3037, 11}, {8084, 11}, {21164, 11}, {3370, 11}, {3098, 11}, {3073, 11}, {12318, 11}, {8083, 11})
	elseif(label == "Check") then
		SolidScripts.Check("Leave", "Continue")
	elseif(label == "checkTask") then
		if(_doTask or _doTask2) then
			Walker.Goto("goTask")
		else
			Walker.Goto("skipTask")
		end
	elseif(label == "Task") then
		Creature("Terrence"):Follow()
		wait(1250, 2000)
		Self.SayToNpc({"hi"}, 65)
		if (_doTask) then
			Self.SayToNpc({"rot", "rot"}, 65)
		end
		if (_doTask2) then
			Self.SayToNpc({"blood", "blood"}, 65)
		end
	--elseif(label == "Leave") then
	elseif(label == "backToCity") then
		Module.Stop("lure-monsters")
		wait(200,400)
		loadSettings("[300+ M] Oramond Surface EXTRA", "Targeting")
		wait(400,700)
		Targeting.Stop()
		Self.StopAttack()
	elseif (label == "Continue") then
		Targeting.Stop()
		Walker.Stop()
		Module.Start("lure-monsters")
		wait(2000,4000)
		Walker.Start()
		Targeting.Start()
	elseif(label == "SellStackables") then
		SolidScripts.SellItems("Alaistar", {21182, 21195, 21194})
	elseif(label == "SellRares") then
		SolidScripts.SellItems("Flint", {21183, 21164, 21178, 21179, 21180})
	elseif(label == "CheckStackables") then
		SolidScripts.CheckVariable(_sellStackables, "GoStackables", "SkipStackables")
	elseif(label == "CheckRares") then
		SolidScripts.CheckVariable(_sellRares, "GoRares", "SkipRares")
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

if(_dropGold) then
	Module.Start('drop-gold')
end

if(_screenLevel) then
	Module.Start('screen-shooter')
end

_backpacksReconnect = { {_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true} }
Module.Start('backpacks-login')
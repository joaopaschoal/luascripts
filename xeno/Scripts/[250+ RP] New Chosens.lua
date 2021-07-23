dofile("[CONFIG] New Chosens.lua")
dofile('ssLib.lua')

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("NEW CHOSENS by SolidScripts, enable Walker to start!")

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
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
		wait(200, 400)
		Walker.ConditionalGoto(Self.ItemCount(3042) < 1, "Withdraw")
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "door1") then
		SolidScripts.CheckDoors(33012, 31488, SOUTH, "b4door1")
	elseif(label == "door2") then
		SolidScripts.CheckDoors(33008, 31492, WEST, "b4door2")
	elseif(label == "door3") then
		SolidScripts.CheckDoors(33010, 31537, NORTH, "b4door3")
	elseif(label == "door4") then
		SolidScripts.CheckDoors(33010, 31537, SOUTH, "b4door4")
	elseif(label == "door5") then
		SolidScripts.CheckDoors(33061, 31529, NORTH, "b4door5")
	elseif(label == "door6") then
		SolidScripts.CheckDoors(32990, 31547, NORTH, "b4door6")
	elseif(label == "door7") then
		SolidScripts.CheckDoors(33061, 31529, SOUTH, "b4door7")
	elseif(label == "door8") then
		SolidScripts.CheckDoors(33032, 31530, EAST, "b4door8")
	elseif(label == "door9") then
		SolidScripts.CheckDoors(33032, 31530, WEST, "b4door9")
	elseif(label == "door10") then
		SolidScripts.CheckDoors(33037, 31538, SOUTH, "b4door10")
	elseif(label == "door11") then
		SolidScripts.CheckDoors(33037, 31538, NORTH, "b4door11")	
	elseif(label == "ex1") then
		SolidScripts.Levitate(NORTH, "up", "b4ex1")
	elseif(label == "ex2") then
		SolidScripts.Levitate(EAST, "down", "b4ex2")
	elseif(label == "ex3") then
		SolidScripts.Levitate(NORTH, "down", "b4ex3")
	elseif(label == "ex4") then
		SolidScripts.Levitate(WEST, "up", "b4ex4")
	elseif(label == "ex5") then
		SolidScripts.Levitate(SOUTH, "down", "b4ex5")
	elseif(label == "checkShortcut") then
		Walker.ConditionalGoto(_useShortcut==true, "goShortcut", "noShortcut")
	elseif(label == "checkSellItems") then
		Walker.ConditionalGoto(_sellItems==true, "goSellItems", "noSellItems")
	elseif(label == "lev1") then
		SolidScripts.UseLever(33062, 31527)
	elseif(label == "lev2") then
		SolidScripts.UseLever(32992, 31539)
	elseif(label == "lev3") then
		SolidScripts.UseLever(32994, 31547)
	elseif(label == "tel1") then
		SolidScripts.Teleport(NORTH, "b4tel1")
	elseif(label == "tel2") then
		SolidScripts.Teleport(NORTH, "b4tel2")
	elseif(label == "tel3") then
		SolidScripts.Teleport(NORTH, "b4tel3")	
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(false)
	elseif(label == "AmmoNPC") then
		SolidScripts.BuyAmmo()
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10409, 10}, {11673, 10}, {5881, 10}, {10410, 10}, {3028, 10}, {239, 10}, {5876, 10}, {10408, 10})
        Self.DepositItems({10385, 11}, {10387, 11}, {10384, 11}, {3428, 11}, {10386, 11})
	elseif(label == "sellItems") then
		sleep(2000)
		shopSellAllItemsFixed({10385, 10387, 10384, 10386, 10410, 10408, 10406, 10388, 10418, 10416})
		--SolidScripts.SellItems("Esrik", {10385, 10387, 10384, 10386, 10410, 10408, 10406, 10388, 10418, 10416})
	elseif(label == "FarToCor") then
		SolidScripts.Travel("Thorgrin", {"hi", "cormaya", "yes"}, "b4FarToCor")
	elseif(label == "CorToEdr") then
		SolidScripts.Travel("Pemaret", {"hi", "edron", "yes"}, "b4CorTOEdr")
	elseif(label == "EdrToVen") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "venore", "yes"}, "b4EdrToVen")
	elseif(label == "VenToEdr") then
		SolidScripts.Travel("Captain Fearless", {"hi", "edron", "yes"}, "b4VenToEdr")
	elseif(label == "EdrToCor") then
		SolidScripts.Travel("Captain Seahorse", {"hi", "cormaya", "yes"}, "b4EdrToCor")
	elseif (label == "CorToFar") then
		SolidScripts.Travel("Captain Gurbasch", {"hi", "farmine", "yes"}, "b4CorToFar")		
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

function shopSellAllItemsFixed(items)
	for key, item in pairs(items) do
		local count = countInEquipment(item)
		while Self.ShopGetItemSaleCount(item) - count > 0 do
			Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item) - count)
			sleep(1000)
		end
	end
	return 1, 0
end

function countInEquipment(item)
    local count = 0
 
    local id = Item.GetItemIDFromDualInput(item)
    local slots = {Self.Head, Self.Armor, Self.Legs, Self.Feet, Self.Amulet, Self.Weapon, Self.Ring, Self.Shield, Self.Ammo}
    for i = 1, #slots do
        local slot = slots[i]()
        if (slot.id == id) then
            count = count + math.max(slot.count, 1)
        end
    end
 
    return count
end
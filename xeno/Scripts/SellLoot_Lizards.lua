local backpacks = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15}
local sellBackpack = "Crown BackPack"
local depotBox1 = 12
local depotBox2 = 13
local depotBox3 = 15
local itemsToSell1 = {[8043] = 10, [10439] = 7, [10438] = 3}
local itemsToSell2 = {[10397] = 150, [5881] = 100, [11658] = 100}
local itemsToSell3 = {[3030] = 1500, [3032] = 300, [3033] = 100}

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
 
wait(1000)
       
function onWalkerSelectLabel(labelName) 

	
	if (labelName == "Backpacks") then
		Walker.Stop()
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren(
									{Item.GetID("Minotaur Backpack"), true},
									{Item.GetID("Fur Backpack"), true},
								    {Item.GetID("Glooth Backpack"), true},
								    {Item.GetID("Expedition Backpack"), true},
								    {Item.GetID("Gray Backpack"), true},
								    {Item.GetID("Golden Backpack"), true},
								    {Item.GetID("Beach Backpack"), true},
								    {Item.GetID("Yellow Backpack"), true},
								    {Item.GetID("Purple Backpack"), true},
								    {Item.GetID("Brocade Backpack"), true},
								    {Item.GetID("Blue Backpack"), true},
								    {Item.GetID("Deepling Backpack"), true},
								    {Item.GetID("Green Backpack"), true},
								    {Item.GetID("Red Backpack"), true},
								    {Item.GetID("Orange Backpack"), true})
		wait(1000)
		Walker.Start()
	elseif (labelName == "SellItems1") then
		sleep(500)
		for itemToSell, value in pairs(itemsToSell1) do 
			shopSellAllItemsFixed(itemToSell)
			sleep(500)
		end
	elseif (labelName == "SellItems2") then
		sleep(500)
		for itemToSell, value in pairs(itemsToSell2) do 
			shopSellAllItemsFixed(itemToSell)
			sleep(500)
		end
	elseif (labelName == "SellItems3") then
		sleep(500)
		for itemToSell, value in pairs(itemsToSell3) do 
			shopSellAllItemsFixed(itemToSell)
			sleep(500)
		end
			
	elseif (labelName == "Withdraw1") then
		for key, backpackTarget in pairs(backpacks) do 
			for itemToSell, amount in pairs(itemsToSell1) do 
				Self.WithdrawItems(depotBox1, {itemToSell, backpackTarget, amount})
				sleep(500)
			end
		end
	elseif (labelName == "Withdraw2") then
		for key, backpackTarget in pairs(backpacks) do 
			for itemToSell, amount in pairs(itemsToSell2) do 
				Self.WithdrawItems(depotBox2, {itemToSell, backpackTarget, amount})
				sleep(500)
			end
		end
	elseif (labelName == "Withdraw3") then
		for key, backpackTarget in pairs(backpacks) do 
			for itemToSell, amount in pairs(itemsToSell3) do 
				Self.WithdrawItems(depotBox3, {itemToSell, backpackTarget, amount})
				sleep(500)
			end
		end
		
	elseif (labelName == "Backpacks") then
		Walker.Stop()
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren(
									{Item.GetID("Minotaur Backpack"), true},
									{Item.GetID("Fur Backpack"), true},
								    {Item.GetID("Glooth Backpack"), true},
								    {Item.GetID("Expedition Backpack"), true},
								    {Item.GetID("Gray Backpack"), true},
								    {Item.GetID("Golden Backpack"), true},
								    {Item.GetID("Beach Backpack"), true},
								    {Item.GetID("Yellow Backpack"), true},
								    {Item.GetID("Purple Backpack"), true},
								    {Item.GetID("Brocade Backpack"), true},
								    {Item.GetID("Blue Backpack"), true},
								    {Item.GetID("Deepling Backpack"), true},
								    {Item.GetID("Green Backpack"), true},
								    {Item.GetID("Red Backpack"), true},
								    {Item.GetID("Orange Backpack"), true})
		wait(1000)
		Walker.Start()
	end
end
							
							
							
							
							
							


function shopSellAllItemsFixed(item)
    local count = countInEquipment(item)
    while Self.ShopGetItemSaleCount(item) - count > 0 do
        Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item) - count)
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
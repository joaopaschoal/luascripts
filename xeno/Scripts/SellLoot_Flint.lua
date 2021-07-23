local depotBox = 11
local backpackTarget = 1
local itemsToSell = {21183}
local amountToWithdraw = 20
local sellBackpack = "Blue BackPack"

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
 
wait(1000)
       
function onWalkerSelectLabel(labelName) 

-- Check before hunt
	if (labelName == "SellItems") then
		sleep(500)
		for key, itemToSell in pairs(itemsToSell) do 
			shopSellAllItemsFixed(itemToSell)
			sleep(500)
		end
			
							
	-- Check while hunting
	elseif (labelName == "Withdraw") then
		for key, itemToSell in pairs(itemsToSell) do 
			Self.WithdrawItems(depotBox, {itemToSell, backpackTarget, amountToWithdraw})
			sleep(500)
		end
		
	elseif (labelName == "Backpacks") then
		Walker.Stop()
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(sellBackpack), true})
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
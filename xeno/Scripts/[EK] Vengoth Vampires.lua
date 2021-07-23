---------------------------------

----------- BP SETUP ------------
local MainBP = "Brocade Backpack"       --- Your main backpack
local GoldBP = "Golden Backpack"		--- Your gold backpack (use same colors inside)
local LootBP = "Blue Backpack"			--- Your loot backpack 
local StackBP = "Green backpack"		--- Your stack backpack 
local SuppliesBP = "Purple backpack"    --- Your supplies backpack 


------ REFILL SETUP ------
local MinMana = 50 --- How many mana potions until you leave the hunt.
local MaxMana = 500 --- How many mana potions you begin the hunt with.
local IDMana = 268 --- ID Mana Potion
local CostMana = 50 --- Price Mana Potion

local MinHealth = 10 --- How many health potions until you leave the hunt.
local MaxHealth = 100 --- How many health potions you begin the hunt with.
local IDHealth = 7643 --- ID Health potion
local CostHealth = 310 --- Price Health Potion

------- EXTRA SETTINGS ------
local MinCap = 100 --- Leaves spawn when character reaches this cap.
local MinStamina = 16 * 60


 
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()
 
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
 
wait(1000)
       
function onWalkerSelectLabel(labelName) 

	-- Check before hunt
	if (labelName == "InitialCheck") then
		Walker.ConditionalGoto((Self.ItemCount(IDMana) < MaxMana) or
							(Self.ItemCount(IDHealth) < MaxHealth), "Resupply", "GoHunt")
							
	-- Check while hunting
	elseif (labelName == "Check") then
		Walker.ConditionalGoto((Self.Cap() <= MinCap) or 
							(Self.ItemCount(IDMana) < MinMana) or
							(Self.ItemCount(IDHealth) < MinHealth), "Leave", "KeepHunting")
		
	-- Depositar e Retirar grana		
	elseif (labelName == "Bank") then
		print([[Go Bank...]])
		local withdrawManas = math.max(MaxMana - Self.ItemCount(IDMana), 0)*CostMana
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(IDHealth), 0)*CostHealth
		local moneyToWithdraw = math.ceil((withdrawManas + withdrawHealths))
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (moneyToWithdraw > 0) then
			Self.SayToNpc({"withdraw " .. moneyToWithdraw, "yes"}, 65)   
		end  
		wait(1000)
		Walker.Start()
		
	-- Check stamina
	elseif (labelName == "Depositer") then
		Walker.Stop()
		wait(1000)
		if (Self.Stamina() <= MinStamina) then
			Walker.Stop()
			print([[Low stamina... leaving]])
		else
			Walker.Start()
			print([[Stamina ok, going hunt...]])
		end
 
	-- Buy Supplies
 	elseif (labelName == "PotionsNPC") then
		Walker.Stop()
		print([[Buying supplies...]])
		if (Self.ItemCount(IDMana) < MaxMana) or (Self.ItemCount(IDHealth) < MaxHealth) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(1000)
			if (Self.ItemCount(IDMana) < MaxMana) then
				BuyItems(IDMana, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(IDHealth) < MaxHealth) then
				BuyItems(IDHealth, MaxHealth)
				wait(500)
			end
			wait(500)
		end
		Walker.Start()
				
	-- Reset Backpack (Put always after bank)	
	elseif (labelName == "Backpacks") then
		Walker.Stop()
		print([[Reseting Backpacks...]])
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(GoldBP), true}, {Item.GetID(SuppliesBP), true}, {Item.GetID(LootBP), true}, {Item.GetID(StackBP), true})
		wait(1000)
		Walker.Start()
	end
end

----------------------- Functions ----------------------
function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
		Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
		wait(200, 500)
	end
end

function ShopSellAllItemsFixed(item)
    local count = countInEquipment(item)
    while Self.ShopGetItemSaleCount(item) - count > 0 do
        Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item) - count)
    end
    return 1, 0
end

function CountInEquipment(item)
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

function OrganizeSupplies()
	local items = {IDMana, IDHealth}
	local bp1 = Container(MainBP)
	for spot, item in bp1:iItems() do
		if (table.contains(items, item.id)) then
			bp1:MoveItemToContainer(spot, Container.New(SuppliesBP):Index())
			break
		end
	end
end

Self.ReachDepot = function (tries)
	local tries = tries or 3
	Walker.Stop()
	local DepotIDs = {3497, 3498, 3499, 3500}
	local DepotPos = {}
	for i = 1, #DepotIDs do
		local dps = Map.GetUseItems(DepotIDs[i])
		for j = 1, #dps do
			table.insert(DepotPos, dps[j])
		end
	end
	local function gotoDepot()
		local pos = Self.Position()
		print("Depots found: " .. tostring(#DepotPos))
		for i = 1, #DepotPos do
			location = DepotPos[i]
			Self.UseItemFromGround(location.x, location.y, location.z)
			wait(1000, 2000)
			if Self.DistanceFromPosition(pos.x, pos.y, pos.z) >= 1 then
				wait(5000, 6000)
				if Self.DistanceFromPosition(location.x, location.y, location.z) == 1 then
					Walker.Start()
					return true
				end
			else
				print("Something is blocking the path. Trying next depot.")
			end
		end
		return false
	end
	
	repeat
		reachedDP = gotoDepot()
		if reachedDP then
			return true
		end
		tries = tries - 1
		sleep(100)
		print("Attempt to reach depot was unsuccessfull. " .. tries .. " tries left.")
	until tries <= 0

	return false
end

Map.GetUseItems = function (id)
    if type(id) == "string" then
        id = Item.GetID(id)
    end
    local pos = Self.Position()
	local store = {}
    for x = -7, 7 do
        for y = -5, 5 do
            if Map.GetTopUseItem(pos.x + x, pos.y + y, pos.z).id == id then
                itemPos = {x = pos.x + x, y = pos.y + y, z = pos.z}
				table.insert(store, itemPos)
            end
        end
    end
    return store
end

----------------------- Modules ----------------------
Module.New("OrganizeSupplies", OrganizeSupplies)
--Module.New("DropVials", DropVials)
--Module.New("UseCoins", UseCoins)

Module.Start("OrganizeSupplies")
--Module.Start("DropVials")
--Module.Start("UseCoins")

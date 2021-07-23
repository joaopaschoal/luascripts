mainBP = "Brocade Backpack"
pots = {
    { pot = 238, min = 1, max = 400, cost = 120 }
}
potions = "Grey Backpack"
registerEventListener(WALKER_SELECTLABEL, "onLabel")

function onLabel(label)
	if (label == "backpacks") then
		Walker.Stop()
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true)
		wait(1000)
		Walker.Start()
 	elseif (label == "buy") then
		Walker.Stop()
		wait(1000)
		local count = 0
		local id = Item.GetItemIDFromDualInput(itemId)
		local slots = {Self.Head, Self.Armor, Self.Legs, Self.Feet, Self.Amulet, Self.Weapon, Self.Ring, Self.Shield, Self.Ammo}
		for i = 1, #slots do
			local slot = slots[i]()
			if (slot.id == id) then
				count = count + math.max(slot.count, 1)
			end
		end
		while Self.ShopGetItemSaleCount(284) - count > 0 do
			Self.ShopSellItem(284, Self.ShopGetItemSaleCount(284) - count)
			wait(50)
		end

		if (lowPots()) then
			Self.SayToNpc({"hi", "trade"}, 65)
			for _,v in ipairs(pots) do
				if (Self.ItemCount(v["pot"]) < v["max"]) then
					wait(800)
					if (Self.ItemCount(v["pot"]) < v["max"]) then
						Self.ShopBuyItem(v["pot"], (v["max"] - Self.ItemCount(v["pot"])))
						wait(200)
					end
				end
			end
		end
		wait(1000)
		Walker.Start()
	elseif (label == "spell") then
		Walker.Stop()
		while (not lowPots()) do
			if (Self.CanCastSpell("exevo gran mas frigo")) then
				Self.Cast("exevo gran mas frigo")
			end
			if (Self.CanCastSpell("exevo gran mas tera")) then
				Self.Cast("exevo gran mas tera")
			end
			if (Self.CanCastSpell("utana vid")) then
				Self.Cast("utana vid")
			end
			sleep(300)
		end
		Walker.Goto("buy")
		Walker.Start()
	end
end

function lowPots()
	for _,v in ipairs(pots) do
		if (Self.ItemCount(v["pot"]) < v["min"]) then
			return true
		end
	end
	return false
end
dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Beach Backpack"
suppliesBP = "Grey backpack"

----------- Supplies Setup -----------
potions = {
    { name = "ultimate mana potion", min = 1, max = 500, cost = 350 },
	{ name = "great mana potion", min = 1, max = 500, cost = 120 }
}

----------- Soft Setup ---------------
flgUseSoftBoots = true
softBoots = 6529
wornSoftBoots = 6530
activeSoftBoots = 3549
normalBoots = 818

----------- Extra Settings -----------
minCap = 100
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = false
flgOrganizeSupplies = true
flgUseUltimates = true

--------------------------------------
--------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("ML Train!")

function onLabel(label)
	if (label == "Backpacks") then
		Walker.Stop()
		print("Reseting Backpacks...")
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true})
		wait(1000)
		Walker.Start()
	elseif (label == "SellPotions") then
		print("Selling empty potions...")
		Walker.Stop()
		Self.SayToNpc({"hi", "trade"}, 65)
		wait(1000)
		shopSellAllItemsFixed(284)
		Walker.Start()
 	elseif (label == "BuyPotions") then
		print("Buying potions...")
		Walker.Stop()
		if (isSuppliesBelowMax(potions)) then
			Self.SayToNpc({"hi", "trade"}, 65)
			buySupplies(potions)
		end
		wait(1000)
		Walker.Start()
	elseif (label == "StartMLTrain") then
		print("Start ML Train!")
		Walker.Stop()
		local manaPotion = "great mana potion"
		while (not isSuppliesBelowMin(potions)) do
		    if (getManaPercent() < 100) then
			    Self.UseItemWithMe(manaPotion)
			end
			if (Self.CanCastSpell("exevo gran mas vis")) then
				Self.Cast("exevo gran mas vis")
			end
			if (Self.CanCastSpell("exevo gran mas flam")) then
				Self.Cast("exevo gran mas flam")
			end
			if (Self.CanCastSpell("exevo vis hur")) then
				Self.Cast("exevo vis hur")
			end
			if (Self.CanCastSpell("exevo gran vis lux")) then
				Self.Cast("exevo gran vis lux")
			end
			if (Self.CanCastSpell("exura vita")) then
				Self.Cast("exura vita")
			end
			if (Self.CanCastSpell("utana vid")) then
				Self.Cast("utana vid")
			end
			
			if (flgUseUltimates) then
				if (getManaPercent() < 10) then
					manaPotion = "ultimate mana potion"
				elseif (getManaPercent() > 90) then
					manaPotion = "great mana potion"
				end
			end
			
			
			if (flgUseSoftBoots) then
				if (Self.Feet().id ~= activeSoftBoots) and (Self.ItemCount(softBoots) > 0) then
					if (Self.Feet().id ~= softBoots) then
					    Self.Equip(softBoots, 'feet')
					else
						Self.Equip(normalBoots, 'feet')
					end
				elseif (Self.Feet().id == wornSoftBoots) then
					break
				end
			end
			sleep(200)
		end
		if (flgUseSoftBoots and Self.Feet().id == wornSoftBoots) then
			Self.Equip(normalBoots, 'feet')
			Walker.Goto("RepairSoftBoots")
		else
			Walker.Goto("MoveToNpc")
		end
		Walker.Start()
	elseif (label == "TravelVenore") then
		Walker.Stop()
		travelToCity("venore")
		Walker.Start()
	elseif (label == "TravelEdron") then
		Walker.Stop()
		travelToCity("edron")
		Walker.Start()
	end
end



if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end
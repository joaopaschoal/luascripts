dofile('jpLib.lua')

local backpacks = {
	"Jewelled Backpack",
	"Minotaur Backpack",
	"Fur Backpack",
	"Glooth Backpack",
	"Expedition Backpack", 
	"Gray Backpack", 
	"Golden Backpack",
	"Beach Backpack",
	"Yellow Backpack",
	"Purple Backpack",
	"Brocade Backpack", 
	"Blue Backpack",
	"Deepling Backpack",
	"Green Backpack",
	"Orange Backpack",
	"Red Backpack"
}
local sellBackpack = "Crown BackPack"
local depotBox = 6
local itemsToSell = {
	"Gold Ring", "Demon Shield", "Mastermind Shield", "Demonrage Sword", "Golden Legs", "Magic Plate Armor", "Skullcracker Armor",
	"Nightmare Blade", "Glacier Kilt", "Skullcracker Armor", "Shockwave Amulet", "Crystal Crossbow", "Magma Coat", "Lightning Legs"
}
local minCap = 400

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
print("Sell Loot Rashid!")
 
wait(1000)
       
function onWalkerSelectLabel(label)
	
	if (label == "Backpacks") then
		Self.CloseContainers()
		wait(1000)
		mainBP = Self.OpenMainBackpack(true)
		for _, bp in pairs(backpacks) do
			mainBP:OpenChildren(bp)
			Container.GetLast():Minimize()
			wait(200)
		end
		wait(1000)
	elseif (label == "SellItems") then
		follow('Rashid', 2000)
		sellLoot(itemsToSell)
	elseif (label == "Withdraw") then
		dpContainer = Self.OpenDepot()
		wait(200)
		dpContainer:UseItem(depotBox, true)
		dpContainer:Minimize()
		wait(1000)
		for _, bp in pairs(backpacks) do
			bpContainer = Container.New(bp)
			while (bpContainer:isOpen() and bpContainer:Index() >= 0 and not bpContainer:isFull() and not dpContainer:isEmpty() and Self.Cap() > minCap) do
				print('BP '..bpContainer:Name()..' (Index: '..bpContainer:Index()..') '..(bpContainer:ItemCapacity() - bpContainer:EmptySlots() + 1) ..'/'..bpContainer:ItemCapacity())
				dpContainer:MoveItemToContainer(0, bpContainer:Index())
				wait(500)
			end
		end
		
	-- Rashid Check Location
	elseif (label == "ChkRashidLocation") then
		dayOfWeek = os.date("*t").wday
		if (dayOfWeek == 1) then
			Walker.Goto("GoCarlin")
		elseif (dayOfWeek == 2) then
			Walker.Goto("GoSvargrond")
		elseif (dayOfWeek == 3) then
			Walker.Goto("GoLibertyBay")
		elseif (dayOfWeek == 4) then
			Walker.Goto("GoPortHope")
		elseif (dayOfWeek == 5) then
			Walker.Goto("GoAnkrahmun")
		elseif (dayOfWeek == 6) then
			Walker.Goto("GoDarashia")
		elseif (dayOfWeek == 7) then
			Walker.Goto("GoEdron")
		end
	
	elseif (label == "ReachRashid") then
		dayOfWeek = os.date("*t").wday
		if (dayOfWeek == 1) then
			Walker.Goto("GoCarlinDPGarden")
		elseif (dayOfWeek == 2) then
			Walker.Goto("GoSvargrondTavern")
		elseif (dayOfWeek == 3) then
			Walker.Goto("GoLibertyBayTavern")
		elseif (dayOfWeek == 4) then
			Walker.Goto("GoPortHopeTavern")
		elseif (dayOfWeek == 5) then
			Walker.Goto("GoAnkrahmunTavern")
		elseif (dayOfWeek == 6) then
			Walker.Goto("GoDarashiaBar")
		elseif (dayOfWeek == 7) then
			Walker.Goto("GoEdronTavern")
		end
			
	-- Travels
	elseif (label == "TravelCarlin") then
		Walker.Stop()
		travelToCity("carlin")
		Walker.Start()
	elseif (label == "TravelSvargrond") then
		Walker.Stop()
		travelToCity("svargrond")
		Walker.Start()
	elseif (label == "TravelLibertyBay") then
		Walker.Stop()
		travelToCity("liberty bay")
		Walker.Start()
	elseif (label == "TravelPortHope") then
		Walker.Stop()
		travelToCity("port hope")
		Walker.Start()
	elseif (label == "TravelAnkrahmun") then
		Walker.Stop()
		travelToCity("ankrahmun")
		Walker.Start()
	elseif (label == "TravelDarashia") then
		Walker.Stop()
		travelToCity("darashia")
		Walker.Start()
	elseif (label == "TravelEdron") then
		Walker.Stop()
		travelToCity("edron")
		Walker.Start()
	end
end


Module.Start("useCoins")
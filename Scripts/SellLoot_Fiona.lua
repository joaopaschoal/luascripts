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
local depotBox = 11
local itemsToSell = {"Demon Horn", "Mystical Hourglass"}
local minCap = 1000

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
print("Sell Loot Fiona!")
 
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
	end
end


Module.Start("useCoins")
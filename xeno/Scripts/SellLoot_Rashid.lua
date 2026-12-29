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
	"Albino Plate","Buckle","Crystalline Armor","Divine Plate","Dragon Scale Mail","Dwarven Armor","Flower Dress","Glacier Robe","Golden Armor",
	"Goo Shell","Hibiscus Dress","Lavos Armor","Leopard Armor","Lightning Robe","Magic Plate Armor","Magma Coat","Mammoth Fur Cape","Paladin Armor",
	"Pirate Shirt","Skullcracker Armor","Swamplair Armor","Terra Mantle","Coconut Shoes","Crocodile Boots","Fur Boots","Glacier Shoes",
	"Lightning Boots","Magma Boots","Oriental Shoes","Patched Boots","Pirate Boots","Steel Boots","Terra Boots","Bandana","Bonelord Helmet",
	"Cobra Crown","Devil Helmet","Flower Wreath","Glacier Mask","Helmet of The Lost","Krimhorn Helmet","Lightning Headband","Magma Monocle",
	"Pirate Hat","Ragnir Helmet","Skull Helmet","Terra Hood","Witch Hat","Ancient Amulet","Beetle Necklace","Crystal Necklace","Crystal Ring",
	"Death Ring","Demonbone Amulet","Emerald Bangle","Glacier Amulet","Gold Ring","Horn","Leviathan's Amulet","Lightning Pendant","Magma Amulet",
	"Onyx Pendant","Platinum Amulet","Ring of the Sky","Ruby Necklace","Sacred Tree Amulet","Scarab Amulet","Shockwave Amulet","Silver Brooch",
	"Terra Amulet","Glacier Kilt","Golden Legs","Leaf Legs","Lightning Legs","Magma Legs","Mammoth Fur Shorts","Pirate Knee Breeches","Terra Legs",
	"Doll","Hieroglyph Banner","Light Shovel","Model Ship","Pharaoh Banner","Pirate Voodoo Doll","Voodoo Doll","War Horn","Bone Shield",
	"Castle Shield","Dark Shield","Demon Shield","Griffin Shield","Mastermind Shield","Medusa Shield","Norse Shield","Rift Shield","Scarab Shield",
	"Tempest Shield","Tortoise Shield","Abyss Hammer","Amber Staff","Assassin Dagger","Beastslayer Axe","Berserker","Blacksteel Sword",
	"Blessed Sceptre","Brutetamer's Staff","Chain Bolter","Chaos Mace","Composite Hornbow","Cranial Basher","Crystal Crossbow","Crystal Mace",
	"Crystal Sword","Daramian Mace","Daramian Waraxe","Demonrage Sword","Diamond Sceptre","Djinn Blade","Dragon Slayer","Dragonbone Staff",
	"Dreaded Cleaver","Elvish Bow","Epee","Furry Club","Guardian Halberd","Hammer of Wrath","Headchopper","Heavy Mace","Heavy Machete","Heavy Trident",
	"Heroic Axe","Jade Hammer","Lunar Staff","Mammoth Whopper","Mercenary Sword","Mycological Bow","Mystic Blade","Naginata","Nightmare Blade",
	"Noble Axe","Orcish Maul","Pair of Iron Fists","Pharaoh Sword","Relic Sword","Rift Bow","Rift Crossbow","Rift Lance","Royal Axe","Ruthless Axe",
	"Sapphire Hammer","Silver Dagger","Spiked Squelcher","Taurus Mace","The Justice Seeker","Vile Axe","War Axe","Wyvern Fang"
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
--[[########################## NAKUU's HUD ##########################]]--

fileName = '[300+ M] Oramond Surface' -- without .xbst at the end

titleColor = {r = 30, g = 144, b = 255} -- Color of Titles ("Loot List", "Supplies List")
itemColor = {r = 238, g = 233, b = 191} -- Color of Item's Name (ie. "mana potion", "gold coin" etc.)
countColor = {r = 232, g = 232, b = 232} -- Color of Item's Amount (number next to item's name) 
itemTotalColor = {r = 30, g = 144, b = 255} -- Color of 'Total' Titles ("Earned", "Wasted", "Profit", "Experience", "Time")
countTotalColor = {r = 232, g = 232, b = 232} -- Color of Info next to 'Total' Titles (ie. "00h 52m", "43242 gp (20564 gp/h)")

--erg = Note (GetSystemMetrics (0))
--print (erg)
--[[########################## NAKUU's HUD ##########################]]--

HUD.New(70, 30, "NAKUU HUD 1.0", titleColor.r, titleColor.g, titleColor.b)

HUDLootList = HUD.New(10, 50, "Loot List:", titleColor.r, titleColor.g, titleColor.b)
HUDSuppliesList = HUD.New(10, 90, "Supplies List:", titleColor.r, titleColor.g, titleColor.b)

HUDEarned = HUD.New(10, 70, "Earned:", itemTotalColor.r, itemTotalColor.g, itemTotalColor.b)
HUDWasted = HUD.New(10, 110, "Spent:", itemTotalColor.r, itemTotalColor.g, itemTotalColor.b)
HUDProfit = HUD.New(10, 150, "Profit:", itemTotalColor.r, itemTotalColor.g, itemTotalColor.b)

HUDExp = HUD.New(10, 170, "Experience:", itemTotalColor.r, itemTotalColor.g, itemTotalColor.b)
HUDTime = HUD.New(10, 190, "Time:", itemTotalColor.r, itemTotalColor.g, itemTotalColor.b)

offset = 0
offset2 = 0

Experience = HUD.New(140, 170, "", countTotalColor.r, countTotalColor.g, countTotalColor.b)
Timer = HUD.New(140, 190, "", countTotalColor.r, countTotalColor.g, countTotalColor.b)
 
TotalLoot = HUD.New(140, 70, "", countTotalColor.r, countTotalColor.g, countTotalColor.b)
TotalSupplies = HUD.New(140, 110, "", countTotalColor.r, countTotalColor.g, countTotalColor.b)
TotalProfit = HUD.New(140, 150, "", countTotalColor.r, countTotalColor.g, countTotalColor.b)

HUDSupplies = {}
HUDSuppliesNames = {}
HUDLoot = {}

SessionStart = os.time()
ExperienceStart = Self.Experience()

DepotIDs = {3497, 3498, 3499, 3500}
LootNumbers = {}
SuppliesNumbers = {}


-- Remake to read loot list from backpacks ?
-- Container:GetItemData(spot)
-- function Container:ItemCount()

--LootIDs = {}
--SuppliesIDs = {}

--[[
local containers = Container.GetAll()
for j=1 , #containers do
	local c = Container.New(containers[j])
	local ContainerName = string.gmatch(c:Name(), "%S+")
	local IsContainer = false
	for k in ContainerName do
		if k == "Backpack" or k == "Bag" then
			IsContainer = true
		end
	end
	if IsContainer then
		if j ~= 1 then
			local itemsNumber = c:ItemCount()
			print(itemsNumber)
			for i=0, itemsNumber - 1 do
				local item = c:GetItemData(i)
				--print(item.id)
				local isNextBackpack = false
				local itemName = string.gmatch(Item.GetName(item.id), "%S+")
				print(Item.GetName(item.id))
				local notBackpack = true
				for k in itemName do
					if k == "Backpack" or k == "Bag" then
						notBackpack = false
					end
				end
				if (not table.contains(LootNumbers, item.id)) and notBackpack then
					table.insert(LootNumbers, item.id)
					--print("x")
					LootIDs[item.id] = { id = item.id, vamount = c:CountItemsOfID(item.id), samount = 0}
					--print("x2")
					HUDLoot[item.id] = HUD.New(140, 250+(#LootIDs * 15)+50, item.id.." (".."x"..")", R2, G2, B2)
					--HUDLoot[item.id] = HUD.New(140, 250, "x", R2, G2, B2)
					print(item.id)
				else
					--HUDLoot[item.id]:SetText(c:CountItemsOfID(item.id).." lol")
				end
			end
		end
	end
end
]]--

io.input("..\\Settings\\"..fileName..".xbst")
LootIDs = {}
SuppliesIDs = {}

local suppliesLines = {}
local lootLines = {}
for line in io.lines() do
	if string.find(line:lower(), "action=") then
		table.insert(lootLines, line:lower())
	elseif string.find(line:lower(), "item id=") then
		table.insert(suppliesLines, line:lower())
	end
end

local numbers = {}
for i=1, #lootLines do
	table.insert(numbers, string.match(lootLines[i], "%d+"))
end

for i=1, #numbers do
	--if tonumber(numbers[i]) ~= 3031 then
	LootIDs[#LootIDs + 1] = { id = tonumber(numbers[i]), vamount = 0, samount = 0, hud = false}
	--end
end

local numbersSupplies = {16141}
for i=1, #suppliesLines do
	table.insert(numbersSupplies, string.match(suppliesLines[i], "%d+"))
end

for i=1, #numbersSupplies do
	SuppliesIDs[#SuppliesIDs + 1] = { id = tonumber(numbersSupplies[i]), vamount = 0, samount = 0, mamount = 0, uamount = 0, hud = false}
end

-- Maybe -- add start values = -1 and if -1 then do first check for all items amount to not count those looted before hud started

local Wasted = 0
local Looted = 0

local HUDsL = 0
HUD.CountLoot = function(c)
	local LootPrice = 0
	for i=1, #LootIDs do
		local TempAmount = 0
		local containers = Container.GetAll()
		for j=1 , #containers do
			local c = Container.New(containers[j])
			local ContainerName = string.gmatch(c:Name(), "%S+")
			local IsContainer = false
			for k in ContainerName do
				if k == "Backpack" or k == "Bag" or k == "Box" or k == "box" then
					IsContainer = true
				end
			end
			if IsContainer then
				if j ~= 1 then
					TempAmount = TempAmount + c:CountItemsOfID(LootIDs[i].id)
				end
			end
		end
		if TempAmount < LootIDs[i].vamount then -- Next Backpack
			LootIDs[i].samount = LootIDs[i].samount + LootIDs[i].vamount
			LootIDs[i].vamount = TempAmount
		else
			LootIDs[i].vamount = TempAmount
		end
		local TempPrice = LootIDs[i].samount + LootIDs[i].vamount
		if LootIDs[i].hud then
			HUDLoot[LootIDs[i].id]:SetText(TempPrice.." ("..(TempPrice * Item.GetValue(LootIDs[i].id)).." gp)")
		elseif LootIDs[i].vamount > 0 and not LootIDs[i].hud then
			offset = offset + 15
			HUDsL = HUDsL + 1
			LootIDs[i].hud = true
			HUD.New(20, 50+(HUDsL * 15), string.sub(Item.GetName(LootIDs[i].id), 1, 15), itemColor.r, itemColor.g, itemColor.b)
			HUDLoot[LootIDs[i].id] = HUD.New(120, 50+(HUDsL * 15), "0", countColor.r, countColor.g, countColor.b)
			
			HUD.ChangePosition()
		end

		LootPrice = LootPrice + (LootIDs[i].samount + LootIDs[i].vamount) * Item.GetValue(LootIDs[i].id)
	end
	Looted = LootPrice
	TotalLoot:SetText(LootPrice .. " gp")
end

local HUDsS = 0
HUD.CountWaste = function(c)
	local SuppliesWasted = 0
	for i=1, #SuppliesIDs do
		local TempAmount = Self.ItemCount(SuppliesIDs[i].id)
		if TempAmount > SuppliesIDs[i].vamount then -- Refilled -- !! ONLY IF CLOSE TO NPC OR IN DEPO !!
			SuppliesIDs[i].samount = SuppliesIDs[i].samount + SuppliesIDs[i].uamount
			SuppliesIDs[i].mamount = TempAmount
			SuppliesIDs[i].vamount = TempAmount
		else -- Supply used
			SuppliesIDs[i].vamount = TempAmount
			SuppliesIDs[i].uamount = SuppliesIDs[i].mamount - TempAmount
		end
		local TempPrice = SuppliesIDs[i].samount + SuppliesIDs[i].uamount
		if SuppliesIDs[i].hud then
			HUDSupplies[SuppliesIDs[i].id]:SetText(TempPrice.." ("..(TempPrice * Item.GetCost(SuppliesIDs[i].id)).." gp)")
		elseif SuppliesIDs[i].uamount > 0 and not SuppliesIDs[i].hud then
			offset2 = offset2 + 15
			HUDsS = HUDsS + 1
			SuppliesIDs[i].hud = true
			HUDSuppliesNames[SuppliesIDs[i].id] = HUD.New(20, 110+(HUDsS * 15), string.sub(Item.GetName(SuppliesIDs[i].id), 1, 15), itemColor.r, itemColor.g, itemColor.b)
			HUDSupplies[SuppliesIDs[i].id] = HUD.New(120, 110+(HUDsS * 15), "0", countColor.r, countColor.g, countColor.b)

			HUD.ChangePosition()
		end
		SuppliesWasted = SuppliesWasted + (SuppliesIDs[i].samount + SuppliesIDs[i].uamount) * Item.GetCost(SuppliesIDs[i].id)
	end
	Wasted = SuppliesWasted
	TotalSupplies:SetText(SuppliesWasted .. " gp")
end

HUD.ChangePosition = function()
	local countTrues = 0
	for i=1, #SuppliesIDs do
		if SuppliesIDs[i].hud then
			HUDSuppliesNames[SuppliesIDs[i].id]:SetPosition(20, 110 + (countTrues * 15) + offset)
			HUDSupplies[SuppliesIDs[i].id]:SetPosition(120, 110 + (countTrues * 15) + offset)
			countTrues = countTrues + 1
		end
	end
	HUDSuppliesList:SetPosition(10, 90 + offset)
	HUDExp:SetPosition(10, 170 + offset + offset2)
	HUDTime:SetPosition(10, 190 + offset + offset2)
	Experience:SetPosition(110, 170 + offset + offset2)
	Timer:SetPosition(110, 190 + offset + offset2)
	HUDEarned:SetPosition(10, 70 + offset)
	TotalLoot:SetPosition(110, 70 + offset)
	HUDWasted:SetPosition(10, 110 + offset + offset2)
	TotalSupplies:SetPosition(110, 110 + offset + offset2)
	HUDProfit:SetPosition(10, 150 + offset + offset2)
	TotalProfit:SetPosition(110, 150 + offset + offset2)
end

local HUDUpdateStart = true
Module.New('HUD-Update', function(module)
	if HUDUpdateStart then
		-- Timer
		local TimeDifference = os.difftime(os.time(), SessionStart)
		h = string.format("%02.f", math.floor(TimeDifference/3600));
		m = string.format("%02.f", math.floor(TimeDifference/60 - (h*60)));
		Timer:SetText(h.."h "..m.."m")
		
		-- Check NPC
		local noNPC = true
		local spectators = Self.GetSpectators()
		for _, cid in ipairs(spectators) do
			if cid:isNpc() then
				noNPC = false
				break
			end
		end

		-- Count
		local DepotPos = {}
		for i = 1, #DepotIDs do
			local dps = Map.GetUseItems(DepotIDs[i])
			for j = 1, #dps do
				table.insert(DepotPos, dps[j])
			end
		end
		local MainC = Container.GetFirst()
		if tostring(#DepotPos) == '0' and MainC:isOpen() and noNPC then
			HUD.CountLoot() -- Count Loot
			HUD.CountWaste() -- Count Waste
		end
		
		-- Experience
		Experience:SetText(Self.Experience() - ExperienceStart)
		
		-- Profit
		local Profit = Looted - Wasted
		if Profit < 0 then
			HUDProfit:SetText("Loss:")
			Profit = math.abs(Profit)
		else
			HUDProfit:SetText("Profit:")
		end
		TotalProfit:SetText(Profit  .. " gp" .. " (" .. (math.floor(Profit / (TimeDifference/3600))) .. " gp/h)")
		
		module:Delay(1000)
	end
end)

--[[########################## CHAT ##########################]]--
function onSpeak(chat, msg)
	chat:SendYellowMessage(Self.Name(), msg)
	 cmd = {}
     for i in string.gmatch(msg, "%a+") do
       table.insert(cmd, i)
     end
	
	if cmd[1] == "help" then
		chat:SendOrangeMessage("Commands","\nreset - Resets the HUD\nss - Screenshot\nadd loot ID - Add ID to the loot list\nadd supply ID - add ID to the supplies list")
	elseif cmd[1] == "ss" then
		screenshot(Self.Name() .. "_" .. os.date("%H.%M.%S"))
	elseif cmd[1] == "reset" then
		SessionStart = os.time()
		ExperienceStart = Self.Experience()		
		for i=1, #LootIDs do
			LootIDs[i].samount = 0
			LootIDs[i].vamount = 0
		end
		for i=1, #SuppliesIDs do
			SuppliesIDs[i].samount = 0
			SuppliesIDs[i].vamount = 0
			SuppliesIDs[i].uamount = 0
			SuppliesIDs[i].mamount = 0
		end
	elseif cmd[1] == "start" then
		HUDUpdateStart = true
	elseif cmd[1] == "add" then
		for i in string.gmatch(msg, "%d+") do
			if cmd[2] == "loot" then
				LootIDs[#LootIDs + 1] = { id = tonumber(i), vamount = 0, samount = 0, hud = false}
			elseif cmd[2] == "supply" then
				SuppliesIDs[#SuppliesIDs + 1] = { id = tonumber(i), vamount = 0, samount = 0, mamount = 0, uamount = 0, hud = false}
				chat:SendOrangeMessage("NakuuHUD", Item.GetName(tonumber(i)).." added")
			end
		end
	elseif cmd[1] == "pause" then
		HUDUpdateStart = false
	else
		chat:SendOrangeMessage("NakuuHUD", "Unknown command. Type 'help' for command list.")
	end
end

function onClose(chat)
        --[[if file then
                print("File saved!")
                file:write("\t</control>\n")
                file:write("</panel>\n")
                file:close()
        end]]--
end

local chat = Channel.Open("NakuuHUD", onSpeak, onClose)
chat:SendOrangeMessage("NakuuHUD", "Welcome to NakuuHUD! Type 'help' for command list.")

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
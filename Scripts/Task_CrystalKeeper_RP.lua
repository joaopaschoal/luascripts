dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Backpack of Holding"
suppliesBP = "Grey backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"
energyRingBP = "Beach Backpack"
ammoBP = "Red Backpack"

----------- Supplies Setup -----------
potions = {
	{ name = "ultimate spirit potion", min = 60, max = 1000, cost = 350 }
}
runes = {
	{ name = "avalanche rune", min = 200, max = 1400, cost = 45 }
}
ammo = {
	{ name = "crystalline arrow", min = 300, max = 900, cost = 20, bp = ammoBP }
}

----------- Healer Setup -----------
healthPotion = ""
manaPotion = "ultimate spirit potion"
flgCastSpellWhenManaFull = true
spellWhenManaFull = "utani hur"

----------- Food Setup -----------
flgWithdrawFood = true
foodDepotBox = 16
foodItem = "brown mushroom"
foodBPTarget = 0
foodAmount = 100

----------- Extra Settings -----------
minCap = 200
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true
flgOrganizeSupplies = true

--------------------------------------
--------------------------------------


----------- Task Data -----------
local repairCrystalId = 15703
local extractionCrystalId = 15696
local damagedCrystalId = 15796
local deadCrusherId = 16194
local freshDeadCrusherId = 16197
local fixedCrystals = 0
local gatheredSparks = 0
local fixedCrystalsGoal = 8
local gatheredSparksGoal = 10
local rangeChkX = 2
local rangeChkY = 2
local maxAttemps = 8

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("RP CrystalKeeper Tasks!")

wait(1000)

function isTasksDone()
	return fixedCrystals >= fixedCrystalsGoal and gatheredSparks >= gatheredSparksGoal
end


function onLabel(label)
	print(label)

	if (label == "Backpacks") then
		Walker.Stop()
		print("Reseting Backpacks...")
		wait(1000)
		Self.CloseContainers()
		wait(1000)
		Self.OpenMainBackpack(true):OpenChildren({Item.GetID(suppliesBP), true}, {Item.GetID(stackBP), true}, {Item.GetID(rareBP), true}, {Item.GetID(goldBP), true}, {Item.GetID(energyRingBP), true}, {Item.GetID(ammoBP), true})
		wait(1000)
		Walker.Start()
		
 	elseif (label == "WithdrawFood") then
		Walker.Stop()
		print("Withdrawing food...")
		local foodItemId = Item.GetID(foodItem)
		if (flgWithdrawFood and Self.ItemCount(foodItemId) < foodAmount) then
			Self.WithdrawItems(foodDepotBox, {foodItemId, foodBPTarget, (foodAmount - Self.ItemCount(foodItemId))})
		end
		Walker.Start()
	
	elseif (label == "StartTasksChecking") then
		fixedCrystals = 0
		gatheredSparks = 0
		Module.Start("checkDamagedCrystalsTask")
		Module.Start("checkDeadCrushersTask")
		
	elseif (label == "CheckTaskDone") then
		Walker.ConditionalGoto(isTasksDone(), "Leave", "KeepDoingTask")
		
	elseif (label == "DropTaskItems") then
		local p = Self.Position()
		wait(1000)
		Self.DropItem(p.x, p.y, p.z, repairCrystalId, 1)
		wait(1000)
		Self.DropItem(p.x, p.y, p.z, extractionCrystalId, 1)
	
	-- Last onLabel end:
	end
end

function distanceX(pos)
	return math.abs(pos.x-Self.Position().x)
end

function distanceY(pos)
	return math.abs(pos.y-Self.Position().y)
end

function distance(pos)
	return distanceX(pos) + distanceY(pos)
end


function checkFloor(itemId, rangeX, rangeY)
	rangeX = rangeX or 7
	rangeY = rangeY or 5
	local p = Self.Position()
	for x = -rangeX, rangeX do
		for y = -rangeY, rangeY do
			if (itemId == Map.GetTopUseItem(p.x+x, p.y+y, p.z).id) then
				return {x=p.x+x, y=p.y+y, z=p.z}
			end
		end
	end
end

function moveToPos(pos, rangeX, rangeY)
	rangeX = rangeX or 7
	rangeY = rangeY or 5
	Walker.Stop()
	myPos = Self.Position()
	while (distance(pos) > 2 and distanceX(pos) <= rangeX and distanceY(pos) <= rangeY) do
		print('Distance is: '..distance(pos)..' RangeX: '..rangeX..', RangeY: '..rangeY)
		
		local stepDir = Map.GetDirectionTo(Self.Position(), pos)
		local incX = (stepDir == EAST or stepDir == NORTHEAST or stepDir == SOUTHEAST) and 1 or ( (stepDir == WEST or stepDir == NORTHWEST or stepDir == SOUTHWEST) and -1 or 0)
		local incY = (stepDir == SOUTH or stepDir == SOUTHEAST or stepDir == SOUTHWEST) and 1 or ( (stepDir == NORTH or stepDir == NORTHWEST or stepDir == NORTHWEST) and -1 or 0)
		print('MyPos is: X='..myPos.x..', Y='..myPos.y..', Z='..myPos.z)
		print('New Pos is: X='..(myPos.x + incX)..', Y='..(myPos.y + incY))
		
		if (incX > 0) then
			print('Step East')
			Self.Step(EAST)
		elseif (incX < 0) then
			print('Step West')
			Self.Step(WEST)
		end
		if (incY > 0) then
			print('Step South')
			Self.Step(SOUTH)
			wait(500)
		elseif (incY < 0) then
			print('Step North')
			Self.Step(NORTH)
			wait(500)
		end
		
		--end
		wait(200)
		myPos = Self.Position()
	end
	Walker.Start()
end

function checkDamagedCrystalsTask(module)
	if fixedCrystals < fixedCrystalsGoal then
		damagedCrystalPos = checkFloor(damagedCrystalId, rangeChkX, rangeChkY)
		if damagedCrystalPos then
			Targeting.Stop()
			Looter.Stop()
			
			
			local attemps = 0
			print('zerou')
			while Map.GetTopUseItem(damagedCrystalPos.x, damagedCrystalPos.y, damagedCrystalPos.z).id == damagedCrystalId and attemps < maxAttemps do
				moveToPos(damagedCrystalPos, rangeChkX, rangeChkY)
				Self.UseItemWithGround(repairCrystalId, damagedCrystalPos.x, damagedCrystalPos.y, damagedCrystalPos.z)
				attemps = attemps+1
				print('tentativa '..attemps)
				wait(500)
			end
			fixedCrystals = fixedCrystals + 1
			print('Fixed crystals: '..fixedCrystals)
			
			
			Targeting.Start()
			Looter.Start()
		end
	else
		print('Module repari crystals stopped')
		module:Stop()
	end
end

function checkDeadCrushersTask(module)
	if gatheredSparks < gatheredSparksGoal then
		deadCrushedPos = checkFloor(deadCrusherId, rangeChkX, rangeChkY)
		freshDeadCrushedPos = checkFloor(freshDeadCrusherId, rangeChkX, rangeChkY)
		if deadCrushedPos then
			Targeting.Stop()
			Looter.Stop()
			
			
			local attemps = 0
			print('zerou')
			while Map.GetTopUseItem(deadCrushedPos.x, deadCrushedPos.y, deadCrushedPos.z).id == deadCrusherId and attemps < maxAttemps do
				moveToPos(deadCrushedPos, rangeChkX, rangeChkY)
				Self.UseItemWithGround(extractionCrystalId, deadCrushedPos.x, deadCrushedPos.y, deadCrushedPos.z)
				attemps = attemps+1
				print('tentativa '..attemps)
				wait(500)
			end
			gatheredSparks = gatheredSparks + 1
			print('Gathered sparks: '..gatheredSparks)
			
			Targeting.Start()
			Looter.Start()
		end
		if freshDeadCrushedPos then
			Walker.Stop()
			wait(15*1000)
			Walker.Start()
		end
	else
		print('Module dead crusheds stopped')
		module:Stop()
	end
end

Module.New("checkDamagedCrystalsTask", checkDamagedCrystalsTask, false)
Module.New("checkDeadCrushersTask", checkDeadCrushersTask, false)

if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end
if (flgDropVials) then
	Module.Start("dropVials")
end
if (flgCastSpellWhenManaFull) then
	Module.Start("castSpellWhenManaFull")
end
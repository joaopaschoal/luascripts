local target = "Cumpade Washingtom" -- Character name to follow. 
local attempts = 0
local maxAttempts = 20
local floorChangers = {
	ladders   = {up   = {1948, 1968, 5542, 7771},
			     down = {369, 411, 412, 432, 433, 482, 5544, 7182, 7478, 7767}},
	
	holes     = {up   = {},
	             down = {293, 294, 385, 394, 594, 595, 609, 615, 868, 1067, 1080}},
	
	ropeSpots = {up   = {386, 421, 12935, 14238, 17238, 21966},
	             down = {}},
	
	stairs    = {up   = {855, 856, 1947, 1950, 1952, 1954, 1956, 1957, 1958, 1962, 1966, 1977, 1978, 5257, 5258, 6910, 6911, 6915, 7542, 7544, 7548, 7729, 8657, 14934, 14939, 20255, 20491, 20492, 22156, 22565, 22566, 23862, 29109, 29137, 30759, 30760, 30761, 30917},
	             down = {413, 414, 428, 434, 437, 438, 469, 484, 566, 567, 600, 601, 604, 605, 4824, 4826, 5691, 6127, 6128, 6129, 6909, 6917, 6918, 6924, 7476, 7477, 7479, 7731, 7732, 7733, 7734, 7768, 8658, 8932, 16266, 16267}},
	sewers    = {up   = {},
	             down = {435}},
	teleports = {up   = {},
				 down = {599, 775, 1949, 5022, 5067, 5069, 6116, 6174, 6698, 6763, 7509, 7804, 10840, 11553, 15320, 21048, 22761, 25047, 25048, 25049, 25050, 25051, 25052, 25053, 25054, 25055, 25056,25057, 25058, 33576, 33577, 33577}},
}

---------------------------------------------
-------------- END OF CONFIG ----------------
---------------------------------------------

local lastKnownPosition = nil

local function goLastKnown()
	attempts = 0
	if Self.Position().z == lastKnownPosition.z then
		while Self.DistanceFromPosition(lastKnownPosition.x, lastKnownPosition.y, lastKnownPosition.z) > 1 and attempts < maxAttempts do
			print('go to last known X:'..lastKnownPosition.x..' Y: '..lastKnownPosition.y..' Z: '..lastKnownPosition.z)
			Self.UseItemFromGround(lastKnownPosition.x, lastKnownPosition.y, lastKnownPosition.z)
			wait(200)
			attempts = attempts + 1
			print(attempts)
		end
	end
end

local function handleUse(pos)
	goLastKnown()
	local lastZ = Self.Position().z
	attempts = 0
	while Self.Position().z == lastZ and attempts < maxAttempts do
		Self.UseItemFromGround(pos.x, pos.y, pos.z)
		wait(400)
		attempts = attempts + 1
		print(attempts)
	end
end

local function handleStep(pos)
	goLastKnown()
	local lastZ = Self.Position().z
	attempts = 0
	while Self.Position().z == lastZ and attempts < maxAttempts do
		Self.Step(Map.GetDirectionTo(Self.Position(), pos))
		wait(400)
		attempts = attempts + 1
		print(attempts)
	end
end

local function getRope()
	local ropes = {"rope", "elvenhair rope", "squeezing gear of girlpower"}
	for _, rope in ipairs(ropes) do
		if Self.ItemCount(rope) > 0 then return Item.GetID(rope) end
	end
end

local function handleRope(pos)
	goLastKnown()
	local lastZ = Self.Position().z
	attempts = 0
	while Self.Position().z == lastZ and attempts < maxAttempts do
		Self.UseItemWithGround(getRope(), pos.x, pos.y, pos.z)
		wait(400)
		attempts = attempts + 1
		print(attempts)
	end
end

local function handleEnterTP(pos)
	goLastKnown()
	Self.Step(Map.GetDirectionTo(Self.Position(), pos))
	wait(400)
end

local floorChangeSelector = {
	ladders = {up=handleUse, down=handleStep},
	holes = {up=handleStep, down=handleStep},
	ropeSpots = {up=handleRope, down=handleRope},
	stairs = {up=handleStep, down=handleStep},
	sewers = {up=handleUse, down=handleUse},
	teleports = {up=handleEnterTP, down=handleEnterTP},
}

local function checkTargetPos()
	local c = Creature(target)
	if c:Position().z == Self.Position().z then
		lastKnownPosition = c:Position()
	end
end

local function distance(pos1, pos2)
	local pos2 = pos2 or lastKnownPosition or Self.Position()
	return math.abs(pos1.x-pos2.x) + math.abs(pos1.y-pos2.y)
end

local function executeClosest(possibilities)
	local closest
	local closestDistance = 99999
	
    for _, data in ipairs(possibilities) do
		local dist = distance(data.pos)
	end
	
	for _, data in ipairs(possibilities) do
		local dist = distance(data.pos)
		if dist < closestDistance then
			closest = data
			closestDistance = dist
		end
	end
	if closest then
		closest.changer(closest.pos)
	end
end

local function handleFloorChange()
	local c = Creature(target)
	local range = 2
	local p = Self.Position()
	local possibleChangers = {}
	for _, dir in ipairs({"down", "up"}) do
		for flrChanger, data in pairs(floorChangers) do
			for x = -range, range do
				for y = -range, range do
					if table.find(data[dir], Map.GetTopUseItem(p.x+x, p.y+y, p.z).id) then
						table.insert(possibleChangers, {changer=floorChangeSelector[flrChanger][dir], pos={x=p.x+x, y=p.y+y, z=p.z}})
					end
				end
			end
		end
	end
	executeClosest(possibleChangers)
end

local function targetMissing()
	for name, c in Creature.iPlayers() do
		if name == target then
			return c:Position().z ~= Self.Position().z
		end
	end
	return true
end

function split(s, delimiter)
    result = {};
    for match in (s..delimiter):gmatch("(.-)"..delimiter) do
        table.insert(result, match);
    end
    return result;
end

function toTitleCase(text)
	names = split(text, ' ')
	titleText = ''
	for _, name in ipairs(names) do
		titleText = titleText..string.sub(name, 1, 1):upper()
		titleText = titleText..string.sub(name, 2):lower()
		titleText = titleText..' '
	end
	titleText = string.sub(titleText, 1, #titleText - 1)
	return titleText
end

Module("follow", function(module)
	local player = Creature(target)
	if player and not player:isFollowed() then
		player:Follow()
	end
end, false)

Module("keepTrackPos", function(module)
	checkTargetPos()
	if targetMissing() and lastKnownPosition and attempts < maxAttempts then
		handleFloorChange()
	end
end, false)

function onSpeak(chat, msg)
    chat:SendYellowMessage(Self.Name(), msg)
    if (msg:lower() == "start") then
		attempts = 0
        Module("follow"):Start()
		Module("keepTrackPos"):Start()
        chat:SendOrangeMessage("follow", "follow has started.")
    elseif (msg:lower() == "stop") then
        Module("follow"):Stop()
		Module("keepTrackPos"):Stop()
        chat:SendOrangeMessage("follow", "follow has stopped.")
    else
        target = toTitleCase(msg)
        chat:SendOrangeMessage("follow", "Player to follow set to: " .. msg .. ".")
    end
end
  
function onClose() end
  
local chat = Channel("follow", onSpeak, onClose)
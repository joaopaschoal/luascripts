local creaturesToAttack = {}
  
Module("attack", function(module)
    for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				local name = creature:Name()
				if creature:isPlayer() and creature:Name():lower() == playerToFollow:lower() and not creature:isFollowed() then
					creature:Follow()
				end
			end
		end
	end
end, false)
  
function onSpeak(chat, msg)
    chat:SendYellowMessage(Self.Name(), msg)
    if (msg == "start") then
        Module("attack"):Start()
        chat:SendOrangeMessage("attack", "attack has started.")
    elseif (msg == "stop") then
        Module("attack"):Stop()
        chat:SendOrangeMessage("attack", "attack has stopped.")
    elseif (msg == "clear") then
		creaturesToAttack = {}
	else
		splitResult = splitStr(msg, '_')
		creature = 
        creaturesToAttack[#creaturesToAttack + 1] = { name = "Cumpade Washingtom", rune = "Avalanche Rune" }
        chat:SendOrangeMessage("attack", msg .. " added to creatures attack list.")
    end
end
  
function onClose() end
  
local chat = Channel("follow", onSpeak, onClose)








/*
local player = "Cumpade Washingtom"
Module.New("AutoFollow", function(module)
	for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				local name = creature:Name()
				if creature:isPlayer() and creature:Name():lower() == player:lower() and not creature:isFollowed() then
					creature:Follow()
				end
			end
		end
	end
	module:Delay(1000)
end)
*/
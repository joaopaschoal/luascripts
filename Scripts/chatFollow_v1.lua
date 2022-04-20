local playerToFollow = "Cumpade Washingtom"

Module("follow", function(module)
    for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				local name = creature:Name()
				if creature:isPlayer() and creature:Name():lower() == playerToFollow:lower() then
					if (not creature:isFollowed()) then
						creature:Follow()
					end
					lastKnownPos = creature:Position()
					lastKnownLookDir = creature:LookDirection()
				end
			end
		end
	end
end, false)
  
function onSpeak(chat, msg)
    chat:SendYellowMessage(Self.Name(), msg)
    if (msg == "start") then
        Module("follow"):Start()
        chat:SendOrangeMessage("follow", "follow has started.")
    elseif (msg == "stop") then
        Module("follow"):Stop()
        chat:SendOrangeMessage("follow", "follow has stopped.")
    else
        playerToFollow = msg
        chat:SendOrangeMessage("follow", "Player to follow set to: " .. msg .. ".")
    end
end
  
function onClose() end
  
local chat = Channel("follow", onSpeak, onClose)
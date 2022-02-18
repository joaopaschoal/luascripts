local players = {}
players[#players + 1] = { name = "Lord Farofa", hp = 70 }
  
Module("exuraSio", function(module)
    for k,v in ipairs(players) do
        local player = Creature(v.name)
        if player:isOnScreen(false) and (player:HealthPercent() <= v.hp) then
            if Self.CanCastSpell("exura") and (Self.Mana() > 100) then
                Self.Cast("exura sio \"" .. v.name)
            end
        end
    end
end, false)
  
function onSpeak(chat, msg)
    chat:SendYellowMessage(Self.Name(), msg)
    if (msg == "start") then
        Module("exuraSio"):Start()
        chat:SendOrangeMessage("exuraSio", "exuraSio has started.")
    elseif (msg == "stop") then
        Module("exuraSio"):Stop()
        chat:SendOrangeMessage("exuraSio", "exuraSio has stopped.")
    else
        players[#players + 1] = { name = msg, hp = 70 }
        chat:SendOrangeMessage("exuraSio", "Added " .. msg .. " to the healing list.")
    end
end
  
function onClose() end
  
local chat = Channel("exuraSio", onSpeak, onClose)
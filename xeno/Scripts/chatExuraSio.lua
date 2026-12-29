local minHpToHeal = 70
local minSelfHpToHeal = 70
local players = {}
players[#players + 1] = { name = "Lord Farofa", hp = minHpToHeal }
players[#players + 1] = { name = "Lord Cuscuz", hp = minHpToHeal }
players[#players + 1] = { name = "Lord Aipim", hp = minHpToHeal }

function splitStr(inputStr, separator)
	if separator == nil then
		separator = "%s"
	end
	local t = {}
	for str in string.gmatch(inputStr, "([^"..separator.."]+)") do
			table.insert(t, str)
	end
	return t
end

function tableSize(tbl)
	local size = 0
    for _ in pairs(tbl) do size = size + 1 end
	return size
end

function toTitleCase(text)
	names = splitStr(text, ' ')
	titleText = ''
	for _, name in ipairs(names) do
		titleText = titleText..string.sub(name, 1, 1):upper()
		titleText = titleText..string.sub(name, 2):lower()
		titleText = titleText..' '
	end
	titleText = string.sub(titleText, 1, #titleText - 1)
	return titleText
end

function trim(s)
	if s then
		return (s:gsub("^%s*(.-)%s*$", "%1"))
	end
end

function indexOfName(array, value)
    for i,v in ipairs(array) do
        if v.name == value then
            return i
        end
    end
    return nil
end

function getHPPercent()
	return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end
  
Module("exuraSio", function(module)
	if getHPPercent() >= minSelfHpToHeal then
		for k,v in ipairs(players) do
			local player = Creature(v.name)
			if player:isOnScreen(false) and (player:HealthPercent() <= v.hp) then
				if Self.CanCastSpell("exura") and (Self.Mana() > 100) then
					Self.Cast("exura sio \"" .. v.name)
				end
			end
		end
	end
end, true)
  
function onSpeak(chat, msg)
    chat:SendYellowMessage(Self.Name(), msg)
    if (msg:lower() == "start") then
        Module("exuraSio"):Start()
        chat:SendOrangeMessage('exuraSio', 'exuraSio has started.')
    elseif (msg:lower() == "stop") then
        Module("exuraSio"):Stop()
        chat:SendOrangeMessage('exuraSio', 'exuraSio has stopped.')
    else
		local splitRes = splitStr(msg, ',')
		splitSize = tableSize(splitRes)
		local hpToHeal = splitSize > 1 and tonumber(trim(splitRes[2])) or minHpToHeal --luas way of ternary if
		local nameToHeal = toTitleCase(trim(splitRes[1]))
		
        idx = indexOfName(players, nameToHeal)
		local verb = 'added'
		if idx ~= nil then
			players[idx] = nil
			verb = 'replaced'
		end
		players[#players + 1] = { name = nameToHeal, hp = hpToHeal }
        chat:SendOrangeMessage('exuraSio', nameToHeal..' '..verb..': heal at '..hpToHeal..'%')
    end
end
  
function onClose() end
  
local chat = Channel("exuraSio", onSpeak, onClose)
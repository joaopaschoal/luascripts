dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Brocade Backpack"
suppliesBP = "Grey backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"


----------- Extra Settings -----------
minCap = 200
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true

--------------------------------------
--------------------------------------

local rootId = 21291


registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Oramond Food Task!")

wait(1000)

function onLabel(label)
	print(label)


	if (label == "TalkToNpc") then
		Self.SayToNpc({"hi", "food"}, 65)
		wait(2000)
		Self.SayToNpc({"hi", "food"}, 65)
	elseif (label == "CheckEnoughFood") then
		Walker.ConditionalGoto(Self.ItemCount(rootId) >= 5, "GoToNpc", "GetFood")
	
	-- Last onLabel end:
	end
end

if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgDropVials) then
	Module.Start("dropVials")
end
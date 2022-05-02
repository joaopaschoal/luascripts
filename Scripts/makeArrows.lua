
function equipLastFromContainers(itemId, placeToEquip)
	local lastSlot = -1
	local bp = nil
	for i = 0, #Container.GetIndexes() - 1 do
		print('a')
		local c = Container.GetFromIndex(i)
		for s = 0, c:ItemCount() - 1 do
			print('b '..s)
			print('ID: '..c:GetItemData(s).id)
			if (itemId == c:GetItemData(s).id and s > lastSlot) then
				print('c')
				bp = c
				lastSlot = s
			end
		end
	end
	print('d')
	if (lastSlot >= 0) then
		bp:MoveItemToEquipment(lastSlot, placeToEquip)
	end
end

while true do
	local defaultArrowId = 15793
	local diamondArrowId = 25757
	local maxArrowAmount = 1000
	if Self.Ammo().id == 0 then
		if Self.ItemCount(diamondArrowId) > 0 then
			--Self.Equip(diamondArrowId, "ammo", 100)
			equipLastFromContainers(diamondArrowId, "ammo", 100)
		else
			Self.Equip(defaultArrowId, "ammo", 10)
		end
	elseif Self.CanCastSpell("exevo gran con hur") and Self.ItemCount(diamondArrowId) < maxArrowAmount then
		Self.Say("exevo gran con hur")
	elseif Self.Ammo().id == defaultArrowId and Self.ItemCount(diamondArrowId) > 0 then
		--Self.Equip(diamondArrowId, "ammo", 100)
		equipLastFromContainers(diamondArrowId, "ammo")
	end
	wait(60 * 1000)
end
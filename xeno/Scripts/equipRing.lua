while (true) do  
	local ringId = 3052
	--if Self.Ring().id ~= Item.GetID(ringName) then
    --    Self.Equip(Item.GetID(ringName), "ring")
    --end

    for i = 0, #Container.GetIndexes() - 1 do
		local c = Container.GetFromIndex(i)
		if c:isOpen() and (c:Name():find("The") or c:Name():find("Demonic") or c:Name():find("Dead") or c:Name():find("Slain") or c:Name():find("Dissolved") or c:Name():find("Remains") or c:Name():find("Elemental")) then
			for s = 0, c:ItemCount() - 1 do
				if (ringId == c:GetItemData(s).id and Self.Ring().id == 0) then
					c:MoveItemToEquipment(s, "ring")
				end
				
			end
		end
	end
    sleep(1000)
end
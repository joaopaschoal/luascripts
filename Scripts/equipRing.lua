while (true) do  
	local ringId = 3052 --life ring
	
	bp1HasRing = false
	bp1 = Container(0)
    for spot, item in bp1:iItems() do
		if (item.id == ringId) then
			if (Self.Ring().id == 0) then
				bp1:MoveItemToEquipment(spot, "ring")
			else
				bp1HasRing = true
			end
		end
	end

    for i = 0, #Container.GetIndexes() - 1 do
		local c = Container.GetFromIndex(i)
		if c:isOpen() and (c:Name():find("The") or c:Name():find("Demonic") or c:Name():find("Dead") or c:Name():find("Slain") or c:Name():find("Dissolved") or c:Name():find("Remains") or c:Name():find("Elemental")) then
			for s = 0, c:ItemCount() - 1 do
				if (ringId == c:GetItemData(s).id) then
					if (Self.Ring().id == 0) then
						c:MoveItemToEquipment(s, "ring")
					elseif (not bp1HasRing) then
						c:MoveItemToContainer(s, bp1)
					end
				end
				
			end
		end
	end
    sleep(1000)
end
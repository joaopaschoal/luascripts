
--while (true) do
--	if Self.Mana() >= 1000 then
--	    Self.Cast("exevo gran con hur", 1000)
--		wait (300 * 1000)
--	end
--	wait (1000)
--end

while true do
	if Self.Ammo().id == 0 then
		Self.Equip(15793, "ammo", 10) -- Burst Arrow
	elseif Self.Ammo().id == 15793 and (Self.CanCastSpell("exevo gran con hur")) and (Self.ItemCount(25757) < 1) then
		Self.Say("exevo gran con hur")
	elseif Self.Ammo().id == 15793 and (Self.ItemCount(25757) > 0) then
		Self.Equip(25757, "ammo", 100) -- Diamond Arrow
	end
	wait(200,600)
end
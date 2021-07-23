while (true) do
	pos = Self.Position()
	Self.DropFlasks(pos.x, pos.y, pos.z)
	wait (5 * 60 * 1000)
end
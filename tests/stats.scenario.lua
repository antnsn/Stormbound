--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local T = dofile(wb.dir .. "/tests/_shaman.lua")
T.shaman({ 324, 8017, 8071 })
if wb.mood == "off" then
	wb.login({ saved = { StormboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Enhancement", rows = { "hit", "crit", "str", "ap", "int", "expertise" } }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Elemental", rows = { "spellhit", "sp", "scrit", "int" } },
		{ trees = { 20, 31, 0 }, name = "Enhancement", rows = { "hit", "crit", "str", "ap", "int", "expertise" } },
		{ trees = { 5, 10, 36 }, name = "Restoration", rows = { "heal", "spi", "int", "scrit" } },
	})
end

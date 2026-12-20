-- The stats a shaman gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

ns.StatPresets({
	{ key = "ele", name = "Elemental", tree = 1, rows = { "spellhit", "sp", "scrit", "int" } },
	{ key = "enh", name = "Enhancement", tree = 2, default = true, rows = { "hit", "crit", "str", "ap", "int", "expertise" } }, -- before any talent point
	{ key = "resto", name = "Restoration", tree = 3, rows = { "heal", "spi", "int", "scrit" } },
})

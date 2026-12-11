-- Your Flame Shock on your target, with the time left drawn by the game (LibBound DotWatch).
-- Spell IDs and durations are Classic values, placeholders until checked in game (bead); every known
-- rank is also found by name in your spellbook.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallDotWatch(ns, {
	{ key = "flameshock", name = "Flame Shock", icon = 135813, duration = 12,
		ids = { 8050, 8052, 8053, 10447, 10448, 29228 } },
})

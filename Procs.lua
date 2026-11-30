-- Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game).
-- Maelstrom Weapon: your melee hits store charges (up to 5) that make your next nature spell faster.
-- Clearcasting (Elemental Focus): your next damage spell costs no mana.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallProcWatch(ns, {
	{ key = "maelstrom", spell = 408505, talent = 408498, name = "Maelstrom Weapon",
		icon = "Interface\\Icons\\Spell_Shaman_MaelstromWeapon", max = 5,
		explain = "Your melee hits store up to 5 charges; each makes your next Lightning Bolt, Chain Lightning or healing wave faster. Five pips and a glow: cast now.",
		point = { "CENTER", "UIParent", "CENTER", 0, -120 },
		-- the painted hammer with Blender lightning (tools/maelstrom_art): a bolt per charge, moving at five
		art = {
			size = 64,
			stages = { ns.MEDIA .. "Maelstrom1", ns.MEDIA .. "Maelstrom2", ns.MEDIA .. "Maelstrom3", ns.MEDIA .. "Maelstrom4" },
			loop = { file = ns.MEDIA .. "MaelstromLoop", cols = 16, rows = 8, frames = 96, duration = 4 },
			explain = "A painted hammer: one bolt of lightning per charge, and at five they all move. Untick for the game's icon with pips.",
		} },
	{ key = "clearcasting", spell = 16246, talent = 16164, name = "Clearcasting (Elemental Focus)",
		icon = "Interface\\Icons\\Spell_Shadow_ManaBurn",
		explain = "Your Fire, Frost and Nature damage spells can give Clearcasting: your next damage spell costs no mana. The icon shows while you have it, with its time left.",
		point = { "CENTER", "UIParent", "CENTER", 70, -120 },
		-- the maintainer's painting with its life laid on top (tools/react_art): plays while you have it
		art = {
			size = 64, still = ns.MEDIA .. "Clearcasting",
			loop = { file = ns.MEDIA .. "ClearcastingLoop", cols = 16, rows = 8, frames = 96, duration = 4 },
			explain = "A painted hand holding a star of light, flaring while you have Clearcasting. Untick for the game's icon with its time left.",
		} },
})

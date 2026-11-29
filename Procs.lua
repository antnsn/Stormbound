-- Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game).
-- Maelstrom Weapon: your melee hits store charges (up to 5) that make your next nature spell faster.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallProcWatch(ns, {
	{ key = "maelstrom", spell = 408505, talent = 408498, name = "Maelstrom Weapon",
		icon = "Interface\\Icons\\Spell_Shaman_MaelstromWeapon", max = 5,
		explain = "Your melee hits store up to 5 charges; each makes your next Lightning Bolt, Chain Lightning or healing wave faster. Five pips and a glow: cast now.",
		point = { "CENTER", "UIParent", "CENTER", 0, -120 } },
})

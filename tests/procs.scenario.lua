--@moods: talent notalent off unlock combat reset
-- Maelstrom Weapon (Procs.lua, LibBound ProcWatch): a frame the game fills in through native aura
-- containers; shown out of combat when the talent is known and the watch is on
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local m = wb.mood
T.shaman({ 324 })
if m ~= "notalent" then wb.state.spells[408498] = "Maelstrom Weapon" end
wb.login(m == "off" and { saved = { StormboundDB = { maelstromWatch = false } } } or nil)
wb.advance(3)
local ns = wb.ns
local name = "StormboundMaelstromWatch"
wb.check(wb.frame(name), "the watch frame exists")
wb.check(ns.procWatchNative, "the native containers were set up (initializeFrame ran)")
local w = ns.procWatches[1]
wb.check(w.iconButton and w.pips and w.glow, "icon, pips and glow each got their button")
if m == "talent" then
	wb.check(wb.shown(name), "talent known: shown (the game shows the buff inside)")
	wb.slash("/storm")
	local idx
	for i, p in ipairs(ns.optionsState.pages) do if p.title == "Extras" then idx = i end end
	wb.check(idx, "the Extras page is there")
	ns.optionsState.Select(idx)
	local toggle = false
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text == "Show Maelstrom Weapon" and r:IsVisible() then toggle = true end
		end
	end
	wb.check(toggle, "the Extras page has the Maelstrom Weapon switch")
elseif m == "notalent" then
	wb.check(not wb.shown(name), "no Maelstrom Weapon talent: hidden")
elseif m == "off" then
	wb.check(not wb.shown(name), "switched off: hidden")
elseif m == "unlock" then
	wb.state.spells[408498] = nil
	wb.slash("/storm unlock")
	wb.check(wb.shown(name), "unlocked: shown to be placed, talent or not")
	wb.check(w.sample:IsShown(), "with its sample icon")
	wb.slash("/storm lock")
	wb.check(not w.sample:IsShown(), "locked again: the sample goes")
elseif m == "reset" then
	ns.db.maelstromPoint = { "CENTER", "UIParent", "CENTER", 300, 300 }
	ns.ResetPositions()
	wb.expect("Reset positions brings it back", ns.db.maelstromPoint[5], -120)
elseif m == "combat" then
	wb.combat(true)
	wb.fire("SPELLS_CHANGED")
	wb.check(wb.shown(name), "in combat: left as it was (no Lua show/hide)")
end

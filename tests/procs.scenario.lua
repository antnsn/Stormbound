--@moods: talent notalent off unlock combat reset art plain
-- Maelstrom Weapon (Procs.lua, LibBound ProcWatch): a frame the game fills in through native aura
-- containers; shown out of combat when the talent is known and the watch is on
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local m = wb.mood
T.shaman({ 324 })
if m ~= "notalent" then wb.state.spells[408498] = "Maelstrom Weapon" end
local saved = (m == "off" and { maelstromWatch = false }) or (m == "plain" and { maelstromArt = false }) or nil
wb.login(saved and { saved = { StormboundDB = saved } } or nil)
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
	for i, p in ipairs(ns.optionsState.pages) do if p.title == "Procs" then idx = i end end
	wb.check(idx, "the Procs page is there")
	ns.optionsState.Select(idx)
	local toggle = false
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text == "Show Maelstrom Weapon" and r:IsVisible() then toggle = true end
		end
	end
	wb.check(toggle, "the Procs page has the Maelstrom Weapon switch")
	local art = false
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text == "Painted Maelstrom Weapon" and r:IsVisible() then art = true end
		end
	end
	wb.check(art, "and the Painted Maelstrom Weapon switch")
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
elseif m == "art" then
	-- the painted hammer: one picture per stack count (1-4 still, 5 the moving loop), chosen by the game
	for n = 1, 5 do wb.check(w.artStages[n], "stage " .. n .. " got its button") end
	wb.check(w.artHolder:IsShown() and not w.classic:IsShown(), "the art shows, the plain icon and pips don't")
	wb.expect("the art frame is 64 px", (wb.frame(name):GetWidth()), 64)
	ns.db.maelstromArt = false
	wb.fire("SPELLS_CHANGED")
	wb.check(w.classic:IsShown() and not w.artHolder:IsShown(), "switched off: back to the icon and pips")
	wb.expect("the plain frame is 44 px wide", (wb.frame(name):GetWidth()), 44)
	-- a picture setup that failed or came out partial: the plain icon, whatever the switch says
	ns.db.maelstromArt = true
	w.artOK, w.artDone = false, false -- the setup failed (not only late)
	wb.fire("SPELLS_CHANGED")
	wb.check(w.classic:IsShown() and not w.artHolder:IsShown(), "art setup failed: the icon and pips stay")
elseif m == "plain" then
	wb.check(w.classic:IsShown() and not w.artHolder:IsShown(), "Painted off in the settings: the icon and pips")
elseif m == "combat" then
	wb.combat(true)
	wb.fire("SPELLS_CHANGED")
	wb.check(wb.shown(name), "in combat: left as it was (no Lua show/hide)")
end

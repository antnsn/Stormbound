--@moods: talent notalent unlock art plain
-- Clearcasting (Procs.lua, LibBound ProcWatch): the buff drawn by the game, no stack pips, painted
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local m = wb.mood
T.shaman({})
if m ~= "notalent" then wb.state.spells[16164] = "Elemental Focus" end
wb.login(m == "plain" and { saved = { StormboundDB = { clearcastingArt = false } } } or nil)
wb.advance(3)
local ns = wb.ns
local name = "StormboundClearcastingWatch"
local w
for _, x in ipairs(ns.procWatches) do if x.key == "clearcasting" then w = x end end
wb.check(w and ns.procWatchNative and w.iconButton, "the native container was set up")
wb.check(not w.pips, "a proc without stacks: no pips")
if m == "talent" then
	wb.check(wb.shown(name), "shown (the game puts the buff inside)")
elseif m == "notalent" then
	wb.check(not wb.shown(name), "no talent: hidden")
elseif m == "unlock" then
	wb.slash("/storm unlock")
	wb.check(wb.shown(name) and w.sample:IsShown(), "unlocked: the sample to place it")
	wb.expect("the sample is the painted still", w.sample:GetTexture(), ns.MEDIA .. "Clearcasting")
elseif m == "art" then
	wb.check(w.artOK and w.artStages[1] and not w.artStages[2], "one picture, set up")
	wb.check(w.artHolder:IsShown() and not w.classic:IsShown(), "the painting shows, the plain icon doesn't")
	wb.expect("the art frame is 64 px", (wb.frame(name):GetWidth()), 64)
	wb.expect("the sound is off by default", ns.db.clearcastingSound, false)
elseif m == "plain" then
	wb.check(w.classic:IsShown() and not w.artHolder:IsShown(), "Painted off: the icon")
end

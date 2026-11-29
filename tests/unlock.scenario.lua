-- Unlock frames from the options window (LibBound Options.lua): the window steps aside so the frames
-- can be dragged, and comes back when they are locked again (the grid bar's Lock or /storm lock).
--@moods: button slash closed
local m = wb.mood
local T = dofile(wb.dir .. "/tests/_shaman.lua")
T.shaman({ 324 })
wb.login()
wb.advance(3)
local ns = wb.ns
wb.slash("/storm")
wb.check(wb.shown("StormboundOptions"), "/storm opens the options")
local move = ns.optionsState.moveButton
wb.check(move, "the footer has the Unlock frames button")
move:GetScript("OnClick")(move)
wb.check(ns.unlocked, "the button unlocks the frames")
wb.check(not wb.shown("StormboundOptions"), "the window steps aside while the frames are unlocked")
if m == "button" then
	ns.ToggleMove() -- the grid bar's Lock button
	wb.check(not ns.unlocked, "locked again")
	wb.check(wb.shown("StormboundOptions"), "the window comes back after Lock")
elseif m == "slash" then
	wb.slash("/storm lock")
	wb.check(not ns.unlocked, "/storm lock locks")
	wb.check(wb.shown("StormboundOptions"), "the window comes back after /storm lock")
else
	-- the window was opened again by hand and closed: nothing to bring back after locking
	wb.slash("/storm"); wb.slash("/storm")
	wb.check(ns.unlocked, "closing a window you opened while unlocked keeps the frames unlocked")
	ns.ToggleMove()
	wb.check(not wb.shown("StormboundOptions"), "and Lock doesn't reopen a window you closed")
end

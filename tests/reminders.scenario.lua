--@moods: shield imbue page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
local KNOWN = { shield = { 324 }, imbue = { 8017 } }
T.shaman(KNOWN[m] or {})
wb.login()
local ns = wb.ns
wb.advance(7)
if m == "shield" then
	R.Card(ns, "shield", "StormboundShieldFrame", { spell = "Lightning Shield", key = "StormboundBuffKey" })
elseif m == "imbue" then
	R.Card(ns, "imbue", "StormboundImbueFrame", { spell = "Rockbiter Weapon", key = "StormboundBuffKey" })
elseif m == "page" then
	R.Rows(ns, { "Shield", "Weapon imbue", "Well-Rested", "Well Fed", "Camp Benefits" })
end

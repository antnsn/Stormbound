--@moods: shown off
-- Your debuffs on the target (Dots.lua, LibBound DotWatch)
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local m = wb.mood
T.shaman({})
local s = wb.state
s.spells[8050] = "Flame Shock"
s.target = { name = "Defias Thug", enemy = true, guid = "Creature-0-1-1-1-100-1" }
wb.login(m == "off" and { saved = { StormboundDB = { dots = false } } } or nil)
wb.advance(1)
local ns = wb.ns
local name = "StormboundDots"
local function visible() return wb.shown(name) and (wb.frame(name):GetAlpha() or 1) > 0 end
local function keys()
	local out = {}
	for _, slot in ipairs(ns.DotSlots()) do out[#out + 1] = slot.key end
	return table.concat(out, ",")
end
wb.combat(true); wb.advance(0.5)
if m == "shown" then
	wb.check(visible(), "in combat with a hostile target: shown")
	wb.expect("what you know", keys(), "flameshock")
elseif m == "off" then
	wb.check(not visible(), "switched off: never shown")
end

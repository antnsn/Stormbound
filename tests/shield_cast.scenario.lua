--@moods: water any earth
-- a shield cast in combat (buffs are hidden there) takes the card away, but only a cast of the
-- shield that is tracked; Earth Shield (it can go on someone else) only when the buff key cast it
local T = dofile(wb.dir .. "/tests/_shaman.lua")
local m = wb.mood
T.shaman({ 324, 408510, 974 }) -- Lightning Shield, Water Shield, Earth Shield
local track = ({ water = "Water", any = "Any", earth = "Earth" })[m]
wb.login({ saved = { StormboundDB = { shieldTrack = track, shieldChoice = m == "earth" and "Earth" or "Lightning" } } })
wb.advance(7)
local function shown() return wb.shown("StormboundShieldFrame") end
wb.expect("no shield: the card", shown(), true)
wb.combat(true); wb.advance(1)
wb.expect("still there in the fight", shown(), true)
if m == "water" then
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 324)
	wb.advance(1)
	wb.expect("Water Shield tracked: a Lightning Shield cast leaves the card", shown(), true)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-2", 408510)
	wb.advance(1)
	wb.expect("a Water Shield cast takes it away", shown(), false)
elseif m == "any" then
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 324)
	wb.advance(1)
	wb.expect("any shield tracked: a Lightning Shield cast takes the card away", shown(), false)
else
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 974)
	wb.advance(1)
	wb.expect("an Earth Shield cast may be on someone else: the card stays", shown(), true)
	local key = wb.frame("StormboundBuffKey")
	wb.expect("the buff key casts it on you", key:GetAttribute("macrotext"):find("[@player] Earth Shield", 1, true) ~= nil, true)
	key:GetScript("PreClick")(key, "LeftButton", false)
	wb.fire("UNIT_SPELLCAST_SENT", "player", "Me", "cast-key", 974)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-2", 974)
	wb.advance(1)
	wb.expect("cast by the buff key in combat: the card goes", shown(), false)
end
wb.expect("no errors", #wb.takeErrors(), 0)

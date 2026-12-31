-- Track a specific shield or any shaman shield; casting has its own preference.
local _, ns = ...
if ns.disabled then return end
local D = ns.DATA

local SHIELDS = {
	{ key = "Lightning", list = D.lightningShield, english = "Lightning Shield", icon = 136051 },
	{ key = "Water", list = D.waterShield, english = "Water Shield", icon = 132315 },
	{ key = "Earth", list = D.earthShield, english = "Earth Shield", icon = 136089 },
}
ns.SHIELD_CHOICES = { "Lightning", "Water", "Earth" }
ns.SHIELD_TRACK_CHOICES = { "Any", "Lightning", "Water", "Earth" }

local function Shield(choice)
	for _, s in ipairs(SHIELDS) do if s.key == choice then return s end end
	return SHIELDS[1]
end
-- the picked shield's name as the client shows it (known or not), and the spell to cast (known)
local function BuffName(s) return ns.SpellName(s.list[1]) or s.english end
function ns.ShieldSpell()
	local id = ns.BestRank(Shield(ns.db.shieldChoice).list)
	return id and ns.SpellName(id)
end
function ns.ShieldLabel() return BuffName(Shield(ns.db.shieldChoice)) end

local function TrackedNames()
	if ns.db.shieldTrack ~= "Any" then return { BuffName(Shield(ns.db.shieldTrack)) } end
	local names, buffs = {}, ns.ReadPlayerBuffs()
	local longest, expires
	for _, s in ipairs(SHIELDS) do
		local name = BuffName(s)
		names[#names + 1] = name
		local buff = buffs[name]
		if buff and (not longest or (buff.expires or 0) > expires) then
			longest, expires = name, buff.expires or 0
		end
	end
	-- Earth Shield can coexist with another shield; Any remains satisfied by either.
	return longest and { longest } or names
end

-- The casts that mean the tracked shield is up (the card can't read buffs in a fight). Only the
-- shield that is tracked: with Water Shield tracked, a Lightning Shield cast says nothing about it.
-- Lightning and Water Shield only go on you (any cast counts); Earth Shield can go on someone else,
-- so it counts only right after a press of the buff key in combat, which casts it on you (LibBound 97).
local SELF_IDS = {}
for _, list in ipairs({ D.lightningShield, D.waterShield }) do
	for _, id in ipairs(list) do SELF_IDS[#SELF_IDS + 1] = id end
end
local NONE = {}
local function SelfCastIDs()
	local t = ns.db.shieldTrack
	if t == "Any" then return SELF_IDS end
	if t == "Lightning" then return D.lightningShield end
	if t == "Water" then return D.waterShield end
	return NONE
end
local function KeyCastIDs()
	local t = ns.db.shieldTrack
	return (t == "Any" or t == "Earth") and ns.db.shieldChoice == "Earth" and D.earthShield or NONE -- only when the key casts it
end

local function Active()
	if ns.db.shieldTrack ~= "Any" then return ns.BestRank(Shield(ns.db.shieldTrack).list) ~= nil end
	for _, s in ipairs(SHIELDS) do
		if ns.BestRank(s.list) then return true end
	end
	return false
end

ns.MakeBuffTimer({
	key = "shield", point = "lsPoint", frameName = "StormboundShieldFrame",
	label = "Shield", icon = 136051,
	title = function() return ns.db.shieldTrack == "Any" and "Any shield" or BuffName(Shield(ns.db.shieldTrack)) end,
	names = TrackedNames,
	active = Active,
	cast = function() return ns.ShieldSpell() end,
	castIDs = SelfCastIDs, keyIDs = KeyCastIDs, duration = 600, -- a cast in a fight: the shield is up (above)
	explain = ns.Help.shield,
	goneText = "Missing: click to cast",
})

# Stormbound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (66 lines)

Stormbound: the Shaman addon of the Bound family, built on LibBound-1.0 (the shared core)

### Skin.lua (86 lines)

Stormbound's look, "Storm": dark slate storm-cloud panels, an electric blue edge, lightning forks in the corners, a cool white rim that pulses...

### Help.lua (16 lines)

Every plain-word explanation in one place (tooltips show them while "Explain things" is on)

### Shield.lua (81 lines)

Track a specific shield or any shaman shield; casting has its own preference

- Shield.lua:20 `ns.ShieldSpell()`
- Shield.lua:24 `ns.ShieldLabel()`

### Imbue.lua (121 lines)

Weapon imbue card: the tracked imbue is missing or about to run out; click casts the chosen imbue (out of combat). "Auto" picks the best one known

- Imbue.lua:22 `ns.ImbueSpell()`
- Imbue.lua:36 `ns.ImbueLeft()`
- Events: PLAYER_ENTERING_WORLD, PLAYER_EQUIPMENT_CHANGED, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED, UNIT_INVENTORY_CHANGED

### Totems.lua (217 lines)

The totem bar: one slot per element (Earth, Fire, Water, Air) with the totem that stands and its time left, faded when none

- Totems.lua:25 `ns.ElementKnown(key)`
- Totems.lua:34 `ns.KnownTotems(key)`
- Totems.lua:47 `ns.TotemFor(key)`
- Totems.lua:56 `ns.TotemIn(slot)`
- Totems.lua:142 `ns.TotemIcon(name)`
- Totems.lua:148 `ns.PaintTotems()`
- Events: PLAYER_ENTERING_WORLD, PLAYER_REGEN_ENABLED, PLAYER_TOTEM_UPDATE, SPELLS_CHANGED

### Reagents.lua (110 lines)

Missing totem items and low spell reagents

- Reagents.lua:34 `ns.MissingTotemItems()`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED

### Travel.lua (30 lines)

The travel panel (LibBound) beside the game menu

- Travel.lua:16 `ns.TravelRows()`

### Cure.lua (16 lines)

Cure (LibBound Cleanse.lua): group members carrying a debuff you can remove, one click each (Cure Poison on a click and Cure Disease on a...

### Procs.lua (30 lines)

Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game)

### Dots.lua (11 lines)

Your Flame Shock on your target, with the time left drawn by the game (LibBound DotWatch)

### Stats.lua (11 lines)

The stats a shaman gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (91 lines)

Stormbound's option pages; LibBound adds Extras (Well Rested, Well Fed, explanations, minimap) and Skin, and builds the window

- Options pages: Totems (:8), Shield & imbue (:35), Reagents (:70), Travel (:82)

## Slash commands

- `/storm`, `/stormbound`, with LibBound's sub-commands (its own code map).

## Saved settings (StormboundDB)

Defaults: akPoint, ankhLow, ankhs, fishOil, fishOilLow, fishScales, fishScalesLow, foPoint, fsPoint, imPoint, imbue, imbueChoice, imbueMinutes, imbueTrack, lastTotem, lsPoint, shield, shieldChoice, shieldIcon, shieldKeep, shieldMinutes, shieldSound, skin, tbPoint, tiPoint, totemChoice, totemItems, totemTimers, totems, travel, wfPoint, wrPoint.

Read or written without a default of its own: shieldTrack.

LibBound's, used here: explain.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.BestRank`, `ns.CastOverlay`, `ns.Clean`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.Print`, `ns.ReadPlayerBuffs`, `ns.SpellName`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.FONTS`, `LibBound.InstallSkin`, `LibBound.STOCK_TEX`, `ns.UI`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`
- Reminders.lua: `ns.AddReminder`, `ns.ShowWhen`
- Minimap.lua: `LibBound.InstallMinimap`
- Travel.lua: `LibBound.InstallTravel`
- BuffKey.lua: `ns.combatBuffs`
- Cleanse.lua: `LibBound.InstallCleanse`, `ns.CleansePage`
- ProcWatch.lua: `LibBound.InstallProcWatch`
- DotWatch.lua: `LibBound.InstallDotWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.FormatTime`, `LibBound.InstallBuffTimers`, `ns.MakeBuffTimer`, `ns.UpdateBuffTimers`

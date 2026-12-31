<!-- summary (CurseForge "Summary" field, at most 256 characters):
Shaman helper for WoW: Forever: a totem bar with one button per element and its time left (click to drop, right-click to remove), one-click cards for your shield and weapon imbue, totem item and Ankh warnings, Astral Recall beside the Escape menu.
-->

# Stormbound

**The shaman helper for World of Warcraft: Forever: a totem bar, your shield and weapon imbue, reagents, and Astral Recall one Escape away.**

Stormbound gives you one button per element with the totem that stands and its time left, keeps your shield and weapon imbue up, and warns you before a missing totem item or Ankh catches you out.

**Full guide with screenshots:** https://antnsn.github.io/Stormbound/

## Totem bar
- **One button per element** (Earth, Fire, Water, Air) with the totem that stands and its time left.
- **Left-click** drops that element's totem again, **right-click** removes it.
- **Pick the totem** each button drops in the options or with the mouse wheel over the button, or let it drop the last one you used.

## Shield and weapon imbue
- **Lightning, Water or Earth Shield**, your pick: a card when it's missing or about to run out. Click it to cast.
- **Weapon imbue**: a card when your main hand has no imbue or it's running out. Click it to cast your best one (Windfury, Flametongue, Rockbiter), or the one you chose.

## Reagents
- Says when an **Earth, Fire, Water or Air Totem** item is missing (without it that element's totems can't be dropped) and when **Ankhs** run low for Reincarnation.
- In **Reagents** options, choose whether to track Ankhs, **Fish Oil** for Water Walking, and **Shiny Fish Scales** for Water Breathing. Each has its own low-stock limit; the two water-spell reminders start turned off.

## Cure
- A **grid of your group** that lights up when someone has Poison or a Disease you can remove: click for Cure Poison, right-click for Cure Disease. Works in combat.
- A key for each that casts on whoever is under your mouse, in any raid frame too.

## Travel
- **Press Escape**: beside the game menu you get Astral Recall, Water Breathing, Water Walking and your Hearthstone.

## Also in it
- **DoT timers** (DoTs page): your Flame Shock on the target as bars, drawn by the game so they keep running in dungeons, and every mob you DoT in a frame of its own with a timer per DoT, your target framed.
- **Dismiss a card**: right-click it, and it stays away until the problem is fixed.
- **Riding or in town**: buff cards can wait while you're mounted or in a city or inn (Skin page, off by default).
- **Show when** (Reminders page): per buff reminder, always, only in a group, or not in a raid.
- **Maelstrom Weapon**: a painted hammer with a bolt of lightning per charge, in combat too (drawn by the game); at five the lightning moves and a halo flashes. Or the plain icon with pips. Procs page.
- **Clearcasting (Elemental Focus)**: a painted star of light while your next damage spell is free, in combat too. Procs page, sound optional.
- **Buff key** (Extras page): out of combat, each press casts the next thing a card asks for. In combat it casts your shield and your weapon imbue, one per press.
- **Well Rested and Well Fed**: a countdown before they run out, with a sound if you like.
- **Camp Benefits**: a countdown before the campfire buff runs out, and which ticked camp features it lacks.
- **Stats** (Stats page): the stats your spec gears for in a panel beside the character sheet, hit shown as `5.0% / 8%` against the cap. Tick the rows you want, or turn it off.
- **Carrot on a Stick** (Extras page, off by default): worn while you ride, in the trinket slot you pick; your own trinket goes back on when you get off. Not in instances, and never in combat.
- **Explained**: hover over a card or button for a plain-word explanation of what it does and why (can be turned off).
- **Your layout**: every frame can be moved, snapped to a grid and scaled (`/storm unlock`).
- **Three skins**: the shaman look, Blizzard and Flat.
- Loads on shamans only.

## Commands
- `/storm`: open the options
- `/storm help`: list every command
- `/storm unlock`: show every frame so you can drag it into place
- `/storm lock`: lock the frames again
- `/storm reset`: put every frame back where it started
- `/storm grid [size]`: snap to a grid while moving, or set its size
- `/storm minimap`: show or hide the minimap button
- `/storm explain`: turn the plain-word explanations in tooltips on or off

## Ideas and contributions
- **Missing something?** New features are added on request: leave a comment here.
- **Feel free to contribute**: the code is on GitHub, https://github.com/antnsn/Stormbound (issues and pull requests welcome).
- **Want a Bound addon for another class?** The shared core, LibBound, has a guide and API reference: https://antnsn.github.io/LibBound/

## The Bound family
Stormbound is one of the Bound addons, one per class, built on the same core: Lightbound (paladin), Chronobound (mage), Stormbound (shaman), Packbound (hunter), Spiritbound (priest), Felbound (warlock), Dreambound (druid), Ragebound (warrior) and Shadowbound (rogue). They look like their class but work the same way, so if you know one, you know them all.

## Changelog
<!-- changelog:start -->
### 0.5.0

- **Buff key in combat.** In a fight the key did nothing. Now each press casts your shield and your weapon imbue on you, one per press. The card goes away when the cast lands. From LibBound 97.
- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Shield, Weapon imbue, Well-Rested, Well Fed and Camp Benefits. From LibBound 98.
- **Fix: the Cure frame as a list, in a fight.** Its rows tried to change their clicks in a fight, which Forever blocks. They now leave that alone until the fight is over. From LibBound 100.

### 0.4.0

- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (Elemental, Enhancement and Restoration each have their own). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/storm stats`, turns the whole panel off. From LibBound 94.
- **Your Flame Shock on the target, with timers** (**DoTs** page): a bar per debuff. The game draws the timers, so they keep running in dungeon fights where addons can't read the target's debuffs. A debuff you haven't put on shows dim; the last 3 seconds pulse. From LibBound 81-82.
- **Every mob you DoT, in a frame of its own.** Like DoTimer: a block per mob with a timer per DoT, your target framed, and a mob's raid mark and "focus" next to its name. Where Forever hides which mob is which (dungeons), it follows mobs by their nameplates: turn on enemy nameplates (V). `/storm dots` says for each DoT cast whether it was listed and why. Move it with the other frames; turn it off on the **DoTs** page. From LibBound 92-93.
- **A right-click doesn't minimize the DoT frames** unless you turn on **Can be minimized** on the **DoTs** page (off by default). From LibBound 93.
- **A tidier DoTs page.** The switch per debuff sits two to a row, only for debuffs you know. From LibBound 93.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line, and the storm skin's description is no longer cut off on the **Skin** page. From LibBound 93.

### 0.3.0

- **Right-click the totem bar's edge to minimize it** into a small dock shared by all Bound addons: click the dock for the list, click a name to bring the bar back, drag it to move it, right-click it to open upward or downward. A right-click on a totem still destroys it. From LibBound 77-80.
- **The cure frame's background and border can be turned off** (option **Background and border**). The class outlines are thicker and the cells sit further apart. From LibBound 76.
- **Class colours in the grid.** Each cell has an outline in the player's class colour, as in Decursive; yours is thicker. From LibBound 75.
- **A click removes the debuff from the player you click.** It used to land on you. From LibBound 74.
- **Players out of range are clearer.** Their cell is nearly gone, and out of combat a click on it does nothing (in combat the game doesn't let addons change that). From LibBound 74.
- **Grid rows line up.** The rows no longer step down like a staircase. From LibBound 73.
- **Grid ordered like Decursive.** In a raid your own group comes first, then the next groups; cells sit a little further apart. From LibBound 72.
- **The grid's box grows with it.** When people join in combat, the new rows stay inside the box. From LibBound 71.
- **Debuffs show in battlegrounds.** There the game hides debuffs from addons even out of combat; the frame used to see nobody and hide itself. Now the grid stays up and shows them. From LibBound 70.
- **The grid fits a raid.** Cells per row widens in a big group so the grid stays at most five rows high: a 40-player battleground is four rows of ten, not fourteen rows of three. From LibBound 69.
- `/storm cleanse` prints what the frame sees (spells, each cell's unit and click, every debuff in the group) and saves it, for bug reports. From LibBound 68.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.

### 0.2.7

- **Options look clearer.** A choice with a few short values shows them side by side, a longer list opens as a dropdown. Sliders show their range, and a click on the number lets you type one. **Reset positions** asks for a second click. From LibBound 63-64.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.

### 0.2.6

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.

### 0.2.5

- **Painted Clearcasting shows in game now**: Forever blocked part of its setup (a script hook on the game's aura button), so the game's own icon showed instead. From LibBound.
- **/storm procs** prints what the proc watches set up, for bug reports. From LibBound.
- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.

### 0.2.4

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

### 0.2.3

- **Clearcasting (Elemental Focus)** on the Procs page: a painted hand holding a star of light while your next damage spell is free, in combat too (drawn by the game). Or the plain icon with its time left; a sound if you like.

### 0.2.2

- The two 0.2.2 betas below as a full release: the **painted Maelstrom Weapon** and **Unlock frames** stepping the options window aside.

### 0.2.2 beta 2

- **Maelstrom Weapon, painted**: a painted hammer with 3D lightning, one bolt per charge; at five they all move and a halo flashes. **Painted Maelstrom Weapon** on the Procs page switches back to the icon and pips. From LibBound 48's proc art.

### 0.2.2 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

### 0.2.1

- The proc switches have their own **Procs** page; on the Extras page the text ran into the buttons at the bottom.

### 0.2.0

- **Maelstrom Weapon**: your charges under a movable icon, in combat too (drawn by the game), with a glow at five. Extras page. From LibBound's new proc watch.

### 0.1.0

- **The Cure frame stays out of the way**: it only shows in combat, or when someone has a debuff you can remove (not in town while nobody needs it). Untick **Only in combat or when someone needs it** on the Cure page to keep it up.
- **Camp Benefits** (Forever's campfire buff, new **Camp** page): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.
- **Cure**: a grid of your group (or a list) that shows who has Poison or a Disease you can remove. Click a cell for Cure Poison, right-click for Cure Disease. Each has a key that casts on whoever is under your mouse, in combat too. Set it up on the new Cure page; `/storm ignore <debuff>` hides one you don't want to see. The same frame as Lightbound's Cleanse.

### 0.1.0 beta 7

- **Carrot on a Stick** (Extras page, off by default): put it on when you mount, in the trinket slot you pick, and your own trinket back when you get off. Not in instances; in combat it waits until the fight is over. From LibBound, the same as in Lightbound.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

### 0.1.0 beta 6

- Reset invalid saved imbue-tracking choices to Any with a notification instead of failing.
- Keep reagent and weapon-imbue reminders active during combat; clicking to cast still requires
  leaving combat. Unreadable item or imbue data is labeled unavailable instead of guessed.
- Defer Maelstrom stack tracking because Forever blocks access to its aura during combat.
- Add optional Fish Oil (Water Walking) and Shiny Fish Scales (Water Breathing) reminders.
  The Reagents options page has separate toggles and low-stock limits for these items and Ankhs.
- Separate **Shield to track** and **Imbue to track** settings from the spells the cards cast.
- Track a specific shield or imbue, or choose **Any** to accept any shaman shield or main-hand
  temporary weapon enchant. Specific imbue tracking warns when a different enchant is active.
- Existing shield and cast preferences are kept; weapon tracking still defaults to Any.
- Recognize Forever's Water Shield spell (408510), so its missing-shield reminder and click-to-cast work.
- Built on the latest LibBound, the shared core of the Bound addons, with its small fixes. Published on CurseForge straight from GitHub now.

### 0.1.0 beta 5

- **Minimap button** works with minimap addons (EllesmereUI, SexyMap, ElvUI, MinimapButtonBag, broker bars): it is a LibDBIcon button now. Its place on the minimap is kept.

### 0.1.0 beta 4

- **New icon**: hand-painted class art for the icon, the emblem and the faint crest behind the cards.

### 0.1.0 beta 3

- **New look**: a painted icon and emblem, and a faint class crest behind every card and in the corner of the options window and the travel panel (the Blizzard and Flat skins stay plain).

### 0.1.0 beta 2

- **Shield choice**: Lightning, Water or Earth Shield.
- **Totem choice** per element, in the options or with the mouse wheel over a totem button.
- Water Breathing and Water Walking beside the Escape menu.
- The imbue card is called "Weapon imbue".
- The slash command is `/storm` (`/sb` belongs to another addon).

### 0.1.0 beta 1

- First test build: totem bar with timers (click to recast, right-click to remove), Lightning Shield and weapon imbue cards (click to cast), totem item and Ankh warnings, Astral Recall and the Hearthstone beside the Escape menu, Well-Rested and Well Fed, explanations in tooltips, movable frames, Storm, Blizzard and Flat skins. Built on LibBound-1.0.
<!-- changelog:end -->

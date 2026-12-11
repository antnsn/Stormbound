---
title: Explanations
parent: Features
nav_order: 7
description: Tooltips that say what a card or button is for, and how to turn them off.
---

# Explanations

Hover over a Stormbound card or button and the tooltip says what it is for, in a sentence or two. Turn it off once you know it all.

## What it does

Explanations show in the tooltips of:

- the [totem bar](totem-bar.html) buttons: what totems do, and what left- and right-click do;
- the [shield and Weapon imbue](shield-and-imbue.html) cards: what each shield and imbue is for;
- the [reagent](totem-items-and-ankhs.html) cards: why you need totem items, Ankhs, Fish Oil and Shiny Fish Scales;
- the [travel panel](travel.html) rows: what Astral Recall, the water spells and the Hearthstone do;
- the [Well-Rested and Well Fed](well-rested-and-well-fed.html) cards.

For example, the totem items card says: "You need the element's totem item in your bags to drop its totems. Lost it? Ask a shaman trainer how to get a new one."

The rest of a tooltip stays when explanations are off: the totem's name, what a click drops, "Click to cast (out of combat)".

### Dismiss a card

Right-click a card to make it go away until the problem is fixed. It stays away through a fight, a ride or a trip through town; once the problem is fixed (the buff is back up, for example), the dismissal is over and the card comes back the next time it is needed. A right-click never casts. Left clicks on a card still cast where the card casts, and otherwise go through to whatever is behind it. `/storm unlock` shows dismissed cards too, so you can place them.

### Minimize a frame

Right-click the totem bar (its edge: a right-click on a totem still destroys that totem) to minimize it. It goes into the dock: one small bar, shared by every Bound addon, that says **Minimized** and how many. Click the dock for the list, click a name to bring that frame back. Drag the dock to move it; right-click it to open the list upward instead of downward (or back). A minimized frame stays minimized after a reload, until you bring it back. `/storm unlock` shows every frame and the dock, so you can place them. A frame with buttons in it can't be hidden during a fight: a right-click then fades it almost away, and it goes into the dock when the fight is over.

## Settings

In `/storm`, page **Skin**, section **General**:

![The Skin page in the options]({{ '/screenshots/options-skin.png' | relative_url }})

| Setting | Default | What it does |
| --- | --- | --- |
| Explain things in tooltips | On | Turns the explanations on or off. Also `/storm explain`. |

## Good to know

**Cards don't block your clicks.**
A card only takes mouse-over for its tooltip, so you can still click the world under it. A card that offers a cast (shield, imbue) takes the click to cast instead.

**No tooltips while the frames are unlocked.**
Unlocked, the cards are there to be dragged.

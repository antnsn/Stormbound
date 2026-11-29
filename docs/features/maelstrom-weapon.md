---
title: Maelstrom Weapon
parent: Features
nav_order: 4.5
description: Your Maelstrom Weapon charges, in combat too, drawn by the game.
---

# Maelstrom Weapon

With the Maelstrom Weapon talent, your melee hits store charges (up to 5). Each one makes your next Lightning Bolt, Chain Lightning or healing wave faster. Stormbound shows them while you have them, **in combat too**.

## What it shows

**A painted hammer** (on by default): one bolt of lightning joins it per charge, and at five charges every bolt moves around the hammer while a halo flashes: cast now.

**The plain look** (untick **Painted Maelstrom Weapon**):

- **The icon** with a swipe for the time left.
- **Five pips** under it that fill per charge.
- **A glowing border** at five charges: cast now.

Forever hides your buffs from addons in combat. Stormbound doesn't read the charges itself: it hands the buff to the game's own aura display, and the game draws the pictures (or the icon, the pips and the glow) into Stormbound's frame. The same way Lightbound shows its twist pips.
{: .note }
Because Stormbound never sees the number, it can't play a sound or show a card at five charges: what you see is what the game draws.

It shows only when you have the talent. Move it with `/storm unlock`.

## Settings

In `/storm`, page **Procs**: **Show Maelstrom Weapon** and **Painted Maelstrom Weapon** (both on by default).

The hammer is the Stormbound painting; the lightning was rendered in Blender (`tools/maelstrom_art`).

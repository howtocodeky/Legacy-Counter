# Legacy Counter

A classic-style manual counter addon for **World of Warcraft: Forever 1.60.1** (interface 16001).

This repository preserves the original **Legacy Counter v1.0.0** addon source. The original Lua and TOC files are unchanged.

## Installation

1. Close World of Warcraft.
2. Copy the LegacyCounter directory into World of Warcraft\_forever_\Interface\AddOns\.
3. Check that AddOns\LegacyCounter\LegacyCounter.toc exists.
4. Launch WoW: Forever and enable Legacy Counter under AddOns if necessary.

## Controls

- **+**: Increase the count by one.
- **-**: Decrease the count by one (minimum zero).
- Drag the dark background with the left mouse button to move the panel.
- The panel adjusts to the width of the number.
- The count and window position are saved between sessions.

## Slash commands

| Command | Action |
| --- | --- |
| /lc | Show or hide the panel |
| /lc show | Show the panel |
| /lc hide | Hide the panel |
| /lc reset | Reset to 0 |
| /lc set 123 | Set a specific number |
| /legacycounter | Alias for /lc |

## Files

- LegacyCounter/LegacyCounter.toc: Addon metadata and SavedVariables declaration.
- LegacyCounter/LegacyCounter.lua: Counter logic, buttons, persistence, and chat commands.

## Verification status

**This addon has not yet been tested inside a live game client.** These instructions describe the intended behavior of the preserved source.

# Gridfinity Hex Bit Holder

A parametric, low-profile Gridfinity holder for hex-shank driver bits, written in OpenSCAD.

![Printed holder with 11 Torx bits, seen from above](photo.jpg)

Bits lie flat in stepped rows, so the holder fits drawers that are too shallow to stand them up. A printed spring in each hole grips the bit by friction. Works with Torx, Phillips, Pozidriv, hex, square, slotted and other bits.

- Enter your own sizes, and each hole gets a label
- Rows, height and Gridfinity size are worked out for you
- Every tip shows from above
- Prints in one piece without supports

For example, 11 bits (50 mm long) fit a 1x2 block that is 42 mm tall. The 13 sizes listed in the file by default make a 2x2 block that is 30.4 mm tall.

![The same holder standing up, showing the bit tips](photo-tips.jpg)

## Quick start

1. Open `gridfinity_bit_holder.scad` in [OpenSCAD](https://openscad.org/) (tested with version 2021.01).
2. Show the Customizer panel from the Window or View menu.
3. Type your sizes into `bit_labels`, separated by commas, such as `PH2,T10,T15,5/32`.
4. Set `title`, `bit_length` and `drawer_clearance`.
5. Press **F5** to preview, **F6** to render, then export an STL.

If something can't fit, the console says which setting to change.

## Print a test first

Enter a single size and print that before the full block. Push the bit in hex end first, then point the hole down. The bit should stay put, and slide out with a light pull.

| What happens | What to change |
|---|---|
| Bit falls out or feels loose | Raise `grip` by 0.1 |
| Bit is hard to pull out | Lower `grip` by 0.1 |
| Bit won't go in at all | Raise `slack` by 0.1 |

## Print settings

| Setting | Recommended |
|---|---|
| Material | PETG, because the springs stay slightly bent |
| Nozzle | 0.4 mm |
| Walls | 3 |
| Infill | 15% |
| Supports | None |
| Orientation | Standing on the back wall, holes facing up (the default) |

The block is tall for its base, so add a brim if your prints tend to come loose.

## Settings

| Setting | Default | What it does |
|---|---|---|
| `bit_labels` | T5 to T45 | Your sizes, separated by commas. One hole per size |
| `bit_count` | 0 | Number of holes. 0 means one per label. A higher number adds blank holes |
| `bit_length` | 50 | Overall length of a bit (mm) |
| `bit_flats` | 6.35 | Hex shank across the flats (mm). 6.35 is 1/4 inch |
| `tip_showing` | 14 | How much of each tip shows (mm) |
| `drawer_clearance` | 48 | Drawer floor to the drawer above (mm) |
| `baseplate_allowance` | 6 | Height kept free for a baseplate (mm) |
| `grid_width`, `grid_length` | 0 | Size in Gridfinity units. 0 means the smallest that fits |
| `slack` | 0.4 | Channel slack around the bit (mm) |
| `grip` | 0.3 | Spring squeeze on the bit (mm) |
| `leaf` | 0.9 | Spring thickness (mm) |
| `title` | TORX | Text on top. Leave it empty for none |
| `engrave` | 0.6 | Engraving depth (mm) |
| `label_font` | Liberation Sans Bold | Font for the labels and title |
| `print_ready` | on | Stands the block up, ready to print |
| `show_bits` | on | Shows grey bits in the preview. They are never exported |

## Good to know

- **Tested fit:** 1/4 in hex shank, 50 mm bits. Print a test piece for anything else.
- **Short bits:** the springs need at least 32 mm of the bit inside the hole. Standard 25 mm bits will slide freely.
- **Baseplates:** magnetic or solid-floor baseplates can lift the block. Measure yours and set `baseplate_allowance` to match.
- **Magnets:** there are no magnet holes.

## Credits and license

Copyright Bushkill, 2026. Designed with help from Claude (Anthropic).

Licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (see [LICENSE](LICENSE)). You may share and remix it, including commercially, if you give credit and use the same license.

Compatible with [Gridfinity](https://gridfinity.xyz/), created by Zack Freedman (Voidstar Lab). Torx is a trademark of its owner. This project is not affiliated with or endorsed by either.

## Changes

- **v1.0** (2026-12-26): first release

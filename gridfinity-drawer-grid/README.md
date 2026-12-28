# Gridfinity Drawer Grid

A parametric Gridfinity baseplate for any drawer size, split into sections that fit your printer, written in OpenSCAD.

![Computer preview of the default grid, in four colored sections](preview.png)

*Computer preview, not a photo. Each color is a separate section.*

> **Not test printed yet.** The model renders cleanly, but the joints between sections have only been checked on the computer. Print the tab test below before a full grid.

Enter the inside size of your drawer. The design fits in as many 42 mm squares as it can, and fills the space left over with a border so the grid can't slide around.

- Splits into sections that fit your bed, trying both directions to use the fewest
- Small dovetail tabs line the sections up
- Up to four cutouts, for L, U and hollow shapes
- Prints flat without supports

The default settings fill a 500 x 400 mm drawer with 11 x 9 squares, in four sections for a 350 x 350 mm bed.

## Quick start

1. Open `gridfinity_drawer_grid.scad` in [OpenSCAD](https://openscad.org/) (tested with version 2021.01).
2. Show the Customizer panel from the Window or View menu.
3. Measure the inside of the drawer at the bottom, in a few places. Enter the smallest numbers as `opening_width` and `opening_depth`.
4. Set `bed_width` and `bed_depth` to your printer's bed size.
5. Press **F5** to preview. The console lists the squares, borders and sections.
6. Set `show` to `print`. Leave `piece` at 0 for every section in one file, or enter a number for just one.
7. Press **F6** to render, then export an STL. A large grid can take a minute or so.

With every section in one file, use your slicer's "split to objects" and arrange them on separate plates.

If something can't fit, the console says what is wrong.

## Print a test first

Set `show` to `tab test` to make two small corners that join with one tab, and print that before a full grid. Lower the piece with the slot onto the tab of the other one.

| What happens | What to change |
|---|---|
| The pieces won't go together | Raise `tab_gap` by 0.05 |
| The joint is too loose | Lower `tab_gap` by 0.05 |

## Print settings

| Setting | Recommended |
|---|---|
| Material | PLA or PETG |
| Nozzle | 0.4 mm |
| Walls | 2 or 3 |
| Infill | 15% |
| Supports | None |
| Orientation | Flat (the default) |

## Putting it together

Start at the front left and work right, then back. Lower each section onto the tabs of the ones already down. The numbers in the preview match the `piece` numbers.

## Cutouts

Use cutouts to leave areas out, for an L, a U or a hollow shape. Each one is four numbers:

| `cutout_units` | The four numbers | Example |
|---|---|---|
| `mm` | Left, front, width, depth, measured from the front left of the drawer | `[150, 150, 200, 100]` |
| `squares` | First column, first row, columns, rows, counted from 1 at the front left | `[7, 5, 5, 5]` |

Squares that a cutout in mm touches are dropped, and what is left of them becomes border. A cutout in squares that reaches the edge of the grid takes the border there with it.

## Settings

| Setting | Default | What it does |
|---|---|---|
| `opening_width` | 500 | Inside width of the drawer, left to right (mm) |
| `opening_depth` | 400 | Inside depth of the drawer, front to back (mm) |
| `fit_gap` | 0.5 | Total gap left so that the grid drops in (mm) |
| `corner_radius` | 2 | Rounding of the drawer's inside corners (mm) |
| `align_x` | center | Where the squares sit from left to right: left, center or right |
| `align_y` | center | Where the squares sit from front to back: front, center or back |
| `open_border` | off | Cuts openings in borders 10 mm or wider, to save filament |
| `cutout_units` | mm | Measure cutouts in mm or in whole squares |
| `cutout_1` to `cutout_4` | 0, 0, 0, 0 | Areas to leave out. A width of 0 means unused |
| `bed_width`, `bed_depth` | 350 | Your printer's bed size (mm) |
| `bed_margin` | 5 | Space kept free around the edge of the bed (mm) |
| `tabs` | on | Small tabs that line the sections up |
| `tab_gap` | 0.15 | Gap around each tab (mm) |
| `show` | assembled | What to show and export: assembled, print or tab test |
| `piece` | 0 | Section to print. 0 means all of them |

## Good to know

- **Height:** the grid is 4.4 mm tall, slightly lower than the full 4.65 mm Gridfinity profile. This leaves the ridges 0.5 mm wide on top instead of a knife edge.
- **Open bottom:** the squares have no floor, so bins sit on the drawer floor.
- **Tabs:** they line the sections up, and the drawer holds the grid together.
- **Magnets:** there are no magnet holes.

## Credits and license

Copyright Bushkill, 2026. Designed with help from Claude (Anthropic).

Licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (see [LICENSE](LICENSE)). You may share and remix it, including commercially, if you give credit and use the same license.

Compatible with [Gridfinity](https://gridfinity.xyz/), created by Zack Freedman (Voidstar Lab). This project is not affiliated with or endorsed by them.

## Changes

- **v1.1** (2026-12-28): added cutouts, for L, U and hollow shapes
- **v1.0** (2026-12-27): first release

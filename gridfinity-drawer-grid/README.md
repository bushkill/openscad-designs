# Gridfinity Drawer Grid: Customizable Baseplate for Any Drawer Size

A parametric Gridfinity baseplate, written in OpenSCAD. Enter the size of your drawer, tool box or case, cut out anything in the way, and it makes a grid that fits, split into sections for your printer.

![Four grids made with different settings: rectangle, L shape, U shape and hollow](cover.jpg)

*Computer previews. Each color is a separate section.*

- **Any size:** fits in as many 42 mm squares as it can, and fills the space left over with a border so the grid can't slide around
- **Any shape:** up to four cutouts, for L, U and hollow shapes, or to go around a handle or a post
- **Any printer:** splits into sections that fit your bed, trying both directions to use the fewest
- **Your layout:** push the squares to one side or center them, and open up wide borders to save filament
- Small dovetail tabs line the sections up
- Prints flat without supports

The default settings fill a 500 x 400 mm drawer with 11 x 9 squares, in four sections for a 350 x 350 mm bed.

## Shapes to start from

These are the settings behind the picture above. Anything not listed is left at its default.

| Shape | Settings |
|---|---|
| Rectangle | The defaults |
| L | `cutout_units` = `squares`, `cutout_1` = `[7, 5, 5, 5]` |
| U | `opening_width` = 400, `opening_depth` = 300, `cutout_1` = `[110, 0, 180, 80]` |
| Hollow | `cutout_units` = `squares`, `cutout_1` = `[4, 4, 5, 3]` |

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

The default `tab_gap` fits well on the printer used for the example below, but printers differ.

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
| `tab_gap` | 0.05 | Gap around each tab (mm) |
| `show` | assembled | What to show and export: assembled, print or tab test |
| `piece` | 0 | Section to print. 0 means all of them |

## Example: a storage case with a handle in the way

The U shape above was made for a Harbor Freight Storehouse 20 bin storage case (item 93928), where the handle takes a bite out of one side. It took three sizes: the inside width, the inside depth, and a cutout for the handle. It prints as two sections.

| Two sections | Joined | In the case | With bins |
|---|---|---|---|
| ![Two printed sections](example-storehouse-case/photo-sections.jpg) | ![The sections joined together](example-storehouse-case/photo-joined.jpg) | ![The grid in the empty case](example-storehouse-case/photo-in-case.jpg) | ![The case filled with Gridfinity bins](example-storehouse-case/photo-with-bins.jpg) |

If you have the same case, the STL files are in [example-storehouse-case](example-storehouse-case/). They need a bed of at least 224 x 300 mm. For a smaller bed, use the settings above with your own bed size. Measure your case first, in case yours is different. The bins are not included.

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

- **v1.2** (2026-12-28): tighter tabs, after a test print
- **v1.1** (2026-12-28): added cutouts, for L, U and hollow shapes
- **v1.0** (2026-12-27): first release

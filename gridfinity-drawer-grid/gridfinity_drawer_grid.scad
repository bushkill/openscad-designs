/**
 * Gridfinity Drawer Grid (parametric, splits to fit your printer)
 *
 * Makes a Gridfinity baseplate for any drawer or opening. It works out how
 * many 42 mm squares fit, adds a border to fill the space left over so that
 * the grid can't slide around, and splits it into sections that fit your bed.
 *
 * @copyright  Bushkill, 2026
 * @license    https://creativecommons.org/licenses/by-sa/4.0/
 *
 * Designed by Bushkill with help from Claude (Anthropic)
 *
 * Compatible with Gridfinity, created by Zack Freedman (Voidstar Lab)
 * @see        https://gridfinity.xyz/
 *
 * @see        https://github.com/bushkill/openscad-designs
 *
 * HOW TO USE (in the Customizer)
 *   1. opening_width, opening_depth   Inside size of the drawer, in mm.
 *      Measure at the bottom, in a few places, and use the smallest.
 *   2. bed_width, bed_depth           Your printer's bed, in mm.
 *   3. Press F5. The console lists the squares, borders and sections.
 *   4. To leave areas out, for an L, a U or a hollow square, fill in a cutout.
 *      Squares that a cutout touches are dropped, and what is left of them
 *      becomes border.
 *   5. Set show to "print" and piece to 0 for every section in one file, or
 *      to a number for just one. Press F6, then export an STL.
 *      With one file, use your slicer's "split to objects" and arrange.
 *
 * PRINTING
 *   - Prints flat as it is, with no supports. PLA or PETG.
 *   - 0.4 mm nozzle, 2 or 3 walls, 15% infill.
 *   - Print show = "tab test" first, to check that the tabs fit.
 *
 * PUTTING IT TOGETHER
 *   - Start at the front left and work right, then back. Lower each section
 *     onto the tabs of the ones already down.
 *
 * v1.2 (2026-12-28)
 *              - Tighter tabs, after a test print
 * v1.1 (2026-12-28)
 *              - Added cutouts, for L, U and hollow shapes
 * v1.0 (2026-12-27)
 *              - First release
 */
/* [Opening] */
// Inside width of the drawer, left to right (mm)
opening_width = 500; // [42:0.5:1500]
// Inside depth of the drawer, front to back (mm)
opening_depth = 400; // [42:0.5:1500]
// Total gap left so that the grid drops in (mm)
fit_gap = 0.5; // [0:0.1:4]
// Rounding of the drawer's inside corners (mm)
corner_radius = 2; // [0:0.5:30]

/* [Border] */
// Where the squares sit from left to right
align_x = "center"; // [left, center, right]
// Where the squares sit from front to back
align_y = "center"; // [front, center, back]
// Cut openings in wide borders to save filament
open_border = false;

/* [Cutouts] */
// Measure cutouts in mm from the front left of the drawer, or in whole squares counted from 1
cutout_units = "mm"; // [mm, squares]
// Left, front, width, depth. For squares: first column, first row, columns, rows. Width 0 = unused
cutout_1 = [0, 0, 0, 0]; // [0:0.5:1500]
cutout_2 = [0, 0, 0, 0]; // [0:0.5:1500]
cutout_3 = [0, 0, 0, 0]; // [0:0.5:1500]
cutout_4 = [0, 0, 0, 0]; // [0:0.5:1500]

/* [Printer] */
// Bed size, left to right (mm)
bed_width = 350; // [100:1:1000]
// Bed size, front to back (mm)
bed_depth = 350; // [100:1:1000]
// Space kept free around the edge of the bed (mm)
bed_margin = 5; // [0:1:30]

/* [Joints] */
// Small tabs that line the sections up
tabs = true;
// Gap around each tab (mm). Raise it if the sections won't go together
tab_gap = 0.05; // [0:0.05:0.5]

/* [View] */
// What to show and export
show = "assembled"; // [assembled, print, tab test]
// Section to print. 0 = all of them
piece = 0; // [0:1:100]

/* [Hidden] */
unit = 42;
height = 4.4;       // leaves the ridges 0.5 wide on top, instead of a knife edge
seam = 0.2;         // gap between sections
tab_out = 2.6;      // how far a tab sticks out
tab_high = 2.5;
eps = 0.01;

// ---------- Squares and borders ----------
plate_w = opening_width - fit_gap;
plate_d = opening_depth - fit_gap;
nx = floor(plate_w / unit + 0.0001);
ny = floor(plate_d / unit + 0.0001);
assert(nx > 0 && ny > 0, "The opening is too small for one 42 mm square.");
spare_x = max(0, plate_w - nx * unit);
spare_y = max(0, plate_d - ny * unit);
left = align_x == "left" ? 0 : align_x == "right" ? spare_x : spare_x / 2;
front = align_y == "front" ? 0 : align_y == "back" ? spare_y : spare_y / 2;
right = spare_x - left;
back = spare_y - front;

// ---------- Splitting into sections ----------
reach = tabs ? tab_out : 0;
function sum(v, i = 0) = i >= len(v) ? 0 : v[i] + sum(v, i + 1);
// Most squares each of k sections could hold, along a bed of length l
function caps(k, a, b, l) = [for (i = [0:k - 1])
    floor((l - (i == 0 ? a : 0) - (i == k - 1 ? b : reach)) / unit + 0.0001)];
function fits(k, n, a, b, l) = let (c = caps(k, a, b, l)) min(c) >= 1 && sum(c) >= n;
function fewest(n, a, b, l, k = 1) = k > n ? 0 : fits(k, n, a, b, l) ? k : fewest(n, a, b, l, k + 1);
// Deals the squares out one at a time, to the section with the fewest
function smallest(c, m, i = 0, best = -1) = i >= len(c) ? best
    : smallest(c, m, i + 1, c[i] < m[i] && (best < 0 || c[i] < c[best]) ? i : best);
function deal(n, c, m) = n == 0 ? c
    : let (s = smallest(c, m)) deal(n - 1, [for (i = [0:len(c) - 1]) c[i] + (i == s ? 1 : 0)], m);
function plan(n, a, b, l) = let (k = fewest(n, a, b, l))
    k == 0 ? [] : deal(n, [for (i = [0:k - 1]) 0], caps(k, a, b, l));

bx = bed_width - 2 * bed_margin;
by = bed_depth - 2 * bed_margin;
// Tries the sections both ways round on the bed, and keeps the way with fewer
cols_a = plan(nx, left, right, bx);
rows_a = plan(ny, front, back, by);
cols_b = plan(nx, left, right, by);
rows_b = plan(ny, front, back, bx);
total_a = len(cols_a) * len(rows_a);
total_b = len(cols_b) * len(rows_b);
assert(total_a + total_b > 0, "The bed is too small for one square and its border. Try another align_x or align_y.");
turned = total_a == 0 || (total_b > 0 && total_b < total_a);
cols = turned ? cols_b : cols_a;
rows = turned ? rows_b : rows_a;
nc = len(cols);
nr = len(rows);
function before(v, i) = i <= 0 ? 0 : v[i - 1] + before(v, i - 1);
function line_x(n) = left + n * unit;
function line_y(n) = front + n * unit;
function x0(c) = c == 0 ? 0 : line_x(before(cols, c)) + seam / 2;
function x1(c) = c == nc - 1 ? plate_w : line_x(before(cols, c + 1)) - seam / 2;
function y0(r) = r == 0 ? 0 : line_y(before(rows, r)) + seam / 2;
function y1(r) = r == nr - 1 ? plate_d : line_y(before(rows, r + 1)) - seam / 2;
function size_x(c) = x1(c) - x0(c) + (c < nc - 1 ? reach : 0);
function size_y(r) = y1(r) - y0(r) + (r < nr - 1 ? reach : 0);
function round1(v) = round(v * 10) / 10;

echo(str("GRID: ", nx, " x ", ny, " squares"));
echo(str("BORDER: left ", round1(left), ", right ", round1(right), ", front ", round1(front), ", back ", round1(back), " mm"));

// ---------- Cutouts ----------
// Each becomes [left, front, right, back] on the plate. In squares, a cutout at
// the edge of the grid takes the border with it.
in_mm = cutout_units == "mm";
cuts = [for (q = [cutout_1, cutout_2, cutout_3, cutout_4]) if (q[2] > 0 && q[3] > 0)
    in_mm ? [q[0], q[1], q[0] + q[2], q[1] + q[3]] - fit_gap / 2 * [1, 1, 1, 1]
    : [q[0] <= 1 ? -1 : line_x(q[0] - 1), q[1] <= 1 ? -1 : line_y(q[1] - 1),
       q[0] - 1 + q[2] >= nx ? plate_w + 1 : line_x(q[0] - 1 + q[2]),
       q[1] - 1 + q[3] >= ny ? plate_d + 1 : line_y(q[1] - 1 + q[3])]];
cut_gap = in_mm ? fit_gap / 2 : 0;       // room around whatever the cutout clears
// True if the box [left, front, right, back] stays at least m away from every cutout
function clear(b, m) = len([for (q = cuts)
    if (b[0] < q[2] + m && b[2] > q[0] - m && b[1] < q[3] + m && b[3] > q[1] - m) 1]) == 0;
function has_square(i, j) = clear([line_x(i), line_y(j), line_x(i + 1), line_y(j + 1)], -0.5);
squares = len([for (i = [0:nx - 1], j = [0:ny - 1]) if (has_square(i, j)) 1]);

// Sections with nothing left in them are skipped
function steps(a, b) = let (n = ceil((b - a) / 5)) [for (k = [0:n]) a + (b - a) * k / n];
function is_live(c, r) = len(cuts) == 0 || len([for (x = steps(x0(c) + 1.3, x1(c) - 1.3), y = steps(y0(r) + 1.3, y1(r) - 1.3))
    if (clear([x, y, x, y], cut_gap)) 1]) > 0;
live = [for (r = [0:nr - 1], c = [0:nc - 1]) if (is_live(c, r)) [c, r]];
total = len(live);
assert(total > 0, "The cutouts leave nothing to print.");
assert(piece <= total, str("There are only ", total, " sections."));

if (len(cuts) > 0) echo(str("CUTOUTS: ", len(cuts), ", leaving ", squares, " squares"));
echo(str("SECTIONS: ", total, turned ? " (turned 90 degrees on the bed)" : ""));
for (n = [0:total - 1]) let (c = live[n][0], r = live[n][1])
    echo(str("  section ", n + 1, ": ", len([for (i = [0:cols[c] - 1], j = [0:rows[r] - 1])
        if (has_square(before(cols, c) + i, before(rows, r) + j)) 1]),
        " squares, up to ", round1(size_x(c)), " x ", round1(size_y(r)), " mm"));

// ---------- Sockets ----------
// Every socket of a section is one shape, so that rendering stays quick.
// Each ring is [height, width, corner radius], from the Gridfinity profile.
arc = 6;
function flare(z) = 42 - 2 * (4.65 - z);
rings = [[-1, 36.3, 1.15], [0, 36.3, 1.15], [0.7, 37.7, 1.85], [2.5, 37.7, 1.85],
         [height + 0.1, flare(height + 0.1), 4 - (4.65 - height - 0.1)]];
function ring(q) = [for (k = [0:3], a = [0:arc])
    let (t = k * 90 + a * 90 / arc, h = q[1] / 2 - q[2],
         sx = k == 0 || k == 3 ? 1 : -1, sy = k < 2 ? 1 : -1)
    [sx * h + q[2] * cos(t), sy * h + q[2] * sin(t), q[0]]];
per = 4 * (arc + 1);
socket_points = [for (q = rings) each ring(q)];
function socket_faces(o) = concat(
    [[for (i = [0:per - 1]) o + i]],
    [[for (i = [per - 1:-1:0]) o + (len(rings) - 1) * per + i]],
    [for (l = [0:len(rings) - 2], i = [0:per - 1]) let (j = (i + 1) % per)
        [o + l * per + i, o + (l + 1) * per + i, o + (l + 1) * per + j]],
    [for (l = [0:len(rings) - 2], i = [0:per - 1]) let (j = (i + 1) % per)
        [o + l * per + i, o + (l + 1) * per + j, o + l * per + j]]);

module sockets(cells) {
    polyhedron(
        points = [for (c = cells) for (p = socket_points) [p[0] + c[0], p[1] + c[1], p[2]]],
        faces = [for (n = [0:len(cells) - 1]) each socket_faces(n * len(socket_points))],
        convexity = 10);
}

// ---------- Tabs ----------
// A dovetail pointing along +x, starting on the seam
module tab(grow) {
    neck = 0.9 + grow;
    head = 1.6 + grow;
    translate([0, 0, grow > 0 ? -1 : 0]) linear_extrude(tab_high + (grow > 0 ? 1.2 : 0))
        polygon([[-1, -neck], [0, -neck], [tab_out + grow, -head], [tab_out + grow, head], [0, neck], [-1, neck]]);
}
// Tabs sit where ridges cross a seam, and in any border wide enough
function spots(first, n, a, b, total_n, at_start, at_end, size) = concat(
    n > 1 ? [for (i = [1:n - 1]) a + (first + i) * unit] : [],
    at_start && a >= 8 ? [a / 2] : [],
    at_end && b >= 8 ? [size - b / 2] : []);
function open_at(x, y) = clear([x - 5, y - 5, x + 5, y + 5], cut_gap);
function spots_y(c, r) = [for (y = all_y(r)) if (open_at(x1(c) + seam / 2, y)) y];
function spots_x(c, r) = [for (x = all_x(c)) if (open_at(x, y1(r) + seam / 2)) x];
function all_y(r) = spots(before(rows, r), rows[r], front, back, ny, r == 0, r == nr - 1, plate_d);
function all_x(c) = spots(before(cols, c), cols[c], left, right, nx, c == 0, c == nc - 1, plate_w);

// ---------- Sections ----------
module outline() {
    r = min(corner_radius, plate_w / 2 - 1, plate_d / 2 - 1);
    if (r > 0) translate([r, r]) offset(r, $fn = 64) square([plate_w - 2 * r, plate_d - 2 * r]);
    else square([plate_w, plate_d]);
}

module border_openings(c, r) {
    rim = 3;
    inner = 1.5;
    function wide(b) = b >= 10;
    module opening(x, y, w, d) { if (clear([x, y, x + w, y + d], cut_gap + rim)) translate([x, y]) square([w, d]); }
    for (i = [0:cols[c] - 1]) let (x = line_x(before(cols, c) + i) + 4) {
        if (r == 0 && wide(front)) opening(x, rim, unit - 8, front - rim - inner);
        if (r == nr - 1 && wide(back)) opening(x, plate_d - back + inner, unit - 8, back - rim - inner);
    }
    for (i = [0:rows[r] - 1]) let (y = line_y(before(rows, r) + i) + 4) {
        if (c == 0 && wide(left)) opening(rim, y, left - rim - inner, unit - 8);
        if (c == nc - 1 && wide(right)) opening(plate_w - right + inner, y, right - rim - inner, unit - 8);
    }
}

module section(c, r) {
    difference() {
        linear_extrude(height, convexity = 10) difference() {
            // Shrinking and growing again removes strips too thin to print
            offset(delta = len(cuts) > 0 ? 1.2 : 0) offset(delta = len(cuts) > 0 ? -1.2 : 0) difference() {
                intersection() {
                    outline();
                    translate([x0(c), y0(r)]) square([x1(c) - x0(c), y1(r) - y0(r)]);
                }
                for (q = cuts) translate([q[0] - cut_gap, q[1] - cut_gap])
                    square([q[2] - q[0] + 2 * cut_gap, q[3] - q[1] + 2 * cut_gap]);
            }
            if (open_border) border_openings(c, r);
        }
        cells = [for (i = [0:cols[c] - 1], j = [0:rows[r] - 1])
            let (m = before(cols, c) + i, n = before(rows, r) + j)
            if (has_square(m, n)) [line_x(m + 0.5), line_y(n + 0.5)]];
        if (len(cells) > 0) sockets(cells);
        if (tabs && c > 0) for (y = spots_y(c - 1, r)) translate([x0(c) - seam / 2, y, 0]) tab(max(tab_gap, eps));
        if (tabs && r > 0) for (x = spots_x(c, r - 1)) translate([x, y0(r) - seam / 2, 0]) rotate(90) tab(max(tab_gap, eps));
    }
    if (tabs && c < nc - 1) for (y = spots_y(c, r)) translate([x1(c) + seam / 2, y, 0]) tab(0);
    if (tabs && r < nr - 1) for (x = spots_x(c, r)) translate([x, y1(r) + seam / 2, 0]) rotate(90) tab(0);
}

module number(c, r, n) {
    color("white") translate([(x0(c) + x1(c)) / 2, (y0(r) + y1(r)) / 2, height + 1])
        linear_extrude(0.5) text(str(n + 1), size = 24, halign = "center", valign = "center");
}

shades = ["SteelBlue", "SandyBrown", "MediumSeaGreen", "Plum"];
function shade(c, r) = shades[(c % 2) + 2 * (r % 2)];

module assembled() {
    for (n = [0:total - 1]) let (c = live[n][0], r = live[n][1]) {
        color(shade(c, r)) section(c, r);
        %number(c, r, n);
    }
}

// One section in the corner of its own bed
module on_bed(c, r) {
    if (turned) translate([size_y(r), 0, 0]) rotate(90) translate([-x0(c), -y0(r), 0]) section(c, r);
    else translate([-x0(c), -y0(r), 0]) section(c, r);
}
module print_all() {
    step_x = (turned ? max([for (r = [0:nr - 1]) size_y(r)]) : max([for (c = [0:nc - 1]) size_x(c)])) + 10;
    step_y = (turned ? max([for (c = [0:nc - 1]) size_x(c)]) : max([for (r = [0:nr - 1]) size_y(r)])) + 10;
    for (n = [0:total - 1]) let (c = live[n][0], r = live[n][1])
        translate([(turned ? r : c) * step_x, (turned ? c : r) * step_y, 0]) color(shade(c, r)) on_bed(c, r);
}

// Two small corners of the grid that join with one tab
module tab_test() {
    module block(side) {
        difference() {
            translate([side < 0 ? -14 : seam / 2, -12, 0]) cube([14 - seam / 2, 24, height]);
            sockets([for (i = [-0.5, 0.5], j = [-0.5, 0.5]) [i * unit, j * unit]]);
            if (side > 0) tab(max(tab_gap, eps));
        }
        if (side < 0) tab(0);
    }
    block(-1);
    translate([8, 0, 0]) block(1);
}

if (show == "tab test") tab_test();
else if (show == "assembled") assembled();
else if (piece == 0) print_all();
else on_bed(live[piece - 1][0], live[piece - 1][1]);

/**
 * Gridfinity Hex Bit Holder (parametric, low profile)
 *
 * Holds hex-shank driver bits lying flat in stepped rows, for shallow drawers.
 * Works with Torx, Phillips, Pozidriv, hex, square, slotted and other bits.
 * A printed spring in each hole holds the bit by friction.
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
 *   1. bit_labels        Your sizes, separated by commas. One hole per size.
 *                        They are engraved on top, laid out like the holes.
 *   2. title             Text on top, such as "TORX" or "BITS".
 *                        Leave it empty for no text.
 *   3. bit_length        Overall length of your bits, in mm.
 *   4. drawer_clearance  Drawer floor to the drawer above, in mm.
 *   Rows, height and Gridfinity size are worked out for you.
 *   Press F5 to preview, F6 to render, then export an STL.
 *
 * PRINTING
 *   - Leave print_ready on. The block stands on its back wall with the
 *     holes facing up, and needs no supports.
 *   - PETG recommended, because the springs stay slightly bent.
 *   - 0.4 mm nozzle, 3 walls, 15% infill.
 *
 * CHECK THE FIT FIRST
 *   Turn on test_piece to print one small hole with its label, then turn
 *   it off for the full block. Small pieces print cleaner two at a time.
 *   - Too loose:    raise grip
 *   - Too tight:    lower grip
 *   - Won't go in:  raise slack
 *
 * NOTES
 *   - Tested with 1/4 in hex shank, 50 mm bits.
 *   - The springs need at least 32 mm of the bit inside the hole.
 *     Shorter bits, such as standard 25 mm ones, will slide freely.
 *
 * v1.2 (2026-12-26)
 *              - Size labels moved to the top, where they print clearly
 *              - Added text_angle to turn the top text around
 * v1.1 (2026-12-26)
 *              - Larger, raised size labels
 *              - Added a small test piece
 * v1.0 (2026-12-26)
 *              - First release
 */
/* [Bits] */
// Sizes, separated by commas. One hole is made for each.
bit_labels = "5,6,7,8,9,10,15,20,25,27,30,40";
// Number of bits. 0 = one per label. More than the labels adds blank holes.
bit_count = 0; // [0:1:60]
// Overall length of a bit (mm)
bit_length = 50; // [25:1:150]
// Hex shank, across the flats (mm). 1/4 inch = 6.35
bit_flats = 6.35; // [4:0.05:8]
// How much of the tip shows (mm)
tip_showing = 14; // [8:1:25]

/* [Drawer and grid] */
// Drawer floor to the drawer above (mm)
drawer_clearance = 48; // [20:1:150]
// Height kept free for a baseplate (mm)
baseplate_allowance = 6; // [0:0.5:12]
// Width in Gridfinity units. 0 = narrowest that fits
grid_width = 0; // [0:1:6]
// Length in Gridfinity units. 0 = shortest that fits
grid_length = 0; // [0:1:6]

/* [Fit] */
// Channel slack around the bit (mm). Raise it if a bit won't go in
slack = 0.4; // [0.2:0.05:0.8]
// Spring squeeze (mm). Raise it if bits are loose, lower it if tight
grip = 0.3; // [0:0.05:0.6]
// Spring thickness (mm)
leaf = 0.9; // [0.8:0.05:1.4]

/* [Look] */
// Text on the top. Leave empty for none
title = "TORX";
// Which way the top text reads. 0 = from the front, 180 = with the tips pointing up
text_angle = 180; // [0:180:180]
// Also put small raised labels above the holes. These need a fine nozzle
hole_labels = false;
// Engraving depth, and height of raised labels (mm)
engrave = 0.6; // [0.2:0.1:1]
// Text font
label_font = "Liberation Sans:style=Bold";
// Stand the block on its back wall, ready to print
print_ready = true;
// Make only a small one-hole piece, to check the fit and the label
test_piece = false;
// Show grey bits in the preview (never exported)
show_bits = true;

/* [Hidden] */
$fn = 48;
eps = 0.01;

// ---------- Reading the list of sizes ----------
function split(s, i = 0, cur = "") =
    i >= len(s) ? [cur]
    : s[i] == "," ? concat([cur], split(s, i + 1, ""))
    : split(s, i + 1, str(cur, s[i]));
function join(v, i = 0) = i >= len(v) ? "" : str(v[i], join(v, i + 1));
function first_ink(s, i = 0) = i >= len(s) || s[i] != " " ? i : first_ink(s, i + 1);
function last_ink(s, i) = i < 0 || s[i] != " " ? i : last_ink(s, i - 1);
function trim(s) = let (a = first_ink(s), b = last_ink(s, len(s) - 1))
    b < a ? "" : join([for (k = [a:b]) s[k]]);

labels = [for (raw = split(bit_labels)) let (t = trim(raw)) if (len(t) > 0) t];
count = bit_count > 0 ? bit_count : len(labels);

// ---------- Layout ----------
unit = 42;
play = 0.5;                                // a bin is 0.5 smaller than its cells
channel = bit_flats + slack;               // across the flats
corners = channel / cos(30);               // across the corners
pitch = corners + 1.8;                     // hole to hole, sideways
row_gap = 4.85;                            // room for a spring and a label
row_pitch = channel + row_gap;
floor_z = 7.025;                           // underside of the lowest channels
top_gap = 5.025;                           // above the highest channels
side_wall = 2.4;
back_wall = 2.5;
depth = bit_length - tip_showing;          // how deep a bit sits
shelf = tip_showing + 0.75;                // front ledge under the lowest tips

function per_row(w) = max(0, floor((w * unit - play - 2 * side_wall - corners) / pitch + 0.001) + 1);
max_rows = floor((drawer_clearance - baseplate_allowance - floor_z - top_gap + row_gap) / row_pitch + 0.001);
function fit_width(w = 1) = w > 20 || per_row(w) * max_rows >= count ? w : fit_width(w + 1);

gx = grid_width > 0 ? grid_width : max_rows > 0 ? fit_width() : 1;
rows = ceil(count / max(1, per_row(gx)));
need_length = shelf + (rows - 1) * tip_showing + depth + back_wall;
min_gy = ceil((need_length + play) / unit);
gy = grid_length > 0 ? grid_length : min_gy;

width = gx * unit - play;
length = gy * unit - play;
height = floor_z + rows * channel + (rows - 1) * row_gap + top_gap;

assert(count > 0, "Enter at least one size in bit_labels, or a bit_count.");
assert(depth >= 8, "Bits would sit under 8 mm deep: lower tip_showing.");
assert(max_rows > 0, "Not enough height for even one row: check drawer_clearance.");
assert(rows <= max_rows, str("Needs ", rows, " rows but only ", max_rows, " fit the height. Raise grid_width, or set it to 0."));
assert(gy >= min_gy, str("Needs a grid_length of at least ", min_gy, "."));

// Bits are shared out as evenly as possible. Row 0 is the top one.
base_n = floor(count / rows);
extra = count - base_n * rows;
function rank(i) = i < rows / 2 ? 2 * i : 2 * (rows - 1 - i) + 1;
function row_n(i) = base_n + (rank(i) < extra ? 1 : 0);
function before(i) = i <= 0 ? 0 : row_n(i - 1) + before(i - 1);

function face_y(i) = shelf + (rows - 1 - i) * tip_showing;
function row_z(i) = floor_z + channel / 2 + (rows - 1 - i) * row_pitch;
function step_top(i) = i == 0 ? height : row_z(i - 1) - channel / 2 - 0.2;
function hole_x(i, k) = (k - (row_n(i) - 1) / 2) * pitch;

// ---------- Spring ----------
// The bump presses 19.5 mm from the bit's back end, on the hex and clear of
// the ball groove. Channels under 32 mm deep are too short for a spring that bends.
has_spring = depth >= 32;
spring_from = max(2.5, depth - 33.5);
spring_to = depth - 5.5;
bump_at = (spring_from + spring_to) / 2;
leaf_w = channel * 0.74;

echo(str(count, " bits in ", rows, " row(s), top to bottom: ", [for (i = [0:rows - 1]) row_n(i)]));
echo(str("Gridfinity size ", gx, " x ", gy, ", ", height, " mm tall"));
if (!has_spring)
    echo("WARNING: these channels are too short for the grip springs, so bits will slide freely.");
if (bit_count > 0 && bit_count < len(labels))
    echo("WARNING: bit_count is lower than the number of labels, so the last ones are left out.");

// ---------- Shapes ----------
// Extrudes a front-view outline (x, z) backward, along +y
module along_y(d) { rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(d) children(); }

module rounded(w, l, r) { offset(r) square([w - 2 * r, l - 2 * r], center = true); }

// Rounded at the front, bevelled at the back so that it starts cleanly on the bed
module footprint() {
    r = 3.75;
    c = 3;
    hull() {
        for (s = [-1, 1]) translate([s * (width / 2 - r), r]) circle(r);
        translate([-width / 2, length - c - 1]) square([width, 1]);
        translate([-width / 2 + c, length - 1]) square([width - 2 * c, 1]);
    }
}

module foot() {
    module slab(z, s, r) { translate([0, 0, z]) linear_extrude(eps) rounded(s, s, r); }
    hull() { slab(0, 35.6, 0.8); slab(0.8, 37.2, 1.6); }
    hull() { slab(0.8, 37.2, 1.6); slab(2.6, 37.2, 1.6); }
    hull() { slab(2.6, 37.2, 1.6); slab(4.75, 41.5, 3.75); }
}

module feet() {
    difference() {
        for (i = [0:gx - 1], j = [0:gy - 1])
            translate([(i - (gx - 1) / 2) * unit, j * unit + unit / 2 - play / 2, 0]) foot();
        // A plain 45 degree slope behind each foot, so that it prints without supports
        for (j = [0:gy - 1])
            translate([0, j * unit + unit - play, 0]) rotate([90, 0, 90])
                linear_extrude(width + 2, center = true)
                    polygon([[0, 4.75], [-4.75, 0], [-4.75, -1], [0.25, -1], [0.25, 4.75]]);
    }
}

module step(i) {
    top = step_top(i);
    r = 3;
    translate([0, face_y(i), 0]) along_y(length - face_y(i)) hull() {
        translate([-width / 2, 4.75]) square([width, 1]);
        for (s = [-1, 1]) translate([s * (width / 2 - r), top - r]) circle(r);
    }
}

module body() {
    feet();
    translate([-width / 2, 0, 4.75]) cube([width, length, floor_z - 0.625 - 4.75]);
    for (i = [0:rows - 1]) step(i);
}

// Everything below is drawn from the middle of a hole's mouth
module channel_cut() {
    translate([0, -eps, 0]) along_y(depth + eps) circle(d = corners, $fn = 6);
    // Frees a thin strip above the bit, held at both ends, so that it can bend
    if (has_spring) translate([0, spring_from, 0]) along_y(spring_to - spring_from) difference() {
        low = channel * 0.3;
        translate([-leaf_w / 2 - 0.6, low]) square([leaf_w + 1.2, channel / 2 + leaf + 0.9 - low]);
        translate([-leaf_w / 2, channel / 2]) square([leaf_w, leaf]);
    }
}

// A gentle bump under the strip, pressing on the bit's flat
module bump() {
    sag = slack + grip;
    r = (36 + sag * sag) / (2 * sag);
    w = min(3.2, channel * 0.47);
    intersection() {
        translate([0, bump_at, channel / 2 - sag + r]) rotate([0, 90, 0]) cylinder(r = r, h = w, center = true, $fn = 360);
        translate([-w / 2, bump_at - 7, channel / 2 - sag - 1]) cube([w, 14, sag + 1.2]);
    }
}

// Small raised labels on the face with the holes
module hole_label(t) {
    size = 4;
    stretch = min(1.25, (pitch - 1.4) / (len(t) * size * 0.8));
    translate([0, -engrave, 0]) along_y(engrave + 0.2)
        translate([0, channel / 2 + 0.45]) offset(r = 0.06) scale([stretch, 1])
            text(t, size = size, font = label_font, halign = "center", $fn = 24);
}

// The top is a wall while printing, so text comes out much cleaner there. The
// sizes are laid out like the holes, as you see them when reading the text.
// Each is in line with its own hole, and the lowest row is nearest the holes.
deck = length - face_y(0);
map_pitch = min(7.6, (deck - 1.5) / rows);
map_size = min(4.8, map_pitch - 2);
map_end = len(labels) > 0 ? 1.2 + rows * map_pitch : 0;
title_size = min(7.5, (width - 6) / max(1, len(title)) * 1.05, deck - map_end - 3);

module top_text(t, size, most) {
    rotate(text_angle) scale([min(1, most / (len(t) * size * 0.8)), 1])
        text(t, size = size, font = label_font, halign = "center", valign = "center", $fn = 24);
}
module top_cut() {
    translate([0, face_y(0), height - engrave]) linear_extrude(engrave + 1) {
        for (i = [0:rows - 1], k = [0:row_n(i) - 1]) {
            n = before(i) + k;
            if (n < len(labels))
                translate([hole_x(i, k), 1.2 + (rows - i - 0.5) * map_pitch]) top_text(labels[n], map_size, pitch - 1.4);
        }
        if (len(title) > 0 && title_size >= 3)
            translate([0, (map_end + deck) / 2]) rotate(text_angle)
                text(title, size = title_size, font = label_font, halign = "center", valign = "center");
    }
}
if (len(title) > 0 && title_size < 3) echo("WARNING: no room for the title above the sizes, so it is left out.");

module holder() {
    difference() {
        intersection() {
            body();
            translate([0, 0, -1]) linear_extrude(height + 2) footprint();
        }
        for (i = [0:rows - 1], k = [0:row_n(i) - 1]) translate([hole_x(i, k), face_y(i), row_z(i)]) {
            channel_cut();
        }
        top_cut();
    }
    for (i = [0:rows - 1], k = [0:row_n(i) - 1]) translate([hole_x(i, k), face_y(i), row_z(i)]) {
        if (has_spring) bump();
        n = before(i) + k;
        if (n < len(labels) && hole_labels) hole_label(labels[n]);
    }
}

// One hole with the longest label, cut the same way as in the full block
test_length = depth + back_wall;
module tester() {
    longest = len(labels) > 0 ? max([for (t = labels) len(t)]) : 0;
    long_ones = [for (t = labels) if (len(t) == longest) t];
    name = longest > 0 ? long_ones[len(long_ones) - 1] : "";
    w = pitch + 4;
    low = channel / 2 + 2.4;
    translate([0, 0, low]) {
        difference() {
            translate([-w / 2, 0, -low]) cube([w, test_length, low + channel / 2 + row_gap - 0.2]);
            channel_cut();
            translate([0, 9, channel / 2 + row_gap - 0.2 - engrave]) linear_extrude(engrave + 1)
                top_text(name, map_size, pitch - 1.4);
        }
        if (has_spring) bump();
        if (hole_labels) hole_label(name);
    }
}

module sample_bits() {
    hex = min(27, bit_length * 0.6);
    for (i = [0:rows - 1], k = [0:row_n(i) - 1])
        translate([hole_x(i, k), face_y(i) + depth, row_z(i) - slack / 2]) rotate([90, 0, 0]) {
            cylinder(d = bit_flats / cos(30), h = hex, $fn = 6);
            cylinder(d = bit_flats * 0.65, h = bit_length, $fn = 24);
        }
}

module placed(l) {
    if (print_ready) translate([0, 0, l]) rotate([-90, 0, 0]) children();
    else children();
}

if (test_piece) placed(test_length) tester();
else {
    placed(length) holder();
    if (show_bits) %placed(length) sample_bits();
}

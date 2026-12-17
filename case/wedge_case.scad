// Bedside clock case, "4.3 clean": rounded clock-radio wedge, 124 mm wide.
// For the LCDWiki 2.8" ESP32-32E display board (E32R28T). Board dimensions are
// from the manufacturer drawing (E32R28T_Size.pdf, lcdwiki.com) - MEASURE THE REAL BOARD
// before printing.
//
// Three printed parts, no supports:
//   body  - off-white wedge shell. Print UPSIDE DOWN (flat top on the bed). The
//           front opening, cable slot and sensor slots are all open towards the
//           rim, so nothing bridges.
//   plate - smoked face plate carrying the board. Print FACE DOWN. Its edge is a
//           45 deg bevel that seats in the frame from behind (no flange ledge).
//   base  - dark base plate with the sensor pocket. Print flat.
//   spacers - four collars that thread onto the board screws, under the heads (any colour).
//   Bridges only (no overhangs): pocket roof 26 mm, USB port roof 9.5 mm, vent
//   slot ends 2.5 mm, screw recess roofs.
//
// Screws: 8 x M3 x 10 socket head cap screws (head 5.5 across, 3 tall), threading
// straight into the printed pilot holes.
//
// Assembly:
//   1. Thread a printed collar onto each of four M3 x 10 screws, up to the head
//      (once; it stays on). Board straight onto the plate's four posts, nothing in
//      between, then the screws. The collar is what stops the screw coming out
//      through the face.
//   2. Plug in the sensor lead. USB-C: an ordinary straight plug goes in from
//      outside, through the port opening in the end wall (side_port). Only a
//      right-angle plug (12 mm or less past the port) fits inside the case; its
//      cable then leaves by the slot in the back wall.
//   3. Tip the plate into the body from below: top edge up into the slot behind
//      the top of the frame, then swing the bottom forward into the opening.
//   4. Sensor into the base pocket, cable into the slot in the back wall, base on
//      (its groove traps the plate's bottom edge), 4 x M3 x 10 screws from below.
//
// World coordinates: X across (0 = centre), Y from the front (0) to the back,
// Z up from the underside of the body. The base hangs below Z = 0.

/* [Version] */
// Model revision. BUMP THIS ON EVERY CHANGE TO THE GEOMETRY, add a line to
// versions/VERSIONS.md, then run build.py. It is stamped into every part (on a
// hidden inside face), and is in every exported file's name and folder.
rev = 10;

/* [What to render] */
part = "assembly"; // [assembly, exploded, section, body, plate, plate_test, base, spacers, chk_plate_board, chk_body_plate, chk_body_board, chk_base_plate, chk_base_body, chk_base_board]
pretty = false;      // assembly only: lit screen, no plug (for colour renders)

/* [Layout] */
usb_left = true;     // USB-C end of the board on the viewer's left (JST edge then at the bottom).
                     // Needs firmware 3.6.4 or later (display rotation 270).
side_port = true;    // opening in the end wall for a straight USB-C plug
port_w   = 15;       // opening for the plug's moulded body: along the board's 50 mm side...
port_h   = 9.5;      // ...and through its thickness

/* [Outside shape] */
W        = 124;
D        = 72;
H        = 66;       // body height (plus the base)
ty       = 26;       // how far back the top of the sloped face is
r_front  = 24;       // plan radius of the front corners
r_back   = 36;       // plan radius of the back corners (D/2 = full round)
top_ch   = 2.5;      // 45 deg chamfer round the top edge: both sides and the back (not the front edge)
wall     = 2.4;

/* [Face plate] */
frame    = 6;        // body-coloured frame around the smoked plate (top and sides)
bev_n    = 12;       // the plate's edge is a 45 deg bevel (in this many steps) that seats in a
                     // matching bevel in the frame, so neither part has a ledge to support
fit      = 0.25;
ring_t   = 2.0;      // flange thickness
tongue   = 1.2;      // plate bottom edge drops this far into the base groove
t_c      = 38;       // screen centre, measured up the slope from the body's underside
win_margin = 0.5;    // window is this much larger than the LCD active area, all round
glass_gap  = 0.3;    // air gap so the plate never presses the resistive touch film

/* [Base] */
base_t   = 4;
plinth   = 2;        // base is this much larger than the body all round

/* [Sensor pocket (SHT45 breakout)] */
// The sensor board used is 10.2 x 13.2 mm, about 22 mm long with its plug: it lies along
// the pocket's width.
sens_w   = 26;       // inside width
sens_d   = 14;       // inside depth
sens_h   = 13;       // inside height
lead_l   = 6;        // length of the slot for the sensor lead, from the back edge of the pocket wall

/* [Board - from the drawing] */
pcb_w      = 50.0;
pcb_l      = 86.0;
pcb_t      = 1.6;
hole_inset = 4.0;
stack_h    = 4.0;    // tape + LCD + touch, above the PCB front
smd_h      = 5.09;   // tallest part on the back
// Window, settled by test prints against the real board (r1-r5): it starts 17 mm
// from the USB end and is 56.5 x 42.5 mm, centred across the width - within a
// millimetre of the drawing's active area (57.6 x 43.2 at 17.1 mm) after all.
aa_w       = 42.5;   // visible area, across the 50 mm width
aa_l       = 56.5;   // ... and along the 86 mm length
aa_far     = 12.5;   // visible area to the antenna end (86 - 17 - 56.5)
glass_l    = 71.2;   // display module (glass) as measured on a real board: along the board...
glass_w    = 50.6;   // ...and across it (0.3 mm wider than the PCB each side)
glass_y0   = 7.4;    // from the USB end of the board to the glass
post_d     = 6.4;
pilot_d    = 2.9;    // M3 machine screws threading straight into the plastic (2.6 printed too tight to start)
screw_d    = 3.4;
screw_l    = 10;     // M3 x 10 socket head cap screws throughout
head_d     = 6.2;    // counterbore for the 5.5 mm head
head_h     = 3.2;    // counterbore depth: the 3 mm head sits below the surface
cap_h      = 3.0;    // the head itself (mock-up only)
pad_h      = 1.6;    // pads on the base under each boss, so there is 2.4 mm of floor under the head
spacer_h   = 3.2;    // ring under each board screw head: the screw then stops 0.7 mm short of
spacer_d   = 6.0;    // the bottom of its pilot hole (which ends 0.9 mm behind the face)
boss_h     = 12;     // straight part of the base screw bosses
pilot_l    = head_h - base_t + screw_l + 1;   // base screw pilots: 1 mm deeper than the screw reaches

// version mark: sunk 0.6 mm into an upward-facing inside surface, at z = 0 of the caller
module stamp(size = 6) translate([0, 0, -0.6])
    linear_extrude(0.6 + eps) text(str("r", rev), size = size, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");

$fn = 48;
eps = 0.01;

// ---------------------------------------------------------------- derived
theta   = atan(ty / H);                 // lean of the face, from vertical
L       = sqrt(ty * ty + H * H);        // length of the slope
s       = usb_left ? 1 : -1;
scr_cy  = pcb_l - aa_far - aa_l / 2;    // screen centre, from the USB end (45.9)
plate_t = wall + 0.1;                   // plate front layer (flush with the body)
n_glass = plate_t + glass_gap;          // depths behind the outer face
n_pcb   = n_glass + stack_h;
n_pcbbk = n_pcb + pcb_t;
ww      = aa_l + 2 * win_margin;        // window
wh      = aa_w + 2 * win_margin;
// board position in face coordinates: x across, t up the slope
function bx(Y) = s * (Y - scr_cy);
function bt(X) = usb_left ? t_c - pcb_w / 2 + X : t_c + pcb_w / 2 - X;
holes = [for (Y = [hole_inset, pcb_l - hole_inset], X = [hole_inset, pcb_w - hole_inset]) [bx(Y), bt(X)]];

// half-width of the body at depth y from the front
function hw(y) = y >= r_front ? W / 2 : W / 2 - r_front + sqrt(r_front * r_front - (r_front - y) * (r_front - y));
N = 60;
face_pts = concat([for (i = [0:N])      let(t = L * i / N) [ hw(t * sin(theta)), t]],
                  [for (i = [N:-1:0])   let(t = L * i / N) [-hw(t * sin(theta)), t]]);

// base screw bosses: [position, direction towards the wall]
k = cos(45);
bosses = [for (sx = [-1, 1]) each [
    [[sx * (W/2 - r_front + (r_front - wall - 3.5) * k), r_front - (r_front - wall - 3.5) * k], [sx * k, -k]],
    [[sx * (W/2 - r_back + (r_back - wall - 3.5) * k), D - r_back + (r_back - wall - 3.5) * k], [sx * k, k]]]];

cable_x  = -s * 20;      // cable slot in the back wall
pocket_x =  s * 4;       // sensor pocket centre

assert(spacer_h + pcb_t + (n_pcb - 0.9) - screw_l >= 0.5, "board screw would bottom out in its pilot hole");
assert(screw_l - spacer_h - pcb_t >= 4.5, "board screw has too little thread in the post");
assert(boss_h > pilot_l, "base screw pilot comes out of the top of its boss");
assert(hw(bt(0) * sin(theta) + n_pcb * cos(theta)) - wall > max(scr_cy, pcb_l - scr_cy) + 0.5, "board does not fit between the end walls");

// ---------------------------------------------------------------- frames
// Face frame: authored as (x, t, n) = (across, up the slope, into the body).
module FACE() multmatrix([[-1, 0, 0, 0], [0, sin(theta), cos(theta), 0], [0, cos(theta), -sin(theta), 0], [0, 0, 0, 1]])
    mirror([1, 0, 0]) children();

module face2d()     polygon(face_pts);
module face2d_ext() { face2d(); translate([-hw(0), -10]) square([2 * hw(0), 10 + eps]); }   // open at the bottom
// The opening for the plate, at depth k behind the outer face: frame-width inside the
// face outline, growing 45 deg with depth (the bevel). Near the rim its sides run in
// at lim_k (under 45 deg when the body is printed upside down) instead of following
// the rounded corners, which would be an overhang.
lim_k = 0.85;
xb    = hw(0) - 2;
module lim2d() polygon([[-xb, -10], [xb, -10], [xb, 0], [xb + lim_k * L, L], [xb + lim_k * L, L + 10],
                        [-xb - lim_k * L, L + 10], [-xb - lim_k * L, L], [-xb, 0]]);
module open0() { offset(delta = -frame) face2d_ext(); translate([-W, -10]) square([2 * W, 10 + frame + 2.5]); }
module open2d(k = 0) intersection() { offset(delta = k) open0(); lim2d(); }
module plan() hull() for (sx = [-1, 1]) {
    translate([sx * (W/2 - r_front), r_front]) circle(r_front, $fn = 120);
    translate([sx * (W/2 - r_back), D - r_back]) circle(r_back, $fn = 120);
}
module profile() polygon([[0, 0], [D, 0], [D, H - top_ch], [D - top_ch, H], [ty, H]]);
module prof3d() rotate([90, 0, 90]) linear_extrude(W + 2, center = true) children();

// the plan extruded from z0 to top, with a 45 deg chamfer of ch round its top edge
module plan_solid(inset, z0, top, ch) {
    translate([0, 0, z0]) linear_extrude(top - ch - z0) offset(delta = -inset) plan();
    if (ch > 0) hull() {
        translate([0, 0, top - ch - eps]) linear_extrude(eps) offset(delta = -inset) plan();
        translate([0, 0, top - eps]) linear_extrude(eps) offset(delta = -inset - ch) plan();
    }
}
module outer() intersection() { prof3d() profile(); plan_solid(0, 0, H, top_ch); }
module cavity() intersection() {
    // inner profile, with the slope line carried on below the rim so the bottom stays open
    prof3d() offset(delta = -wall) polygon([[-10 * ty / H, -10], [D, -10], [D, H - top_ch], [D - top_ch, H], [ty, H]]);
    // the inside follows the chamfer, so the wall keeps its thickness round the top edge
    plan_solid(wall, -5, H - wall, max(0, top_ch - wall * (2 - sqrt(2))));
}

// ---------------------------------------------------------------- body
module boss(b) {
    p = b[0]; d = b[1];
    difference() {
      intersection() {
        outer();
        hull() {
            translate([p[0], p[1], 0]) cylinder(d = 7, h = boss_h);
            translate([p[0] + d[0] * 7, p[1] + d[1] * 7, boss_h + 6.9]) cylinder(d = 7, h = 0.1);   // 45 deg gusset into the wall
        }
      }
      // keep clear of the plate's flange (the front bosses reach up beside it)
      FACE() translate([-W, -20, -1]) cube([2 * W, L + 40, 1 + plate_t + ring_t + 0.4]);
    }
}
module body() {
    difference() {
        union() {
            difference() { outer(); cavity(); }
            // rib behind the top of the plate's flange (makes the slot it tips into)
            intersection() {
                outer();
                FACE() translate([-50, L - frame, plate_t + ring_t + 0.35]) cube([100, frame + 8, 1.6]);
            }
            for (b = bosses) boss(b);
        }
        // front opening for the plate, open at the bottom
        FACE() {
            translate([0, 0, -1]) linear_extrude(1 + eps) open2d(0);
            for (i = [0:bev_n - 1]) translate([0, 0, i * wall / bev_n]) linear_extrude(wall / bev_n + eps) open2d((i + 1) * wall / bev_n);
            translate([0, 0, wall]) linear_extrude(0.6) open2d(wall);
        }
        // base screw pilots
        for (b = bosses) translate([b[0][0], b[0][1], -eps]) cylinder(d = pilot_d, h = pilot_l);
        // the bosses stop short of the rim, for the pads on the base
        intersection() {
            cavity();
            for (b = bosses) translate([b[0][0], b[0][1], -1]) cylinder(d = 7.4, h = 1 + pad_h + 0.2);
        }
        // port for a straight USB-C plug, in line with the board's connector
        if (side_port) FACE() translate([usb_left ? -W : scr_cy + 2, t_c - port_w / 2, n_pcbbk + 1.6 - port_h / 2])
            cube([W - scr_cy - 2, port_w, port_h]);
        // cable slot, open at the rim
        translate([cable_x - 3.2, D - wall - 1, -1]) cube([6.4, wall + 2, 10]);
        // sensor pocket slots, open at the rim
        for (i = [-3:3]) translate([pocket_x + i * 4 - 1.1, D - wall - 1, -1]) cube([2.2, wall + 2, 12]);
        // version mark inside the roof (reads normally looking into the upturned body)
        translate([0, (ty + D - top_ch) / 2 + 3, H - wall]) rotate([180, 0, 0]) stamp(7);
        // warm-air vents, high on the back
        for (i = [-2:2]) translate([s * 14 + i * 4 - 1.25, D - wall - 1, 32]) cube([2.5, wall + 2, 22]);
    }
}

// ---------------------------------------------------------------- plate (in face coordinates)
module pslice(k) intersection() {
    offset(delta = -fit) open2d(k);
    translate([-W, -tongue]) square([2 * W, tongue + L]);
}
module ring2d() difference() {
    pslice(plate_t);
    intersection() {
        offset(delta = -(frame + 4)) face2d_ext();
        translate([-W, 4]) square([2 * W, L]);
    }
    // room for the display module itself: its top edge reaches under the flange (r1-r7
    // had the flange 2.4 mm over the glass, which kept that edge from seating)
    translate([min(bx(glass_y0), bx(glass_y0 + glass_l)) - 0.6, t_c - glass_w / 2 - 0.6]) square([glass_l + 1.2, glass_w + 1.2]);
}
module plate_local() {
    difference() {
        union() {
            for (i = [0:bev_n - 1]) translate([0, 0, i * plate_t / bev_n]) linear_extrude(plate_t / bev_n + eps) pslice(i * plate_t / bev_n);
            translate([0, 0, plate_t - eps]) linear_extrude(ring_t + eps) ring2d();
            for (h = holes) translate([h[0], h[1], plate_t - eps]) cylinder(d = post_d, h = n_pcb - plate_t + eps);
        }
        // window, chamfered 45 deg towards the front so fingers reach the edges
        hull() {
            translate([0, t_c, -eps]) linear_extrude(eps) square([ww + 2 * plate_t, wh + 2 * plate_t], center = true);
            translate([0, t_c, plate_t]) linear_extrude(eps) square([ww, wh], center = true);
        }
        for (h = holes) translate([h[0], h[1], 0.9]) cylinder(d = pilot_d, h = n_pcb);
        // marks on the back, in the wide margin at the USB end, upright when the plate's
        // top is up: "USB", an arrow pointing at the end the board's USB-C goes, the version.
        // (Drawn mirrored here: they are read from behind.)
        translate([(bx(0) + bx(scr_cy - aa_l / 2 - win_margin)) / 2, t_c, plate_t]) mirror([1, 0, 0]) {
            translate([0, 9.5, -0.6]) linear_extrude(0.6 + eps)
                text("USB", size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
            translate([0, 0, -0.6]) linear_extrude(0.6 + eps) scale([s, 1])
                polygon([[-5.5, -1], [1, -1], [1, -3.2], [5.5, 0], [1, 3.2], [1, 1], [-5.5, 1]]);
            translate([0, -9.5, 0]) stamp();
        }
    }
}
module plate() FACE() plate_local();

// ---------------------------------------------------------------- base
module pocket() {
    x0 = pocket_x - sens_w / 2; y1 = D - wall - 0.4; y0 = y1 - sens_d;
    difference() {
        translate([x0 - 1.6, y0 - 1.6, -eps]) cube([sens_w + 3.2, sens_d + 1.6, sens_h + 1.2 + eps]);
        translate([x0, y0, -1]) cube([sens_w, sens_d + 1, sens_h + 1]);
        // way out for the sensor lead: a slot in the side wall nearer the board's
        // connectors, open at the back, so the lead is laid in from behind (its plug
        // never has to pass through anything) and the body's back wall closes it.
        // 3 mm high at its inner end; the top rises at 45 deg so it prints unsupported.
        translate([pocket_x - s * (sens_w / 2 + 0.8) - 1.8, 0, 0]) rotate([90, 0, 90]) linear_extrude(3.6)
            polygon([[y1 + 1, -eps], [y1 - lead_l, -eps], [y1 - lead_l, 3], [y1 + 1, 4 + lead_l]]);
    }
}
module base() {
    difference() {
        union() {
            translate([0, 0, -base_t]) linear_extrude(base_t) offset(r = plinth) plan();
            pocket();
            for (b = bosses) translate([b[0][0], b[0][1], -eps]) cylinder(d = 6.6, h = pad_h + eps);
        }
        // groove for the plate's bottom edge
        FACE() translate([-hw(0), -tongue - 0.4, -0.35]) cube([2 * hw(0), tongue + 0.4 + 2.6, plate_t + ring_t + 0.75]);
        for (b = bosses) translate([b[0][0], b[0][1], -base_t - eps]) {
            cylinder(d = screw_d, h = base_t + pad_h + 1);
            cylinder(d = head_d, h = head_h);
        }
        // version mark on the inside (top) face
        translate([0, 30, 0]) stamp(7);
        // air in from below, under the sensor
        for (i = [-2:2]) translate([pocket_x + i * 5 - 1, D - wall - sens_d + 1.5, -base_t - 1]) cube([2, sens_d - 4, base_t + 2]);
    }
}

// ---------------------------------------------------------------- mock board (preview and checks)
module board(plug = true) FACE() {
    x0 = usb_left ? -scr_cy : -(pcb_l - scr_cy);
    color("darkgreen") translate([x0, t_c - pcb_w / 2, n_pcb]) cube([pcb_l, pcb_w, pcb_t]);
    // display module, at the size measured on a real board (71.1 x 50.6 glass)
    color("dimgray") translate([min(bx(glass_y0), bx(glass_y0 + glass_l)), t_c - glass_w / 2, n_glass]) cube([glass_l, glass_w, stack_h]);
    // USB-C connector (on the back, protrudes 0.5 past the board end)
    color("silver") translate([usb_left ? x0 - 0.5 : x0 + pcb_l - 6.8, t_c - 4.5, n_pcbbk]) cube([7.3, 9, 3.2]);
    // JST connectors along the X = 0 edge
    color("white") for (Y = [67.75, 51.52, 36.36])
        translate([bx(Y) - 3.5, min(bt(0), bt(4.5)), n_pcbbk]) cube([7, 4.5, smd_h]);
    // board screws with their spacers
    for (h = holes) translate([h[0], h[1], n_pcbbk]) {
        color("gainsboro") cylinder(d = spacer_d, h = spacer_h);
        color("black") translate([0, 0, spacer_h]) cylinder(d = 5.5, h = cap_h);
    }
    // USB-C plug: straight through the side port (50 mm, as measured on one cable), or right-angle inside
    pl = side_port ? 50 : 12;
    if (plug) color("crimson", 0.7) translate([usb_left ? x0 - pl - 0.5 : x0 + pcb_l + 0.5, t_c - 6, n_pcbbk - 1.9]) cube([pl, 12, 7]);
}

// Collar for a board screw. Its hole is a pilot, not a clearance hole: it threads
// onto the screw, is run up to the head once, and stays there. It goes BEHIND the
// board, under the head - never between the board and the post.
module spacer() difference() { cylinder(d = spacer_d, h = spacer_h); translate([0, 0, -1]) cylinder(d = pilot_d, h = spacer_h + 2); }

// a hint of the clock face, for colour renders
module screen_art() FACE() translate([0, t_c, n_glass - 0.3]) {
    color("#0d1020") linear_extrude(0.2) square([aa_l, aa_w], center = true);
    color("#7d6bd8") translate([0, 0, -0.1]) linear_extrude(0.1) {
        translate([-aa_l / 2 + 2, -aa_w / 2 + 2]) square([10, aa_w - 4]);
        translate([-aa_l / 2 + 14, aa_w / 2 - 6]) square([aa_l - 16, 3]);
    }
    color("#d8d4f0") translate([6, -3, -0.1]) linear_extrude(0.1)
        text("16:07", size = 11, halign = "center", valign = "center");
}

// ---------------------------------------------------------------- output
c_body = "#e7e6e1"; c_plate = [0.12, 0.13, 0.17, 0.9]; c_base = "#3a3d44";
module assembly(gap = 0) {
    color(c_body) translate([0, 0, 2 * gap]) body();
    translate([0, -gap, gap]) { color(c_plate) plate(); board(!pretty); if (pretty) screen_art(); }
    color(c_base) translate([0, 0, -gap]) base();
}
if      (part == "body")  translate([0, 0, H]) rotate([180, 0, 0]) body();     // top on the bed
// FACE() includes a reflection, so the plate has to be mirrored to come out of the
// printer the same hand as in the assembly (USB end on the viewer's left).
else if (part == "plate") mirror([1, 0, 0]) plate_local();                     // face on the bed
else if (part == "base")  translate([0, 0, base_t]) base();
else if (part == "plate_test") mirror([1, 0, 0]) intersection() {                                // window + posts only: a quick fit test
    plate_local();
    translate([min(bx(0), bx(pcb_l)) - 1, t_c - pcb_w / 2 - 1, -1]) cube([pcb_l + 2, pcb_w + 2, 20]);
}
else if (part == "spacers") for (i = [0:3]) translate([i * (spacer_d + 3), 0, 0]) spacer();
else if (part == "exploded") assembly(34);
else if (part == "section") difference() { assembly(); translate([8, -50, -50]) cube([200, 300, 300]); }
else if (part == "chk_plate_board") intersection() { plate(); board(false); }
else if (part == "chk_body_plate") intersection() { body(); plate(); }
else if (part == "chk_body_board") intersection() { body(); board(); }
else if (part == "chk_base_plate") intersection() { base(); plate(); }
else if (part == "chk_base_body")  intersection() { base(); body(); }
else if (part == "chk_base_board") intersection() { base(); board(); }
else assembly();

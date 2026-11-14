part = "clip";

$fn = 64;

thick = 7;
chamfer = 0.6;
fillet = 1.2;

prong_len = 50;
head_len = 10;
inner_w = 4.0;
outer_w = 5.5;
slot = 0.7;
mouth = 2.4;
mouth_len = 8;
wave_amp = 0.8;
wave_pitch = 8;
relief_d = 2.6;

tube_len = 40;
tube_wall = 2.8;
floor_h = 1.2;
vent_d = 2.6;

refills = [
  ["clip", [5.6, 2.8]],
  ["clip_wide", [9.0, 5.6]],
];
bore = [for (r = refills) if (r[0] == part) r[1]][0];
tube_d = bore[0] + 2 * tube_wall;
tube_x = -head_len / 2 + 1;
tube_y = slot / 2 + wave_amp + outer_w + tube_d / 2 - 2.5;

assert(!is_undef(bore), "unknown part");
assert(tube_wall > 2 * fillet, "tube wall too thin for its fillet");
assert(inner_w > 2 * fillet, "inner prong too thin for its fillet");
assert(mouth < 3 && relief_d < 3 && vent_d < 3, "an empty opening between 3 and 12 mm below the edge rounds can trap a toe");
assert(bore[1] > vent_d, "bore end must be wider than the vent");

function wave(x) = x <= 0 ? 0 : wave_amp * sin(360 * x / wave_pitch) * min(1, x / wave_pitch);
function gap(x) = slot + max(0, x - (prong_len - mouth_len)) / mouth_len * (mouth - slot);
xs = [for (i = [0 : 0.5 : prong_len]) i];

module inner2d() {
  polygon(concat(
    [for (x = xs) [x, wave(x) - gap(x) / 2]],
    [for (i = [len(xs) - 1 : -1 : 0]) [xs[i], wave(xs[i]) - gap(xs[i]) / 2 - inner_w]]
  ));
}

module outer2d() {
  polygon(concat(
    [for (x = xs) [x, wave(x) + gap(x) / 2]],
    [[prong_len, slot / 2 + wave_amp + outer_w], [0, slot / 2 + wave_amp + outer_w]]
  ));
}

module clip2d() {
  offset(r = 1) offset(delta = -1) union() {
    inner2d();
    outer2d();
    translate([-head_len, -slot / 2 - inner_w - wave_amp]) square([head_len + 0.5, inner_w + slot + outer_w + 2 * wave_amp]);
    hull() {
      translate([tube_x, tube_y]) circle(d = tube_d);
      translate([tube_x - tube_d / 2, slot / 2 + wave_amp]) square([tube_d, 1]);
    }
  }
}

module slab(h) {
  n = 6;
  for (i = [0 : n - 1]) {
    z = i * chamfer / n;
    translate([0, 0, z]) linear_extrude(chamfer / n + 0.01) offset(delta = -(chamfer - z)) children();
  }
  translate([0, 0, chamfer]) linear_extrude(h - chamfer - fillet + 0.01) children();
  for (i = [1 : n]) {
    z = i * fillet / n;
    translate([0, 0, h - fillet + z - fillet / n]) linear_extrude(fillet / n) offset(delta = -(fillet - sqrt(fillet * fillet - z * z))) children();
  }
}

module tube() {
  r = tube_d / 2;
  rf = fillet;
  translate([tube_x, tube_y]) rotate_extrude() polygon(concat(
    [[0, 0], [r - chamfer, 0], [r, chamfer]],
    [for (a = [0 : 15 : 90]) [r - rf + rf * cos(a), tube_len - rf + rf * sin(a)]],
    [for (a = [90 : 15 : 180]) [bore[0] / 2 + rf + rf * cos(a), tube_len - rf + rf * sin(a)]],
    [[0, tube_len - rf]]
  ));
}

module clip() {
  difference() {
    union() {
      slab(thick) clip2d();
      tube();
    }
    translate([tube_x, tube_y, floor_h]) cylinder(d1 = bore[1], d2 = bore[0], h = tube_len - floor_h + 0.01);
    translate([tube_x, tube_y, -1]) cylinder(d = vent_d, h = floor_h + 2);
    translate([0, wave(0), -1]) cylinder(d = relief_d, h = thick + 2);
  }
}

echo(tube = [tube_x, tube_y], bore = bore, floor_h = floor_h, tube_len = tube_len);
clip();

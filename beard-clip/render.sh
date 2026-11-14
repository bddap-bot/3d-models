#!/usr/bin/env nix-shell
#!nix-shell ../shell.nix -i bash
set -euo pipefail

dir=$(cd "$(dirname "$0")" && pwd)
scratch=$(mktemp -d "${TMPDIR:-/tmp}/beard-clip.XXXXXX")
trap 'rm -rf "$scratch"' EXIT

openscad -o "$scratch/clip.csg" "$dir/beard-clip.scad" 2> "$scratch/clip.echo"
eval "$(sed -n 's/^ECHO: tube = \(.*\), bore = \(.*\), floor_h = \(.*\), tube_len = \(.*\)$/tube="\1" bore="\2" floor_h=\3 tube_len=\4/p' "$scratch/clip.echo")"
straw=4

cat > "$scratch/worn.scad" <<SCAD
\$fn = 48;
module clip() color([0.86, 0.80, 0.62]) import("$dir/out/clip.stl");
module face() scale([95, 60, 90]) sphere(1, \$fn = 192);
color([0.93, 0.76, 0.64]) {
  face();
  translate([-35, 0, -190]) cylinder(r = 36, h = 140);
}
color([0.33, 0.20, 0.10]) for (t = [-200 : 5 : 20], z = [-80 : 5 : -15]) {
  k = sqrt(max(0, 1 - pow(z / 90, 2)));
  p = [95 * k * cos(t), 60 * k * sin(t), z];
  d = [cos(t), sin(t), 0];
  if (!(t > -112 && t < -80 && z > -66 && z < -32)) hull() {
    translate(p) sphere(0.7, \$fn = 6);
    translate(p + 22 * d + [0, 0, -34]) sphere(0.7, \$fn = 6);
  }
}
translate([-18, -58, -46]) rotate([180, 0, 0]) {
  clip();
  color([0.85, 0.15, 0.15]) translate(concat($tube, [$floor_h + ($straw - $bore[1]) / ($bore[0] - $bore[1]) * ($tube_len - $floor_h)])) difference() {
    cylinder(d = $straw, h = 100);
    translate([0, 0, -1]) cylinder(d = $straw - 0.8, h = 102);
  }
}
SCAD

cat > "$scratch/scale.scad" <<SCAD
color([0.86, 0.80, 0.62]) import("$dir/out/clip.stl");
color([0.1, 0.1, 0.1]) translate([-10, -22, 0]) {
  cube([50, 2, 0.5]);
  for (i = [0 : 5]) translate([i * 10 - 0.3, -2, 0]) cube([0.6, 4, 0.5]);
  translate([0, -10, 0]) linear_extrude(0.5) text("0", size = 4, halign = "center");
  translate([50, -10, 0]) linear_extrude(0.5) text("50 mm", size = 4, halign = "center");
}
SCAD

xvfb-run -a openscad -q --imgsize=1400,1050 --projection=p --colorscheme=Tomorrow --camera=210,-380,-160,10,-40,-60 -o "$dir/worn.png" "$scratch/worn.scad"
xvfb-run -a openscad -q --imgsize=1400,1050 --projection=o --colorscheme=Tomorrow --viewall --autocenter --camera=0,0,0,0,0,0,300 -o "$dir/scale.png" "$scratch/scale.scad"

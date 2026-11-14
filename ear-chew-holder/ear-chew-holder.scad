part = "holder";
side = "right";
ear = 1.0;
refill = [3, 5];

rod = 7;
socket_len = 30;
grip = 24;
tilt = 15;
straw = 90;
$fn = 48;

R = 13.5 * ear;
mouth_w = refill[1] - 0.2;
floor_w = refill[0] - 0.6;
tall = refill[1] + 1.4;
body = max(16, tall + 9.6);
function lift(d) = d / 2 * sin(45);
bore_z = (lift(body) + body / 2) / 2;

assert(side == "left" || side == "right");
assert(floor_w >= 2, "refill too thin to grip");
assert(bore_z - tall / 2 >= 3, "socket wall under 3 mm");

function arc(a0, a1, step = 10) = [for (a = [a0 : step : a1]) R * [cos(a), sin(a)]];
descender = [for (p = [[0, -10], [1, -18], [3, -26], [4, -32]]) [-R + p[0], p[1] * ear]];
heel = descender[len(descender) - 1];
socket_top = heel + [-3, -14 * ear];
axis = [-sin(tilt), -cos(tilt)];
socket_end = socket_top + axis * socket_len;
spine = concat(arc(30, 180), descender);

module ball(p, d = rod) translate([p[0], p[1], lift(d)]) sphere(d = d);

module chain(points) for (i = [0 : len(points) - 2]) hull() { ball(points[i]); ball(points[i + 1]); }

module into_socket() translate([socket_end[0], socket_end[1], bore_z]) rotate([0, 0, atan2(-axis[1], -axis[0])]) rotate([0, 90, 0]) translate([0, 0, -body / 2]) children();

module oval(w) scale([tall, w]) circle(d = 1, $fn = 48);

module holder_right() difference() {
    union() {
        chain(spine);
        ball(spine[0], rod + 1);
        hull() { ball(heel); ball(socket_top, body); }
        hull() { ball(socket_top, body); ball(socket_end, body); }
    }
    into_socket() {
        translate([0, 0, -body]) linear_extrude(body) oval(mouth_w);
        linear_extrude(grip, scale = [1, floor_w / mouth_w]) oval(mouth_w);
    }
    translate([-500, -500, -1000]) cube(1000);
}

module holder() if (side == "left") mirror([1, 0, 0]) holder_right(); else holder_right();

skin = [0.87, 0.72, 0.62];
pla = [0.15, 0.55, 0.45];

module on_head() translate([74, -4, 0]) multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();

module pinna() {
    hull() {
        translate([72, -5, 4]) scale([4, 7, 4]) sphere(1, $fn = 24);
        translate([72, -4, -30]) scale([4, 5, 6]) sphere(1, $fn = 24);
    }
    translate([79, 5, -10]) rotate([0, 0, 32]) translate([0, -17, 0]) difference() {
        scale([4, 17, 31]) sphere(1, $fn = 48);
        translate([3.5, 4, -10]) scale([2.5, 9, 13]) sphere(1, $fn = 48);
    }
}

module head_proxy() color(skin) {
    scale([75, 95, 110]) sphere(1, $fn = 180);
    pinna();
    translate([0, -10, -230]) cylinder(r = 52, h = 160, $fn = 128);
    hull() {
        translate([0, -15, -215]) scale([70, 55, 30]) sphere(1, $fn = 48);
        translate([175, -15, -240]) scale([40, 50, 35]) sphere(1, $fn = 48);
    }
}

module scale_bar() color("black") translate([-30, socket_end[1] - 25, 0]) {
    cube([50, 1.2, 0.1]);
    for (x = [0 : 10 : 50]) translate([x - 0.4, 0, 0]) cube([0.8, x % 50 ? 3 : 5, 0.1]);
    translate([0, -9, 0]) linear_extrude(0.1) text("0", size = 5, halign = "center");
    translate([50, -9, 0]) linear_extrude(0.1) text("50 mm", size = 5, halign = "center");
}

if (part == "holder") holder();
if (part == "on_ear") {
    head_proxy();
    on_head() {
        color(pla) holder_right();
        color([0.95, 0.35, 0.35]) into_socket() translate([0, 0, grip / 2 - straw]) cylinder(d = refill[1] - 0.6, h = straw, $fn = 24);
    }
}
if (part == "scaled") {
    color(pla) holder();
    scale_bar();
}

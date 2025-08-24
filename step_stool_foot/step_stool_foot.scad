// A leg extension for a metal pipe step stool to prevent the legs with small surface area from
// digging into the ground when used outdoors as a garden ladder. Not the best design; should
// probably be entirely conical to prevent the base from cracking. This is still a prototype.

// as measured, but maybe just slightly loose fit
leg_inside_dia = 13.5;
// as measured
leg_outside_dia = 16.5;
// extra tolerance around the leg
leg_play = 0.2;
// this much outer tube goes up with the leg
depth_outer = 30;
// this much inner peg goes up with the leg
depth_inner = 35;
// or use much less for prototyping
base_thickness = 5;
// size of the foot part
base_diameter = 60;
// outer ring strength: 4 lines for prusaslicer settings
leg_thickness = 1.84;
// the center peg is slightly conical to help install this
peg_play_top = 0.5;
// no need to make the peg fully solid; a tube has some extra flex
peg_thickness = 1.84;
// standard hack for rendering
eps = 0.01;

module inner_peg() {
    difference() {
        cylinder(h=depth_inner,
            r1=leg_inside_dia / 2 - leg_play,
            r2=leg_inside_dia / 2 - peg_play_top,
            $fn=2*36);
        translate([0, 0, -eps])
            cylinder(h=depth_inner + 2*eps,
                r1=leg_inside_dia / 2 - leg_play - peg_thickness,
                r2=leg_inside_dia / 2 - peg_play_top - peg_thickness,
                $fn=2*36);
    }
}

module outer_ring() {
    difference() {
        cylinder(h=depth_outer,
            r=leg_outside_dia / 2 + leg_thickness,
            $fn=2*36);
        translate([0, 0, -eps])
            cylinder(h=depth_outer + 2*eps,
            r=leg_outside_dia / 2 + leg_play,
            $fn=2*36);
    }
}

module base() {
    cylinder(h=base_thickness,
        r=base_diameter / 2,
        $fn=180);
}

base();

translate([0, 0, base_thickness]) {
    outer_ring();
    inner_peg();
}

// A rectangular panel to cover a somewhat rectangular hole on a wall.
// Held in place with hooks. With any (reasonable) hook parameters,
// the hooks just gently kiss the inner edge of the hole and bend
// on irregularities (at least when printed in PETG). Remove by
// pulling on the edges with a fingernail.

// width of the cover panel, also height
w = 210;
// internal width (nominal hole size)
iw = 200;
// chamfer size
edge = 1;
// panel thickness
thickness = 1;
// depth of the hole to be patched
d = 16;
// hooks per side
n = 5;
// epsilon for rendering
eps = 0.05;
// show transparent debug hole visualizer
debughole = true;
// how strong the hook material is
hook_thickness = 2;
// how tight angle for the hooks
hook_radius = 9;
// how many mm the hook goes into wall material
hook_offset = 1;
// a stupid attempt with a stronger base for the hooks
fillet_height = 2;
// extra to hook thickness
fillet_thickness = 2;
// instead of single hooks, put many of them together
wider_hooks = false;

handle_diameter = 16;
handle_radius = 30;
handle_thickness = 2;
// need supports to print, maybe not that good after all; just an experiment.
use_handles = false;

module panel() {
    let(r = (w / 2) * sqrt(2)) {
        rotate([0, 0, 45])
            cylinder(thickness, r - edge, r, $fn=4);
    }
}

// positioned so that edge touches current position
module hook() {
    render()
    rotate([90, 0, 90]) {
        translate([-hook_radius + 2*hook_radius*(1 - cos(45)) + 0.5*hook_thickness, 0, 0]) { // align edge
            color("red") rotate([90,0,0]) translate([hook_radius, 0, -fillet_height])
                cylinder(
                    h=fillet_height,
                    r1=hook_thickness/2,
                    r2=hook_thickness/2 + fillet_thickness,
                    $fn=36);
            // base part
            rotate_extrude(angle=45, $fn=90) {
                translate([hook_radius, 0, 0]) {
                    circle(d=hook_thickness, $fn=36);
                }
            }
            // top part
            translate([2*hook_radius*cos(45), 2*hook_radius*sin(45), 0]) {
                rotate([0, 0, 90 + 45]) {
                    rotate_extrude(angle=90, $fn=90) {
                        translate([hook_radius, 0, 0]) {
                            circle(d=hook_thickness, $fn=36);
                        }
                    }
                }
            }
        }
    }
}

// an attempt at a wider hook that isn't just a pin like that.
// this is really dumb but hull() to join two hooks would not work
// the hook itself isn't convex so it would get oversimplified
module hook2() {
    let (precision=20, hook_width=20) {
        for (i=[0:precision]) {
            translate([i/precision*hook_width, 0, 0])
                hook();
        }
    }
}

module hooks() {
    let (delta = (iw - 0) / n) {
        for (i = [0:n-1]) {
            for (a = [0, 90, 180, 270]) {
                rotate([0, 0, a])
                    translate([-iw/2 + (i + 0.5)*delta, -iw/2 - hook_offset, 0])
                        if (wider_hooks) hook2();
                        else hook();
            }
        }
    }
}

module handle(whole) {
    if (use_handles) intersection() {
        translate([-w, -w, 0]) cube([2*w,2*w,2*d]);

        translate([0, 0, -handle_radius + handle_diameter / 2])
        rotate([90, 0, 0])
        rotate_extrude(angle=360, $fn=90) {
            translate([handle_radius, 0, 0]) {
                if (whole) {
                    difference() {
                        circle(d=handle_diameter, $fn=36);
                        circle(d=handle_diameter - handle_thickness, $fn=36);
                    }
                } else {
                    circle(d=handle_diameter - handle_thickness, $fn=36);
                }
            }
        }
    }
}

module handles(whole) {
    translate([0, -w/3, 0])
        handle(whole);
    translate([0, w/3, 0])
        handle(whole);
}

translate([w/2, w/2, 0]) {
    difference() {
        panel();
        translate([0, 0, -eps]) handles(false);
    }

    handles(true);

    hooks();

    if (debughole) {
        translate([-iw/2, -iw/2, thickness+eps])
            #cube([iw-eps, iw-eps, d]);
    }
}

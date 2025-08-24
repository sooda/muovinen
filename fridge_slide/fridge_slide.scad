// A slide rail to join the real door and the decorative panel door of an integrated fridge/freezer.
// You could just buy them from any appliance maintenance shop, but I wanted a small lesson with 3D
// printing. Also, the rails on that freezer door were missing, the fridge part did have them. Both
// had the slider parts installed so this is just the rail. Print in PETG for some flex.

width = 23.8;
inner_width = 13;
length = 124;
thickness = 1.4;
total_thickness = 4.4;
recess_depth = 1.4;
recess_width = 11;
// positions from one end
screw_holes = [7, 17, 35, 45];
// smallest diameter
screw_hole_w = 4;
// bigger dia in the recess
screw_hole_w2 = 8.2;
// they're oblong
screw_hole_h = 7;
// bigger dia on the main surface
screw_hole_w3 = 11;
// The real object has a recess in the center, probably a manufacturing thing. On a second thought, let's not do that to keep it simple for printing.
original_shape = false;
eps = 0.01;

module structure() {
    cube([length, width, thickness]);
    translate([0, (width - inner_width) / 2, 0])
        cube([length, inner_width, total_thickness]);
}

module recess() {
    translate([0, (width - recess_width) / 2, -eps]) {
        cube([
            screw_holes[3] + screw_holes[1] - screw_holes[0],
            recess_width,
            recess_depth + eps]);
    }
}

module screws() {
    for (s = screw_holes) {
        translate([s, width / 2, thickness - eps]) {
            hull() {
                for (t = [-1, 1]) {
                    translate([0, t * -(screw_hole_h / 2 - screw_hole_w / 2), 0]) {
                        cylinder(h=total_thickness - thickness + 2*eps,
                            r1=screw_hole_w2 / 2,
                            r2=screw_hole_w / 2,
                            $fn = 36);
                    }
                }
            }
        }
    }
}

module screws2() {
    for (s = screw_holes) {
        translate([s, width / 2, -eps]) {
            hull() {
                for (t = [-1, 1]) {
                    translate([0, t * -(screw_hole_h / 2 - screw_hole_w / 2), 0]) {
                        cylinder(h=total_thickness + 2*eps,
                            r1=screw_hole_w3 / 2,
                            r2=screw_hole_w / 2,
                            $fn = 36);
                    }
                }
            }
        }
    }
}

difference() {
    structure();
    if (original_shape) {
        recess();
        screws();
    } else {
        screws2();
    }
}

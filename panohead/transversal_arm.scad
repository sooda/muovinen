include <panohead_config.scad>
use <quickmount.scad>

//Transversal_arm:
module transversal_arm() {
	color("forestgreen") difference() {
		union() {
			difference() {
				translate([0,0,-2])
				cylinder(thickness_a+10,thickness_b/2,thickness_b/2,$fn=120);
				cylinder(thickness_a*3+10,screw_radius+clearance,screw_radius+clearance,true,$fn=30)	;
				translate([0,0,12]) cylinder(nut_radius+clearance,nut_radius+clearance,0,$fn=30);
				hull() {
					translate([0,0,8])
					cylinder(nut_h+clearance,nut_radius+clearance,nut_radius+clearance,$fn=6);
					translate([thickness_b,0,8])
					cylinder(nut_h+clearance,nut_radius+clearance,nut_radius+clearance,$fn=6);
				}
			}
			difference() {
				translate([0,-thickness_b/2,-2])
				cube([height-(thickness_a*2.2),thickness_b,10])	;
				color("olive") hull() {
					cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,
					true,$fn=30)	;
					translate([height-(thickness_a*2.2)-25-mount_offset,0,0])
					cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,
					true,$fn=30)	;
				}
				translate([height-(thickness_a*2.2)-25,0,0])
				cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,
				true,$fn=30)	;
				
			}
		}
	translate([0,-thickness_b/2-1,thickness_a/2+4]) cube([0.5,5,thickness_a*2],true);
	rotate([0,0,90]) { translate([0,-thickness_b/2-1,thickness_a+8])
	cube([0.5,5,12],true); }
	}	
}

transversal_arm();
translate([height-(thickness_a*2.2)-25,0,-9.5]) rotate([180,0,-90]) quickmount();
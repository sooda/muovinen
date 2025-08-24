include <panohead_config.scad>



//Horizontal arm:
module horizontal_arm() {
	difference() {
		union() {
			cylinder(thickness_a,outer_diameter/2+2+clearance,outer_diameter/2+2+clearance,$fn=120) ;
			difference() {
				translate([0,-thickness_b/2,0]) cube([width,thickness_b,thickness_a])	;
				translate([0,0,thickness_a*1.5-2])
				cube([400,thickness_b-6+(clearance*2),thickness_a], true)	;
				hull() {
					cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,true,$fn=30)	;
					translate([width-thickness_a,0,0])
					cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,true,$fn=30)	;
				}
			}
		}
		cylinder(thickness_a*2+10,screw_radius+clearance+0.1,screw_radius+clearance+0.1,true,$fn=30);
		translate([outer_diameter/2-8.4,outer_diameter/2-8.4,thickness_a-7]) 
		cylinder(10,6+clearance,6+clearance,$fn=60);	//level hole
		translate([0,0,3.8])
		cylinder(thickness_a,washer_radius+clearance,washer_radius+4,$fn=60);		//mounting hole
		rotate([0,0,180]) { translate([outer_diameter/2+clearance+6,0,0])
		cube([10,0.5,12], true); }
		rotate([0,0,270]) { translate([outer_diameter/2+clearance+6,0,0])
		cube([10,0.5,12], true); }
	}
}

horizontal_arm();










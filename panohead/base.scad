include <panohead_config.scad>



module base() {
	difference() {
		union() {
			translate([0,0,-5])
			cylinder(thickness_a+13,outer_diameter/2+2+clearance,outer_diameter/2+2+clearance,$fn=120) ;
			translate([0,0,tripod_nut_h+5.5]) cylinder(5,outer_diameter/2+5,outer_diameter/2,$fn=120);
			translate([0,0,tripod_nut_h+0.5])
			cylinder(5,outer_diameter/2+5,outer_diameter/2+5,$fn=120);
			translate([0,0,tripod_nut_h-4.5]) cylinder(5,outer_diameter/2,outer_diameter/2+5,$fn=120);
		}
		translate([0,0,thickness_a+8-bearing_height+clearance])
		cylinder(thickness_a,outer_diameter/2+clearance,outer_diameter/2+clearance,$fn=100) ;
		translate([0,0,-thickness_a/2])
		cylinder(thickness_a*3,screw_radius+clearance,screw_radius+clearance,$fn=30) ;
		translate([0,0,tripod_nut_h]) cylinder(tripod_nut_h,tripod_nut/2+clearance,0,$fn=30);
		translate([outer_diameter/2+tripod_nut_h,0,tripod_nut_h/2])
		rotate([0,-45,0]) { scale([0.7,1,1])
		cylinder(tripod_nut_h,tripod_nut/2+clearance,tripod_nut/2+clearance,$fn=6); }
		hull() {
			translate([-clearance-0.1,0,0])
			cylinder(tripod_nut_h,tripod_nut/2+clearance,tripod_nut/2+clearance,$fn=6);
			translate([50,0,0])
			cylinder(tripod_nut_h,tripod_nut/2+clearance,tripod_nut/2+clearance,$fn=6);
		}
		for(i=[0:9]) {
			rotate([0,0,i*360/10]) { translate([outer_diameter/2+10+clearance,0,tripod_nut_h-5])
			cylinder(15,8,8,$fn=60); }
		}
		cylinder(thickness_a,tripo_radius+clearance+0.1,tripo_radius+clearance+0.1,$fn=60,true);
		for(i = [0:35]) {
			rotate([0,0,i*360/36]) { translate([outer_diameter/2+clearance+6,0,thickness_a+8])
			cube([10,0.5,4], true); }
		}
		for(i = [0:7]) {
			rotate([0,0,i*360/8]) { translate([outer_diameter/2+clearance+6,0,thickness_a+8])
			cube([10,0.5,8], true); }
		}
		for(i = [0:3]) {
			rotate([0,0,i*360/4]) { translate([outer_diameter/2+clearance+6,0,thickness_a+8])
			cube([10,0.5,12], true); }
		}
		translate([0,0,-8]) cube([100,100,10],true); //DETERMINES 3/8" NUT FROM BASE DISTANCE
	}
}


color("orangered") rotate([0,0,-90]) { base(); }










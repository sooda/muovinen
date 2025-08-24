include <panohead_config.scad>



//Modules:


module basic_knob(h,r) {
	$fn = 120;
	difference() {
		union() {
			cylinder(0.6*h,r-4,r);
			translate([0,0,0.6*h])cylinder(0.25*h,r,r);
			translate([0,0,0.85*h])cylinder(0.15*h,r,r-2);
		}
		for(i=[0:3]) {
			rotate([0,0,i*360/3]) { translate([1.4*r,0,-1]) cylinder(2*h,r,r); }
		}
	}
}

module knob(h,r) {
	difference() {
		basic_knob(h,r);
		translate([0,0,h-5]) cylinder(h,nut_radius,nut_radius,$fn=6);
		translate([0,0,-1])
		cylinder(h+2,screw_radius+clearance+0.18,screw_radius+clearance+0.18,$fn=30);
	}
}



//Assembles:


knob(12,15);








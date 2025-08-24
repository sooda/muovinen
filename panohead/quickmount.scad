include <panohead_config.scad>

// 3.6 depth original hole
plate_size = 36;
mount_clearance = 0.3;
mounting_screw_diameter = 6.31;
mounting_screw_head_diameter = nut_1_4; // 10.9;




h1_screwhead=4.2;
h1=plate_size/5; // /5=7.2
msr=mounting_screw_diameter/2;
mshr=mounting_screw_head_diameter/2;


//Modules:

module mounting_screw_hole() {
	color("silver") union() {
		cylinder(h1*2,msr+mount_clearance,msr+mount_clearance,$fn=30);
		translate([0,0,0.5*h1]) cylinder(1,mshr+mount_clearance,mshr+mount_clearance,$fn=60);
		translate([0,0,-0.01]) cylinder(h1_screwhead+0.02,mshr-0.1,mshr+mount_clearance,$fn=6);
	}
}


module plate() {
	color("powderblue") rotate([0,0,45]) intersection() {
		difference() {
			intersection() {
				scale([1.2,1.2,1]) rotate([0,0,45])
				cylinder(h1,sqrt(2)*plate_size/2+h1,sqrt(2)*plate_size/2,$fn=4);
				translate([0,0,h1/2]) scale([1.2,1.2,1]) cube([plate_size+h1,plate_size+h1,h1],true);
			}
			mounting_screw_hole();
			intersection() {
				rotate([0,0,45]) cube([plate_size+2,plate_size+2,2],true);
				scale([1.26,1.26,1]) cube([plate_size+1,plate_size+1,2],true);
			}
		}
		cylinder(h1,sqrt(2)*plate_size/2+h1,sqrt(2)*plate_size/2,$fn=4);
		translate([0,0,h1/2]) rotate([0,0,45]) cube([plate_size+h1,plate_size+h1,h1],true);
	}
}

module socket() {
	union() {
		difference() {
			translate([0,0,-1.01]) cube([plate_size+h1*2,plate_size+h1*2,h1*2+2],true);
			hull() {
				rotate([0,0,45]) {
				cylinder(h1,sqrt(2)*plate_size/2+h1+mount_clearance,sqrt(2)*plate_size/2+mount_clearance,$fn=4); }
				translate([0,-sqrt(2)*h1/2,h1]) rotate([0,0,45]) {
				cylinder(h1,sqrt(2)*plate_size/2+h1+mount_clearance,sqrt(2)*plate_size/2+mount_clearance,$fn=4); }
				translate([0,-plate_size/2,0]) rotate([0,0,45]) {
				cylinder(h1,sqrt(2)*plate_size/2+h1+mount_clearance,sqrt(2)*plate_size/2+mount_clearance,$fn=4); }
				translate([0,-plate_size/2+sqrt(2)*h1/2,h1]) rotate([0,0,45]) {
				cylinder(h1,sqrt(2)*plate_size/2+h1+mount_clearance,sqrt(2)*plate_size/2+mount_clearance,$fn=4); }
			}
			translate([0,0,-10-h1-0.01]) cube([thickness_b+clearance*2.1,100,20],true);
		}
		translate([(plate_size+h1)/2+mount_clearance,-(plate_size+h1*2)/2,-1.01])
		cube([h1/3,plate_size+h1*2,h1+1]);
		translate([-(plate_size+h1)/2-h1/3-mount_clearance,-(plate_size+h1*2)/2,-1.01])
		cube([h1/3,plate_size+h1*2,h1+1]);
		difference() {
			translate([0,0,-h1-0.01]) hull() {
				cylinder(h1,(plate_size+h1*2)/2,(plate_size+h1*2)/2,$fn=60);
				translate([0,-plate_size/2-sqrt(2)*h1-3+0.1,0])
				cylinder(h1,(sqrt(2)*h1)/2+3,(sqrt(2)*h1)/2+3,$fn=60);
			}
			translate([0,-plate_size/2-sqrt(2)*h1-3+0.1,0])
			cylinder(plate_size/2,2.93/2+0.35,2.93/2+0.35,true,$fn=30);
			translate([0,-plate_size/2-sqrt(2)*h1-3+0.1,-1]) difference() {
				cylinder(h1,(sqrt(2)*h1)/2+1.8,(sqrt(2)*h1)/2+1.8,$fn=60);
				cylinder(22,2.93/2+2+mount_clearance,2.93/2+2+mount_clearance,true,$fn=30);
				translate([0,0,-h1-3]) cube([1,10,10]);
			}
			translate([0,-plate_size/2-sqrt(2)*h1-3+0.1,-h1-0.92])
			cylinder(4,6.08/2+0.35,6.08/2+0.35,$fn=6);
		}
		translate([0,-(plate_size+h1*2)/2-3,-h1]) cube([1,10,h1]);
	}
}

module cam() {
	difference() {
		union() {
			hull() {
				cylinder(h1,(sqrt(2)*h1)/2+3,(sqrt(2)*h1)/2+3,$fn=60);
				translate([0,(sqrt(2)*h1)/2,h1])
				cylinder(0.01,(sqrt(2)*h1)/2+3,(sqrt(2)*h1)/2+3,$fn=60);
			}
			hull() {
				cylinder(h1,(sqrt(2)*h1)/2+3,(sqrt(2)*h1)/2+3,$fn=60);
				translate([-plate_size/2-h1,2,h1-1]) cylinder(1,3,3,$fn=60);
			}
			translate([-plate_size/2-h1,-0.9,0])
			cylinder(h1,(sqrt(2)*h1)/2+1,(sqrt(2)*h1)/2+1,$fn=60);
		}
		cylinder(h1,2.93/2,2.93/2+1,$fn=30);
		translate([0,0,h1-2.9])
		cylinder(3,5.39/2+0.35,5.39/2+0.6,$fn=6);
		translate([0,0,-h1+2.8]) difference() {
			cylinder(h1,(sqrt(2)*h1)/2+1.8,(sqrt(2)*h1)/2+1.8,$fn=60);
			cylinder(22,2.93/2+2+mount_clearance,2.93/2+2+mount_clearance,true,$fn=30);
			translate([0,0,h1-1]) cube([1,10,10]);
		}
	}
}



module quickmount() {
plate();/*
difference() {
	socket();
	cylinder(h1*4,msr+mount_clearance,msr+mount_clearance,true,$fn=30);
	translate([0,mount_offset,-4.7]) {
		cylinder(h1*4,screw_radius+clearance,screw_radius+clearance,true,$fn=30);
		cylinder(10,head_radius+clearance+0.15,head_radius+clearance+0.15,$fn=6);
	}
	translate([plate_size/2,0,-2*h1-1]) cube([2*h1+1,0.5,2*h1],true); //Distance mark
}
translate([0,-plate_size/2-sqrt(2)*h1-3+0.1,0]) cam();*/
}

quickmount();












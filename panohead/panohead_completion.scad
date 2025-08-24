include <panohead_config.scad>
use <base.scad>
use <horizontal_arm.scad>
use <vertical_arm.scad>
use <transversal_arm.scad>
use <knob.scad>
use <quickmount.scad>



//Modules:












//Mounting plate:
module plate() {
	difference() {
		translate([height-(thickness_a*2)-24,0,-1.5]) cube([40,50,7], true);
		translate([0,0,thickness_a/2-clearance])
		cube([400,thickness_b+clearance*2,thickness_a],true)	;
		translate([height-(thickness_a*2)-24,0,0])
		cylinder(thickness_a*2+10,screw_radius+clearance,screw_radius+clearance,true,$fn=30)	;
	}
}



//Assemblies:

color("brown") 	horizontal_arm();
vertical_arm();
color("darkseagreen")translate([0,0,-thickness_a-8-clearance]) base();

//translate([width-(thickness_a*2)-clearance,0,height]) rotate([0,90,0]) { transversal_arm(); }
translate([width-(thickness_a*2)-8-clearance,0,height]) rotate([-90,0,-90]) { transversal_arm();  translate([height-thickness_a*3-14,0,-7]) rotate([180,0,-90]) quickmount();}

//transversal_arm();






color("azure") {
	translate([width-thickness_a,0,-clearance]) rotate([180,0,0]) { knob(12,15); }
	translate([width+clearance,0,height]) rotate([0,90,0]) { knob(18,21); }
	translate([width-thickness_a*2,-height+thickness_a*4+mount_offset,height])
	rotate([0,90,0]) { knob(13,16); }
}


















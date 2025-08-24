include <panohead_config.scad>

//Vertical arm:
module vertical_arm() {
	color("cadetblue") difference() {
		union() {
			translate([width-thickness_a,-thickness_b/2,thickness_a+clearance])
			cube([thickness_a,thickness_b,height-thickness_a-clearance]);
			translate([width-thickness_a,0,1.5*thickness_a+2+clearance])
			cube([2*thickness_a,thickness_b,thickness_a+4],true);
			translate([width-2*thickness_a,-thickness_b/2+3+clearance/2,thickness_a-2+clearance+0.2])
			cube([2*thickness_a,thickness_b-6-clearance,3]);
			translate([width,0,height]) rotate([0,-90,0]) {
			cylinder(thickness_a,thickness_b/2,thickness_b/2,$fn=120); }
		}
		translate([width-(2*thickness_a),0,2*thickness_a+4+clearance]) rotate([0,45,0]) { 
		cube([sqrt(2)*thickness_a,thickness_b+2,sqrt(2)*thickness_a],true)	;}
		difference() {
			translate([width/2+1,0,height*0.5+thickness_a+4+clearance])
			cube([width,thickness_b/2,height],true);
			translate([width,0,height]) rotate([0,-90,0]) {
			cylinder(thickness_a,thickness_b/2,thickness_b/2,$fn=120); }
		}
		translate([0,0,height]) rotate([0,90,0]) {
		cylinder(width+1,screw_radius+clearance+0.1,screw_radius+clearance+0.1,$fn=30); }
		translate([width-thickness_a,0,thickness_a])
		cylinder(6,nut_radius+clearance,nut_radius+clearance,$fn=6);
		translate([width-thickness_a,0,-1])
		cylinder(thickness_a+8,screw_radius+clearance,screw_radius+clearance,$fn=30);
		translate([width-thickness_a,0,height+thickness_b/2+3]) cube([thickness_a,0.5,10],true);
	}
}

rotate([0,0,0]) { vertical_arm(); }
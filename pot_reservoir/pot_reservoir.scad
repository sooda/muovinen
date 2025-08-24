// A simple bowl to act as a reservoir for some water in a garden pot that has non-elevated drain
// holes on the bottom. If the soil is too dry, any added water would just exit immediately. With
// this bowl inside over the holes, the soil can slowly absorb added water. Holds ~5-6 dl of water
// when filled with LECA pebbles. Add a layer of pebbles also in the bottom of the pot to allow
// overflow to still drain out.

height = 35;
base_diameter = 180;
top_diameter = 195;
// prusaslicer: 1.84 for 4 lines, 0.95 for 2 lines (0.4 nozzle, 0.25 layers)
edge_thickness = 1.84;
// 0 to skip it for a test fit
// four layers feels pretty fragile but seems to hold up initially
// now first layer 0.2 then rest 0.25
bottom_thickness = 0.2 + 4*0.25;

difference() {
    cylinder(h=height,
        r1=base_diameter / 2,
        r2=top_diameter / 2,
        $fa=1);
    translate([0, 0, bottom_thickness])
        cylinder(h=height,
        r1=base_diameter / 2 - edge_thickness,
        r2=top_diameter / 2 - edge_thickness,
        $fa=1);
}

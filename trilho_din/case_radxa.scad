
difference() {
    union() {
        % import("RasPi_4_DIN_Bottom_v2.stl");
        translate([0,0,1.25]) import("RasPi_4_DIN_Top_v2.stl");
    }
    # translate([55,7,0.25]) cube([10,7,21]);
}
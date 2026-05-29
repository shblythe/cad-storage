base_diameter = 25;
base_thickness = 2;
total_height_increase = 8;
top_bracket_length = 10;
jaw_opening = 8;
jaw_thickness = 2;
jaw_height = 10;
jaw_length = 10;
jaw_lip_thickness = jaw_thickness/3;
jaw_lip_top_gap = 1;

union () {
    cylinder(base_thickness, d = base_diameter);
    translate ([0, 0, base_thickness]) {
        cylinder(
            total_height_increase-base_thickness,
            d1 = base_diameter,
            d2 = top_bracket_length
        );
    };
    translate([-jaw_opening/2-jaw_thickness, -jaw_length/2, 0]) {
        cube([jaw_thickness, jaw_length, jaw_height + total_height_increase]);
    };
    translate([-jaw_opening/2, 0, 0])
        cylinder(
            jaw_height + total_height_increase - jaw_lip_top_gap,
            d = jaw_lip_thickness);
    translate([jaw_opening/2, -jaw_length/2, 0])
        cube([jaw_thickness, jaw_length, jaw_height + total_height_increase]);
    translate([jaw_opening/2, 0, 0])
        rotate([0,0,180])
            cylinder(
                jaw_height + total_height_increase - jaw_lip_top_gap,
                d = jaw_lip_thickness);
};
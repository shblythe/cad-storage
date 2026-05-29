hole_length = 149.5;
hole_width = 18.5;
overhang_length = 10;
overhang_width = 2;
thickness = 2.5;
lip_thickness = 2;
lip_width = 4;

union() {
    cube([hole_length + overhang_length*2, hole_width + overhang_width*2, thickness]);
    translate([overhang_length, 0, 0]) {
        translate([0, overhang_width, 0])
            cube([hole_length, lip_width, thickness + lip_thickness]);
        translate([0, overhang_width + hole_width - lip_width, 0])
            cube([hole_length, lip_width, thickness + lip_thickness]);
    }
}
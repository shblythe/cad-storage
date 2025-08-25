thickness = 2;
remotes_depth = 25;
remotes_width = 95;
height = 100;

difference() {
    cube([
        remotes_width + thickness*2,
        remotes_depth + thickness*2,
        height]);
    translate([thickness, thickness, thickness])
        cube([remotes_width, remotes_depth, height]);
}

bracket_width = 120;
bracket_height = 15;
bracket_hole_pitch = 75;
bracket_hole_diameter = 5;

translate([-bracket_width, 0, 0])
    difference() {
        union() {
            cube([remotes_width + thickness*2 + bracket_width, thickness, bracket_height]);
            translate([0, thickness, 0])
                rotate(90, [1,0,0])
                    linear_extrude(height=thickness)
                        polygon([
                            [bracket_width+thickness,bracket_height-thickness],
                            [bracket_width+thickness,height/2],
                            [bracket_width/2,bracket_height-thickness],
                        ]);
        }
        translate([bracket_width/2, 0, bracket_height/2])
        {
            translate([-bracket_hole_pitch/2, thickness*3/2, 0])
                rotate(90, [1,0,0])
                    cylinder(h=thickness*2, d=bracket_hole_diameter);
            translate([bracket_hole_pitch/2, thickness*3/2, 0])
                rotate(90, [1,0,0])
                    cylinder(h=thickness*2, d=bracket_hole_diameter);
        }
    }
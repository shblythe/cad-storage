// Based on:
// https://www.printables.com/model/797174-creality-k1-tool-holder-side-mount-inc-slots-for-c

// I've rotated and enlarged the slot for the scraper.

difference() {
    union() {
        translate([0,13.27,0])
            import("K1_Tool_Holder_Remixed.stl");
        translate([7,0,0])
            cube([3,24.89,29]);
    }
    translate([5,-5,12])
        cube([40,35,3]);
}
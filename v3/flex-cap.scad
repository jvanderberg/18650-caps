// 18650 removable storage cover, mm. Print flat face down.
// Grip is the relaxed inside diameter near the tips only.
grip = 17.75;
test_set = false;
body_id = 18.9;
wall = 0.92;
fingers = 6;
slot_width = 1.2;
$fn = 144;

module cap(d) {
    r = body_id/2;
    t = d/2;
    o = r+wall;
    assert(d <= body_id && d >= body_id-1.31);
    difference() {
        rotate_extrude() polygon([
            [0,0],[o-0.25,0],[o+0.35,0.6],[o+0.35,2.0],
            [o,2.35],[o,3.15],[o+0.35,3.5],[o+0.35,5.5],[o,5.85],
            [o,14.85],[o-0.15,15],
            // Flared mouth, short grip land, gradual inner ramp.
            [t+0.7,15],[t+0.07,14.35],[t,14.15],[t,13.55],
            [t+0.04,13.35],[r,12.1],[r,4.25],[r-0.25,4],
            [7.3,4],[7,3.7],[7,1.6],[0,1.6]
        ]);
        // Rounded slot roots leave a continuous band around the terminal.
        for (i=[0:fingers-1]) rotate([0,0,360*i/fingers])
            translate([r-1.5,0,6.8]) {
                rotate([0,90,0]) cylinder(d=slot_width,h=4,$fn=40);
                translate([0,-slot_width/2,0]) cube([4,slot_width,9]);
            }
        for (a=[0,90]) rotate([0,0,a])
            translate([-5,-1,-0.1]) cube([10,2,0.5]);
    }
}
if (test_set) {
    for (i=[0:2]) translate([25*i,0,0]) difference() {
        cap(17.6+0.15*i);
        // Recessed dash opposite dots identifies V3.
        translate([-1.8,-7.6,-0.1]) cube([3.6,1.2,0.5]);
        for (j=[0:i]) translate([(j-i/2)*2.5,7,-0.1])
            cylinder(d=1.5,h=0.5,$fn=32);
    }
} else cap(grip);

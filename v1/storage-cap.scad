// Removable 18650 storage cover, millimetres. Print opening up.
// Bore is the straight inside diameter, including any desired clearance.
bore = 18.7;
wall = 1.2;
face = 1.6;
depth = 10;
relief = 2.4; // pocket above positive terminal, 14 mm across
$fn = 144;

module cover(d) {
    r = d/2;
    outer = r + wall;
    h = face + relief + depth;
    assert(r > 8 && wall >= 1.1 && face >= 1.4 && depth >= 6);
    difference() {
        rotate_extrude() polygon([
            [0,0],[outer-0.6,0],[outer,0.6],
            [outer,2.0],[outer-0.3,2.3],[outer-0.3,3.1],
            [outer,3.4],[outer,h-0.25],[outer-0.25,h],
            [r+0.55,h],[r,h-0.55],[r,face+relief+0.25],
            [r-0.25,face+relief],[7.3,face+relief],
            [7,face+relief-0.3],[7,face],[0,face]
        ]);
        // Recessed polarity mark. Short bridges across each stroke.
        for (a=[0,90]) rotate([0,0,a])
            translate([-5,-1,-0.1]) cube([10,2,0.5]);
    }
}
test_set = false;
if (test_set) {
    for (i = [0:2]) translate([25*i,0,0]) difference() {
        cover(18.5+0.2*i);
        for (j = [0:i]) translate([(j-i/2)*2.5,7,-0.1])
            cylinder(d=1.5,h=0.5,$fn=32);
    }
} else cover(bore);

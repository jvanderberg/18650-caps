// Ten V3 production caps, opening up. Spacing in mm.
pitch = 27;
for (x = [-2:2], y = [-0.5,0.5])
    translate([x*pitch,y*pitch,0]) import("flex-17.6.stl");

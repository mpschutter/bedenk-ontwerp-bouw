// Project 00 - onderdeel passingsproef
// Gaten 5,0 / 5,2 / 5,4 / 5,6 mm en een pen van 5,0 mm. Noteer welk gat schuift en welk klemt.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

union() {
  difference() {
    difference() {
      difference() {
        difference() {
          union() {
            union() {
              union() {
                union() {
                  union() {
                    translate([2, 2, 0])
                      cylinder(h=4, d=4, $fn=64);
                    translate([68, 2, 0])
                      cylinder(h=4, d=4, $fn=64);
                  }
                  translate([68, 16, 0])
                    cylinder(h=4, d=4, $fn=64);
                }
                translate([2, 16, 0])
                  cylinder(h=4, d=4, $fn=64);
              }
              translate([2, 0, 0])
                cube([66, 18, 4]);
            }
            translate([0, 2, 0])
              cube([70, 14, 4]);
          }
          translate([10, 9, -1])
            cylinder(h=6, d=5, $fn=64);
        }
        translate([24, 9, -1])
          cylinder(h=6, d=5.2, $fn=64);
      }
      translate([38, 9, -1])
        cylinder(h=6, d=5.4, $fn=64);
    }
    translate([52, 9, -1])
      cylinder(h=6, d=5.6, $fn=64);
  }
  translate([76, 9, 0])
    union() {
      cylinder(h=12, d=5, $fn=64);
      cylinder(h=2, d=9, $fn=64);
    }
}

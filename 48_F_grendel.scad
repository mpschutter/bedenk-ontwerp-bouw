// Project 48 - onderdeel F_grendel
// PETG. Gaatjes voor de servohoorn; meet je hoorn.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

union() {
  difference() {
    difference() {
      difference() {
        union() {
          union() {
            union() {
              union() {
                union() {
                  translate([2, 2, 0])
                    cylinder(h=8, d=4, $fn=64);
                  translate([38, 2, 0])
                    cylinder(h=8, d=4, $fn=64);
                }
                translate([38, 10, 0])
                  cylinder(h=8, d=4, $fn=64);
              }
              translate([2, 10, 0])
                cylinder(h=8, d=4, $fn=64);
            }
            translate([2, 0, 0])
              cube([36, 12, 8]);
          }
          translate([0, 2, 0])
            cube([40, 8, 8]);
        }
        translate([8, 6, -1])
          cylinder(h=10, d=2, $fn=64);
      }
      translate([14, 6, -1])
        cylinder(h=10, d=2, $fn=64);
    }
    translate([30, 2, -1])
      cube([12, 8, 10]);
  }
  translate([31, 2, 0])
    cube([10, 8, 4]);
}

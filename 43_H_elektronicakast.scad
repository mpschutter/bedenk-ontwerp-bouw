// Project 43 - onderdeel H_elektronicakast
// PETG. Afstandhouders voor de Uno; meet USB-positie.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      difference() {
        union() {
          union() {
            union() {
              union() {
                union() {
                  translate([3, 3, 0])
                    cylinder(h=40, d=6, $fn=64);
                  translate([97, 3, 0])
                    cylinder(h=40, d=6, $fn=64);
                }
                translate([97, 57, 0])
                  cylinder(h=40, d=6, $fn=64);
              }
              translate([3, 57, 0])
                cylinder(h=40, d=6, $fn=64);
            }
            translate([3, 0, 0])
              cube([94, 60, 40]);
          }
          translate([0, 3, 0])
            cube([100, 54, 40]);
        }
        translate([2.5, 2.5, 2.5])
          union() {
            union() {
              union() {
                union() {
                  union() {
                    translate([0.5, 0.5, 0])
                      cylinder(h=40, d=1, $fn=64);
                    translate([94.5, 0.5, 0])
                      cylinder(h=40, d=1, $fn=64);
                  }
                  translate([94.5, 54.5, 0])
                    cylinder(h=40, d=1, $fn=64);
                }
                translate([0.5, 54.5, 0])
                  cylinder(h=40, d=1, $fn=64);
              }
              translate([0.5, 0, 0])
                cube([94, 55, 40]);
            }
            translate([0, 0.5, 0])
              cube([95, 54, 40]);
          }
      }
      difference() {
        difference() {
          difference() {
            difference() {
              union() {
                union() {
                  union() {
                    translate([32, 5.5, 2.5])
                      cylinder(h=6, d=6.5, $fn=64);
                    translate([33.3, 53.7, 2.5])
                      cylinder(h=6, d=6.5, $fn=64);
                  }
                  translate([84.1, 10.6, 2.5])
                    cylinder(h=6, d=6.5, $fn=64);
                }
                translate([84.1, 38.5, 2.5])
                  cylinder(h=6, d=6.5, $fn=64);
              }
              translate([32, 5.5, 2.5])
                cylinder(h=8, d=2.8, $fn=64);
            }
            translate([33.3, 53.7, 2.5])
              cylinder(h=8, d=2.8, $fn=64);
          }
          translate([84.1, 10.6, 2.5])
            cylinder(h=8, d=2.8, $fn=64);
        }
        translate([84.1, 38.5, 2.5])
          cylinder(h=8, d=2.8, $fn=64);
      }
    }
    translate([-1, 13, 9.1])
      cube([14, 6, 12]);
  }
  translate([94, 30, 20])
    rotate([0, 90, 0])
      cylinder(h=10, d=8, $fn=64);
}

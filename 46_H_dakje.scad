// Project 46 - onderdeel H_dakje
// PETG wit. Past op de toren.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  union() {
    union() {
      union() {
        union() {
          union() {
            union() {
              translate([3, 3, 0])
                cylinder(h=4, d=6, $fn=64);
              translate([35, 3, 0])
                cylinder(h=4, d=6, $fn=64);
            }
            translate([35, 35, 0])
              cylinder(h=4, d=6, $fn=64);
          }
          translate([3, 35, 0])
            cylinder(h=4, d=6, $fn=64);
        }
        translate([3, 0, 0])
          cube([32, 38, 4]);
      }
      translate([0, 3, 0])
        cube([38, 32, 4]);
    }
    translate([4.2, 4.2, -3])
      union() {
        union() {
          union() {
            union() {
              union() {
                translate([1, 1, 0])
                  cylinder(h=3, d=2, $fn=64);
                translate([28.6, 1, 0])
                  cylinder(h=3, d=2, $fn=64);
              }
              translate([28.6, 28.6, 0])
                cylinder(h=3, d=2, $fn=64);
            }
            translate([1, 28.6, 0])
              cylinder(h=3, d=2, $fn=64);
          }
          translate([1, 0, 0])
            cube([27.6, 29.6, 3]);
        }
        translate([0, 1, 0])
          cube([29.6, 27.6, 3]);
      }
  }
  translate([6.2, 6.2, -3.5])
    union() {
      union() {
        union() {
          union() {
            union() {
              translate([1, 1, 0])
                cylinder(h=4, d=2, $fn=64);
              translate([24.6, 1, 0])
                cylinder(h=4, d=2, $fn=64);
            }
            translate([24.6, 24.6, 0])
              cylinder(h=4, d=2, $fn=64);
          }
          translate([1, 24.6, 0])
            cylinder(h=4, d=2, $fn=64);
        }
        translate([1, 0, 0])
          cube([23.6, 25.6, 4]);
      }
      translate([0, 1, 0])
        cube([25.6, 23.6, 4]);
    }
}

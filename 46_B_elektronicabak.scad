// Project 46 - onderdeel B_elektronicabak
// PETG. Kabelgat Ø6 op 11 mm hoogte.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    difference() {
      union() {
        union() {
          union() {
            union() {
              union() {
                translate([3, 3, 0])
                  cylinder(h=28, d=6, $fn=64);
                translate([67, 3, 0])
                  cylinder(h=28, d=6, $fn=64);
              }
              translate([67, 47, 0])
                cylinder(h=28, d=6, $fn=64);
            }
            translate([3, 47, 0])
              cylinder(h=28, d=6, $fn=64);
          }
          translate([3, 0, 0])
            cube([64, 50, 28]);
        }
        translate([0, 3, 0])
          cube([70, 44, 28]);
      }
      translate([2.2, 2.2, 2.2])
        union() {
          union() {
            union() {
              union() {
                union() {
                  translate([0.8, 0.8, 0])
                    cylinder(h=28, d=1.6, $fn=64);
                  translate([64.8, 0.8, 0])
                    cylinder(h=28, d=1.6, $fn=64);
                }
                translate([64.8, 44.8, 0])
                  cylinder(h=28, d=1.6, $fn=64);
              }
              translate([0.8, 44.8, 0])
                cylinder(h=28, d=1.6, $fn=64);
            }
            translate([0.8, 0, 0])
              cube([64, 45.6, 28]);
          }
          translate([0, 0.8, 0])
            cube([65.6, 44, 28]);
        }
    }
    translate([66, 25, 11])
      rotate([0, 90, 0])
        cylinder(h=6, d=6, $fn=64);
  }
  translate([-2, 19, 5])
    cube([6, 12, 8]);
}

// Project 45 - onderdeel F_bovendriehoek_bde
// PETG, 4×. b 41,5 / e 55,8 / d 40,1 mm.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    difference() {
      union() {
        union() {
          union() {
            union() {
              union() {
                translate([0, 0, 0])
                  rotate([0, 0, 0])
                    translate([0, -3, 0])
                      cube([41.5, 6, 4]);
                translate([41.5, 0, 0])
                  rotate([0, 0, 134.183])
                    translate([0, -3, 0])
                      cube([55.8, 6, 4]);
              }
              translate([0, 0, 0])
                rotate([0, 0, 86.268])
                  translate([0, -3, 0])
                    cube([40.1, 6, 4]);
            }
            translate([0, 0, 0])
              cylinder(h=4, d=6, $fn=64);
          }
          translate([41.5, 0, 0])
            cylinder(h=4, d=6, $fn=64);
        }
        translate([2.61, 40.015, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([0, 0, -1])
        cylinder(h=6, d=3.2, $fn=64);
    }
    translate([41.5, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([2.61, 40.015, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

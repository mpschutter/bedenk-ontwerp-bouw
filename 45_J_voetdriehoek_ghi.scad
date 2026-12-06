// Project 45 - onderdeel J_voetdriehoek_ghi
// PETG, 4×. g 36,7 / i 49 / h 65,7 mm.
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
                      cube([36.7, 6, 4]);
                translate([36.7, 0, 0])
                  rotate([0, 0, 80.904])
                    translate([0, -3, 0])
                      cube([49, 6, 4]);
              }
              translate([0, 0, 0])
                rotate([0, 0, 47.429])
                  translate([0, -3, 0])
                    cube([65.7, 6, 4]);
            }
            translate([0, 0, 0])
              cylinder(h=4, d=6, $fn=64);
          }
          translate([36.7, 0, 0])
            cylinder(h=4, d=6, $fn=64);
        }
        translate([44.447, 48.384, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([0, 0, -1])
        cylinder(h=6, d=3.2, $fn=64);
    }
    translate([36.7, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([44.447, 48.384, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

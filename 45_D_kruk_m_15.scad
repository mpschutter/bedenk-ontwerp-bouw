// Project 45 - onderdeel D_kruk_m_15
// PETG of staal, 4×. Hartafstand 15 mm.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      union() {
        translate([0, -3, 0])
          cube([15, 6, 4]);
        translate([0, 0, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([15, 0, 0])
        cylinder(h=4, d=6, $fn=64);
    }
    translate([0, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([15, 0, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

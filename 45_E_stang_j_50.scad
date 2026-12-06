// Project 45 - onderdeel E_stang_j_50
// PETG, 4×. Hartafstand 50 mm, gaten Ø3,2.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      union() {
        translate([0, -3, 0])
          cube([50, 6, 4]);
        translate([0, 0, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([50, 0, 0])
        cylinder(h=4, d=6, $fn=64);
    }
    translate([0, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([50, 0, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

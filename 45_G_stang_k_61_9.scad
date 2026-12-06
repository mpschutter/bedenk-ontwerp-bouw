// Project 45 - onderdeel G_stang_k_61_9
// PETG, 4×. Hartafstand 61,9 mm.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      union() {
        translate([0, -3, 0])
          cube([61.9, 6, 4]);
        translate([0, 0, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([61.9, 0, 0])
        cylinder(h=4, d=6, $fn=64);
    }
    translate([0, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([61.9, 0, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

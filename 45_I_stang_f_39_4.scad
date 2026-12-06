// Project 45 - onderdeel I_stang_f_39_4
// PETG, 4×. Hartafstand 39,4 mm.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      union() {
        translate([0, -3, 0])
          cube([39.4, 6, 4]);
        translate([0, 0, 0])
          cylinder(h=4, d=6, $fn=64);
      }
      translate([39.4, 0, 0])
        cylinder(h=4, d=6, $fn=64);
    }
    translate([0, 0, -1])
      cylinder(h=6, d=3.2, $fn=64);
  }
  translate([39.4, 0, -1])
    cylinder(h=6, d=3.2, $fn=64);
}

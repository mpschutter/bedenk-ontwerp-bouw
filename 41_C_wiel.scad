// Project 41 - onderdeel C_wiel
// PLA, 2×. D-as 5 mm met vlakken op 3 mm; O-ring 56×3 als band.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    cylinder(h=8, d=60, $fn=64);
    translate([0, 0, 2.4])
      difference() {
        cylinder(h=3.2, d=64, $fn=64);
        cylinder(h=3.2, d=54.5, $fn=64);
      }
  }
  translate([0, 0, -0.01])
    difference() {
      cylinder(h=8, d=5.2, $fn=64);
      union() {
        translate([1.55, -5, -1])
          cube([10, 10, 10]);
        translate([-11.55, -5, -1])
          cube([10, 10, 10]);
      }
    }
}

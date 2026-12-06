// Project 41 - onderdeel B_motorbeugel
// PETG, 2×. Meet je 28BYJ-48 en pas het asgat (9,5 mm) aan.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    difference() {
      union() {
        union() {
          union() {
            cube([30, 20, 3]);
            translate([0, 17, 0])
              cube([30, 3, 28]);
          }
          translate([0, 0, 0])
            cube([3, 17, 12]);
        }
        translate([27, 0, 0])
          cube([3, 17, 12]);
      }
      translate([9, 8, -1])
        cylinder(h=10, d=3.2, $fn=64);
    }
    translate([21, 8, -1])
      cylinder(h=10, d=3.2, $fn=64);
  }
  translate([15, 15, 18])
    rotate([-90, 0, 0])
      cylinder(h=10, d=9.5, $fn=64);
}

// Project 41 - onderdeel D_penhouder
// PETG. Binnenmaat 10,4 mm voor een stift Ø10.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      cylinder(h=20, d=16, $fn=64);
      cylinder(h=2.5, d=24, $fn=64);
    }
    translate([0, 0, -1])
      cylinder(h=22, d=10.4, $fn=64);
  }
  translate([-1.5, 0, 10])
    cube([3, 20, 12]);
}

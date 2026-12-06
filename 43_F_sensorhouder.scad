// Project 43 - onderdeel F_sensorhouder
// PETG. Gat Ø6,2 voor DS18B20 in RVS-huls.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    union() {
      union() {
        union() {
          union() {
            union() {
              translate([2, 2, 0])
                cylinder(h=30, d=4, $fn=64);
              translate([10, 2, 0])
                cylinder(h=30, d=4, $fn=64);
            }
            translate([10, 10, 0])
              cylinder(h=30, d=4, $fn=64);
          }
          translate([2, 10, 0])
            cylinder(h=30, d=4, $fn=64);
        }
        translate([2, 0, 0])
          cube([8, 12, 30]);
      }
      translate([0, 2, 0])
        cube([12, 8, 30]);
    }
    translate([6, 6, 2])
      cylinder(h=32, d=6.2, $fn=64);
  }
  translate([6, 14, 6])
    rotate([90, 0, 0])
      cylinder(h=4, d=3.5, $fn=64);
}

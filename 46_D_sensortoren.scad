// Project 46 - onderdeel D_sensortoren
// PETG wit. Lamellen 24×3 op zes hoogtes, open onderkant.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.
// Hersteld: buitenvorm en binnenruimte als hull() van vier cilinders (schone, gesloten vorm).

difference() {
  hull() for (x = [3, 31], y = [3, 31]) translate([x, y, 0]) cylinder(h = 70, d = 6, $fn = 64);
  translate([2, 2, -1]) hull() for (x = [1, 29], y = [1, 29]) translate([x, y, 0]) cylinder(h = 72, d = 2, $fn = 64);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 14]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 14]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 14]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 14]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 22]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 22]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 22]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 22]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 30]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 30]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 30]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 30]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 38]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 38]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 38]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 38]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 46]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 46]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 46]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 46]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 0]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 54]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 90]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 54]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 180]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 54]) cube([24, 8, 3]);
  translate([17, 17, 0]) rotate([0, 0, 270]) translate([-17, -17, 0]) rotate([0, 0, 0]) translate([5, -4, 54]) cube([24, 8, 3]);
  translate([17, 4, 11]) rotate([90, 0, 0]) rotate([0, 0, 180 / 64]) cylinder(h=8, d=6, $fn=64);   // kabelgat Ø6 op 11 mm
}

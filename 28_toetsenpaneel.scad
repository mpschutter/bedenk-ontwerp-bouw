// Bedenk. Ontwerp. Bouw. - project 28: printfront 180 x 120 x 4 mm voor zes toetsen
// Zes vierkante openingen voor mechanische switches (meestal 14 x 14 mm) en vier gaten Ø3,3 voor M3.
// Print eerst de passingsproef onderaan (zet proef = true) met 13,9 / 14,0 / 14,2 mm en kies de maat die klikt.
l = 180;  b = 120;  dikte = 4;
switch_gat = 14.0;
rest_dikte = 1.5;  uitsparing = 18;    // switches klikken vaak pas vast in 1,5 mm: van onderen verdund
toetsen_x = [45, 90, 135];  toetsen_y = [40, 80];
m3 = 3.3;  m3_pos = [[10, 10], [170, 10], [10, 110], [170, 110]];
proef = false;
$fn = 32;
module front() {
  difference() {
    cube([l, b, dikte]);
    for (x = toetsen_x, y = toetsen_y) {
      translate([x - switch_gat / 2, y - switch_gat / 2, -1]) cube([switch_gat, switch_gat, dikte + 2]);
      translate([x - uitsparing / 2, y - uitsparing / 2, -1]) cube([uitsparing, uitsparing, dikte - rest_dikte + 1]);
    }
    for (p = m3_pos) translate([p[0], p[1], -1]) cylinder(d = m3, h = dikte + 2);
  }
}
module proefstuk() {
  maten = [13.9, 14.0, 14.2];
  difference() {
    cube([75, 25, dikte]);
    for (i = [0 : 2]) {
      translate([12.5 + 25 * i - maten[i] / 2, 12.5 - maten[i] / 2, -1]) cube([maten[i], maten[i], dikte + 2]);
      translate([12.5 + 25 * i - uitsparing / 2, 12.5 - uitsparing / 2, -1]) cube([uitsparing, uitsparing, dikte - rest_dikte + 1]);
    }
  }
}
if (proef) proefstuk(); else front();

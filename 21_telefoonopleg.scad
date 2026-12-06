// Bedenk. Ontwerp. Bouw. - project 21: telefoonopleg 80 x 70 x 24 mm
// Vlak 80 x 65 x 5 met voorrand van 15 mm en twee zijlippen. Achteraan een lip van 8 mm dik met gat Ø6,5 voor de M6-bout.
// Print vlak op de rug, 4–5 wanden, 30 % gyroid. Alleen voor een telefoon, geen zware apparaten.
l = 80;  b = 65;  plaat = 5;
voorrand_h = 15;  rand = 4;
zijlip_h = 10;  zijlip_l = 20;
lip_b = 24;  lip_dik = 8;  lip_h = 24;  bout = 6.5;
$fn = 40;
difference() {
  union() {
    cube([l, b, plaat]);
    cube([l, rand, voorrand_h]);                                              // voorrand
    for (x = [0, l - rand]) translate([x, 0, 0]) cube([rand, zijlip_l, zijlip_h]);   // zijlippen (binnen 72 mm)
    translate([(l - lip_b) / 2, b, 0]) cube([lip_b, lip_dik - 3, lip_h]);      // bevestigingslip achteraan
    translate([(l - lip_b) / 2, b - 3, 0]) cube([lip_b, 3, lip_h]);
  }
  translate([l / 2, b - 4, lip_h - 9]) rotate([-90, 0, 0]) cylinder(d = bout, h = lip_dik + 4);
}

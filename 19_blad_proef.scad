// Bedenk. Ontwerp. Bouw. - project 19: proefblad voor het irisdiafragma (1,8 mm)
// Bladvlak 65 x 27 met een bedienlip van 30 mm; pivotgat Ø3,2 op (36 ; 13,5). Hoeken R3.
// Print eerst twee bladen en test de beweging; maak de contour pas daarna definitief.
blad_l = 65;  blad_b = 27;  dikte = 1.8;
lip_l = 30;   lip_b = 10;
gat = 3.2;  gat_x = 36;  gat_y = 13.5;
r = 3;
$fn = 40;
difference() {
  linear_extrude(dikte) offset(r = r) offset(delta = -r) union() {
    square([blad_l, blad_b]);
    translate([blad_l - 1, (blad_b - lip_b) / 2]) square([lip_l + 1, lip_b]);
  }
  translate([gat_x, gat_y, -1]) cylinder(d = gat, h = dikte + 2);
}

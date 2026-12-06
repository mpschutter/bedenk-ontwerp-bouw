// Bedenk. Ontwerp. Bouw. - project 32: proef-liftbakje (binnen 20 x 20 x 20 mm), hangt aan een pen
// Twee oren met gat Ø3,3 boven het zwaartepunt: het bakje blijft vanzelf rechtop hangen als het wiel draait.
// Print er eerst één en hang het op een M3-boutje: het moet vanzelf recht hangen. Daarna nog zeven.
binnen = 20;  wand = 2;  bodem = 2;
oor_d = 10;  pen = 3.3;  oor_dik = 3;
$fn = 40;
buiten = binnen + 2 * wand;
difference() {
  union() {
    cube([buiten, buiten, binnen + bodem]);
    for (x = [-oor_dik, buiten]) translate([x, buiten / 2, binnen + bodem]) rotate([0, 90, 0])
      hull() { cylinder(d = oor_d, h = oor_dik); translate([binnen * 0.6, 0, 0]) cylinder(d = oor_d, h = oor_dik); }
  }
  translate([wand, wand, bodem]) cube([binnen, binnen, binnen + 1]);
  translate([-oor_dik - 1, buiten / 2, binnen + bodem]) rotate([0, 90, 0]) cylinder(d = pen, h = buiten + 2 * oor_dik + 2);
}

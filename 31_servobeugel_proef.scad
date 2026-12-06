// Bedenk. Ontwerp. Bouw. - project 31: proefbeugel voor een microservo (30 x 12 x 55 mm)
// Maatproef, geen universele beugel. Standaardmaten van een microservo (type SG90): lichaam 22,8 x 12,2 mm,
// oren met gaten Ø2 op 27,8 mm h.o.h. Meet je eigen servo en pas de maten aan. PETG, 5 wanden, 30 % gyroid.
b = 30;  h = 55;  plaat = 3;  flens = 12;      // plaat met twee zijflenzen voor stijfheid
servo_l = 22.8;  servo_b = 12.2;  speling = 0.4;
oorgat = 2.0;  oor_hoh = 27.8;
servo_z = 36;          // midden van de servo-uitsparing, vanaf de onderkant
voet_gat = 3.5;        // twee gaten om de beugel vast te schroeven
$fn = 32;
difference() {
  union() {
    cube([b, plaat, h]);
    for (x = [0, b - 2]) translate([x, 0, 0]) cube([2, flens, h]);
    cube([b, flens, plaat]);                                     // voet
  }
  // uitsparing voor het servolichaam (staand), met oorgaten erboven en eronder
  translate([(b - servo_b - speling) / 2, -1, servo_z - (servo_l + speling) / 2]) cube([servo_b + speling, plaat + 2, servo_l + speling]);
  for (dz = [-oor_hoh / 2, oor_hoh / 2]) translate([b / 2, -1, servo_z + dz]) rotate([-90, 0, 0]) cylinder(d = oorgat, h = plaat + 2);
  for (x = [8, b - 8]) translate([x, flens / 2 + 1.5, -1]) cylinder(d = voet_gat, h = plaat + 2);
}

// Bedenk. Ontwerp. Bouw. - project 32: liftwiel Ø220 x 12 mm
// Asgat Ø6,3 (proef; pas aan aan je lagerbus of naaf). Acht bevestigingsparen op R93, elk paar ±6 mm tangentieel, gaten Ø3,3.
// Past op de Bambu Lab X2D (256 mm). Te groot voor je printer? Zaag het wiel uit multiplex met dezelfde maten.
diameter = 220;  dikte = 12;
asgat = 6.3;
paren = 8;  paar_r = 93;  paar_half = 6;  gat = 3.3;
lichter = true;  licht_r = 55;  licht_d = 34;    // uitsparingen om gewicht te sparen
$fn = 180;
difference() {
  cylinder(d = diameter, h = dikte);
  translate([0, 0, -1]) cylinder(d = asgat, h = dikte + 2, $fn = 40);
  for (k = [0 : paren - 1]) rotate(360 / paren * k) for (t = [-paar_half, paar_half])
    translate([paar_r, t, -1]) cylinder(d = gat, h = dikte + 2, $fn = 24);
  if (lichter) for (k = [0 : paren - 1]) rotate(360 / paren * (k + 0.5)) translate([licht_r, 0, -1]) cylinder(d = licht_d, h = dikte + 2, $fn = 64);
}

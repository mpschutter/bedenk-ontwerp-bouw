// Bedenk. Ontwerp. Bouw. - project 17: bochtgoot (vangbakje) 60 x 60 x 12 mm op de overgang tussen twee latten
// De knikker valt van de ene lat in het bakje en rolt via de schuine bodem naar de opening.
l = 60;  b = 60;  h = 12;  wand = 2;
bodem_hoog = 6;  bodem_laag = 2;       // schuine bodem: hoog achter, laag bij de opening
opening = 21;                          // breedte uitloop (lat 25 met twee randen van 3 mm: 19 vrij)
$fn = 40;
difference() {
  cube([l, b, h]);
  // binnenruimte boven een schuine bodem
  translate([wand, wand, 0]) hull() {
    translate([0, 0, bodem_hoog]) cube([l - 2 * wand, 0.01, h]);
    translate([0, b - 2 * wand - 0.01, bodem_laag]) cube([l - 2 * wand, 0.01, h]);
  }
  // uitloop in de voorwand
  translate([(l - opening) / 2, b - wand - 1, bodem_laag]) cube([opening, wand + 2, h]);
}

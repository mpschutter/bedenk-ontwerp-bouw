// Bedenk. Ontwerp. Bouw. - project 17: liftbak 46 x 36 x 22 mm voor de knikkerlift
// Schuift met twee geleidegaten over de stalen staven Ø4 (h.o.h. 30). Bakruimte 38 x 19 voor één knikker Ø16.
// Print rechtop met 4 wanden. Test eerst of de bak vrij over beide staven schuift.
l = 46;  b = 36;  h = 22;
geleide_d = 4.4;  geleide_hoh = 30;  strook = 12;      // achterste strook met de geleidegaten
bak_l = 38;  bak_b = 19;  bodem = 3;
koordgat = 3;                                          // gat voor het koord, midden in de strook
$fn = 40;
difference() {
  cube([l, b, h]);
  for (x = [(l - geleide_hoh) / 2, (l + geleide_hoh) / 2]) translate([x, strook / 2, -1]) cylinder(d = geleide_d, h = h + 2);
  translate([l / 2, strook / 2, -1]) cylinder(d = koordgat, h = h + 2);
  // knikkerbak, voorkant open boven zodat de knikker er bovenin rolt en eruit gepakt kan worden
  translate([(l - bak_l) / 2, strook + (b - strook - bak_b) / 2, bodem]) cube([bak_l, bak_b, h]);
}

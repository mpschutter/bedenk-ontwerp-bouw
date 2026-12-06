// Bedenk. Ontwerp. Bouw. - project 33: paneelrand 180 x 180 x 22 mm (één per paneel, vier in totaal)
// Rand van 8 mm breed rondom (binnenmaat 164 x 164). De opaalplaat 180 x 180 x 3 ligt bovenop.
// Vier hoekblokken met gaten Ø3,5 op (12,12), (168,12), (12,168), (168,168): dezelfde gaten als in de paneelbasis.
zijde = 180;  rand = 8;  hoogte = 22;
hoekblok = 18;  gat = 3.5;  gat_pos = 12;
$fn = 32;
difference() {
  union() {
    difference() {
      cube([zijde, zijde, hoogte]);
      translate([rand, rand, -1]) cube([zijde - 2 * rand, zijde - 2 * rand, hoogte + 2]);
    }
    for (x = [0, zijde - hoekblok], y = [0, zijde - hoekblok]) translate([x, y, 0]) cube([hoekblok, hoekblok, hoogte]);
  }
  for (x = [gat_pos, zijde - gat_pos], y = [gat_pos, zijde - gat_pos]) translate([x, y, -1]) cylinder(d = gat, h = hoogte + 2);
}

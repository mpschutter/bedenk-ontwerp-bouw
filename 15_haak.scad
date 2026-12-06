// Bedenk. Ontwerp. Bouw. - project 15: gereedschapshaak (profiel 24 x 45 mm, 24 mm breed)
// Leg het profiel op zijn zijvlak op de printplaat. PETG, 4 wanden, 25 % gyroid.
// Lichte haak: geen dragende of gecertificeerde bevestiging.
diepte = 24;    // van bord tot voorkant van de lip
hoogte = 45;    // hoogte van de rug
breedte = 24;   // extrusie (breedte van de haak)
rug = 6;  bodem = 6;  lip = 6;  lip_hoogte = 22;
gat = 4.5;  gat_z = [12, 32];   // M4, hoogtes vanaf de onderkant
binnen_r = 2;
$fn = 40;
module profiel() {
  difference() {
    union() {
      square([rug, hoogte]);                              // rug tegen het bord
      square([diepte, bodem]);                            // bodem
      translate([diepte - lip, 0]) square([lip, lip_hoogte]);  // haaklip
      translate([rug, bodem]) difference() { square(binnen_r); translate([binnen_r, binnen_r]) circle(binnen_r); }
    }
  }
}
difference() {
  rotate([90, 0, 90]) linear_extrude(breedte) profiel();
  for (z = gat_z) translate([breedte / 2, -1, z]) rotate([-90, 0, 0]) cylinder(d = gat, h = rug + 2);
}

// Bedenk. Ontwerp. Bouw. - project 20: pasring voor de lampkap (2 traps)
// Onderflens OD100 x 3, bovenstap OD99 x 5, binnenmaat 86. Drie gaten Ø3,5 op R46 (90°, 210°, 330°).
// De kap (binnenmaat 99,6) schuift over de bovenstap: 0,6 mm speling. Print vlak.
flens_od = 100;  flens_h = 3;
stap_od = 99;    stap_h = 5;
id = 86;
gat = 3.5;  gat_r = 46;  hoeken = [90, 210, 330];
kabel = true;  kabel_b = 10;  kabel_h = 6;    // uitsparing voor de USB-kabel
$fn = 160;
difference() {
  union() {
    cylinder(d = flens_od, h = flens_h);
    cylinder(d = stap_od, h = flens_h + stap_h);
  }
  translate([0, 0, -1]) cylinder(d = id, h = 20);
  for (a = hoeken) rotate(a) translate([gat_r, 0, -1]) cylinder(d = gat, h = 20, $fn = 24);
  if (kabel) rotate(150) translate([id / 2 - 2, -kabel_b / 2, -1]) cube([10, kabel_b, kabel_h + 1]);
}

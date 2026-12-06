// Bedenk. Ontwerp. Bouw. - project 35: voorbumper voor de terreinwagen (chassis 140 mm breed)
// Gebogen band met twee lippen met sleufgaten, zodat je hem op je eigen chassisgaten kunt afstellen.
// PETG of TPU. Print vlak. Controleer dat de bumper de wielen niet raakt.
breedte = 140;  bocht = 15;  dikte = 4;  hoogte = 18;
lip_l = 22;  lip_b = 16;  lip_hoh = 100;  sleuf_l = 8;  gat = 3.5;
$fn = 120;
r = (pow(breedte / 2, 2) + pow(bocht, 2)) / (2 * bocht);   // straal van de boog
module band() {
  intersection() {
    translate([0, bocht - r, 0]) difference() { cylinder(r = r, h = hoogte); translate([0, 0, -1]) cylinder(r = r - dikte, h = hoogte + 2); }
    translate([-breedte / 2, -1, -1]) cube([breedte, bocht + dikte + 2, hoogte + 2]);
  }
}
difference() {
  union() {
    band();
    for (s = [-1, 1]) translate([s * lip_hoh / 2 - lip_b / 2, -lip_l, 0]) cube([lip_b, lip_l + 2, dikte]);
  }
  for (s = [-1, 1]) translate([s * lip_hoh / 2, -lip_l + 7, -1]) hull() {
    cylinder(d = gat, h = dikte + 2, $fn = 24); translate([0, sleuf_l, 0]) cylinder(d = gat, h = dikte + 2, $fn = 24); }
}

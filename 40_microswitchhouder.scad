// Bedenk. Ontwerp. Bouw. - project 40: microswitchhouder met instelbare hoogte
// Grondplaat 40 x 25 x 4 met twee sleufgaten 3,5 x 8 mm (h.o.h. 24) en een staande wand met twee gaten Ø2,3
// voor een microswitch (veel types: gaten op 9,5 mm h.o.h.). Meet je eigen switch en pas de maten aan.
plaat_l = 40;  plaat_b = 25;  plaat_d = 4;
sleuf_hoh = 24;  sleuf_l = 8;  sleuf_d = 3.5;
wand_h = 15;  wand_d = 3;
switch_gat = 2.3;  switch_hoh = 9.5;  switch_z = 9;
$fn = 32;
difference() {
  union() {
    cube([plaat_l, plaat_b, plaat_d]);
    translate([0, plaat_b - wand_d, 0]) cube([plaat_l, wand_d, wand_h]);
  }
  for (s = [-1, 1]) translate([plaat_l / 2 + s * sleuf_hoh / 2, 5, -1]) hull() {
    cylinder(d = sleuf_d, h = plaat_d + 2); translate([0, sleuf_l - sleuf_d, 0]) cylinder(d = sleuf_d, h = plaat_d + 2); }
  for (s = [-1, 1]) translate([plaat_l / 2 + s * switch_hoh / 2, plaat_b - wand_d - 1, switch_z]) rotate([-90, 0, 0]) cylinder(d = switch_gat, h = wand_d + 2);
}

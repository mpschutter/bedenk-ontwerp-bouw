// Bedenk. Ontwerp. Bouw. - project 36: scoregoot 70 x 32 mm met 26 mm vrije doorgang
// De bal rolt door de goot en raakt de hendel van een microswitch, die door de opening in de zijwand steekt.
l = 70;  b = 32;  rand = 3;  hoogte = 12;  bodem = 2;
contact_b = 20;          // opening voor de hendel van de microswitch
gat = 3.5;  gat_x = [8, 62];
$fn = 32;
difference() {
  cube([l, b, hoogte]);
  translate([-1, rand, bodem]) cube([l + 2, b - 2 * rand, hoogte]);
  translate([(l - contact_b) / 2, b - rand - 1, bodem]) cube([contact_b, rand + 2, hoogte]);
  for (x = gat_x) translate([x, b / 2, -1]) { cylinder(d = gat, h = bodem + 2); translate([0, 0, bodem - 0.8]) cylinder(d1 = gat, d2 = gat + 2.4, h = 1); }
}

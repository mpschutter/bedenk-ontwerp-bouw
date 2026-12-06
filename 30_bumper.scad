// Bedenk. Ontwerp. Bouw. - project 30: bumper Ø30 x 24 mm op een M4-pen
// Gat Ø4,5 in het midden. Een groef rondom houdt een elastiekje of TPU-ring vast; daarop stuitert de bal.
diameter = 30;  hoogte = 24;  gat = 4.5;
groef = true;  groef_d = 3;
$fn = 96;
difference() {
  cylinder(d = diameter, h = hoogte);
  translate([0, 0, -1]) cylinder(d = gat, h = hoogte + 2);
  if (groef) translate([0, 0, hoogte / 2]) rotate_extrude() translate([diameter / 2, 0]) circle(d = groef_d, $fn = 24);
  translate([0, 0, hoogte - 1]) cylinder(d1 = gat, d2 = gat + 2, h = 1.01);   // afschuining bovenkant
}

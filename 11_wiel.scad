// Bedenk. Ontwerp. Bouw. - project 11: wiel Ø30 x 8 mm voor de elastiekauto
// Voorwiel: asgat 3,2 (draait vrij op de as Ø3). Achterwiel: maak asgat 3,0 of borg met een klembus.
diameter = 30;  breedte = 8;
asgat = 3.2;
groef = true;          // groef voor een elastiekje of TPU-band als loopvlak
naaf_d = 10;  naaf_extra = 0;   // zet op 2 voor een naaf die 2 mm uitsteekt (afstand tot het asblok)
$fn = 96;
difference() {
  union() {
    cylinder(d = diameter, h = breedte);
    cylinder(d = naaf_d, h = breedte + naaf_extra);
  }
  translate([0, 0, -1]) cylinder(d = asgat, h = breedte + naaf_extra + 2);
  if (groef) translate([0, 0, breedte / 2]) rotate_extrude() translate([diameter / 2, 0]) circle(d = 2.2, $fn = 24);
}

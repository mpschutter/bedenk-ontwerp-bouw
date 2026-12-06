// Bedenk. Ontwerp. Bouw. - project 38: ledhouder 25 x 25 x 5 mm voor een led van 5 mm
// Gat Ø5,2: de led moet zonder geweld passen. Aan de achterkant een verzinking voor de kraag (Ø5,8) van de led.
// Twee gaten Ø3,2 om de houder op hout te schroeven.
zijde = 25;  dikte = 5;
led = 5.2;  kraag = 6.0;  kraag_diep = 1.2;
gat = 3.2;  gat_pos = [[4.5, 4.5], [20.5, 20.5]];
$fn = 48;
difference() {
  translate([0, 0, 0]) linear_extrude(dikte) offset(r = 2) offset(delta = -2) square(zijde);
  translate([zijde / 2, zijde / 2, -1]) cylinder(d = led, h = dikte + 2);
  translate([zijde / 2, zijde / 2, -0.01]) cylinder(d = kraag, h = kraag_diep);
  for (p = gat_pos) translate([p[0], p[1], -1]) cylinder(d = gat, h = dikte + 2, $fn = 24);
}

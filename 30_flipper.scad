// Bedenk. Ontwerp. Bouw. - project 30: flipper 65 x 16 x 8 mm (print er twee; spiegel er één in Bambu Studio)
// Draaipunt Ø5,5 op 8 mm van het brede einde, voor een M5-bout met gladde schacht.
lengte = 65;  breed = 16;  smal = 8;  dikte = 8;
pivot = 5.5;  pivot_afstand = 8;
$fn = 48;
difference() {
  hull() {
    translate([pivot_afstand, 0, 0]) cylinder(d = breed, h = dikte);
    translate([lengte - smal / 2, 0, 0]) cylinder(d = smal, h = dikte);
  }
  translate([pivot_afstand, 0, -1]) cylinder(d = pivot, h = dikte + 2);
}

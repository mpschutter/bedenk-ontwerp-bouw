// Bedenk. Ontwerp. Bouw. - project 20: lampkap Ø102 x 140 mm, wand 1,2 mm
// Binnenmaat 99,6: past over de pasring (OD99) met 0,6 mm speling. Boven open voor ventilatie.
// Print verticaal in PETG, 3 wandlijnen bij een 0,4 mm spuitmond, geen vulling en geen dichte boven- of onderkant.
od = 102;  wand = 1.2;  hoogte = 140;
$fn = 180;
difference() {
  cylinder(d = od, h = hoogte);
  translate([0, 0, -1]) cylinder(d = od - 2 * wand, h = hoogte + 2);
}

// Bedenk. Ontwerp. Bouw. - project 19: dekring OD160 / ID110, 4 mm dik
// Rust op zes M3-afstandsbusjes op Ø148 (30° + 60°·k), boven de bladen. Geen pivotgaten nodig.
od = 160;  id = 110;  dikte = 4;
bus_d = 3.2;  bus_steek = 148;
$fn = 160;
difference() {
  cylinder(d = od, h = dikte);
  translate([0, 0, -1]) cylinder(d = id, h = dikte + 2);
  for (k = [0 : 5]) rotate(30 + 60 * k) translate([bus_steek / 2, 0, -1]) cylinder(d = bus_d, h = dikte + 2, $fn = 24);
}

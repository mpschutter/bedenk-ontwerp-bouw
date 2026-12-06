// Bedenk. Ontwerp. Bouw. - project 19: basisring OD160 / ID110, 5 mm dik
// Zes pivotgaten Ø3,2 op steekcirkel Ø130 en zes gaten voor de afstandsbussen op Ø148 (30° + 60°·k).
od = 160;  id = 110;  dikte = 5;
pivot_d = 3.2;  pivot_steek = 130;
bus_d = 3.2;    bus_steek = 148;
$fn = 160;
difference() {
  cylinder(d = od, h = dikte);
  translate([0, 0, -1]) cylinder(d = id, h = dikte + 2);
  for (k = [0 : 5]) {
    rotate(60 * k) translate([pivot_steek / 2, 0, -1]) cylinder(d = pivot_d, h = dikte + 2, $fn = 24);
    rotate(30 + 60 * k) translate([bus_steek / 2, 0, -1]) cylinder(d = bus_d, h = dikte + 2, $fn = 24);
  }
}

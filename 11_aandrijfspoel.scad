// Bedenk. Ontwerp. Bouw. - project 11: aandrijfspoel Ø12 x 16 mm
// Klemt op de achteras (asgat 3,0). Het elastiek haakt in de sleuf en wordt om de spoel gewonden.
diameter = 12;  lengte = 16;
asgat = 3.0;            // te los? 2,9. Te vast? 3,1
sleuf_b = 2;  sleuf_d = 3;   // sleuf voor de lus van het elastiek
flens = true;  flens_d = 16;  flens_dikte = 1.5;   // randjes zodat het elastiek niet afglijdt
$fn = 72;
difference() {
  union() {
    cylinder(d = diameter, h = lengte);
    if (flens) for (z = [0, lengte - flens_dikte]) translate([0, 0, z]) cylinder(d = flens_d, h = flens_dikte);
  }
  translate([0, 0, -1]) cylinder(d = asgat, h = lengte + 2);
  // afgeronde sleuf in het midden, dwars op de as
  translate([diameter / 2 - sleuf_d, -sleuf_b / 2, lengte / 2 - 3]) cube([sleuf_d + 5, sleuf_b, 6]);
}

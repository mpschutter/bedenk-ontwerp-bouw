// Project 43 - onderdeel D_draaiblok
// PETG, 2×. Gat voor M5-insert (Ø6,4); insert plaatst een volwassene.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  cube([8, 20, 20]);
  translate([-1, 10, 10])
    rotate([0, 90, 0])
      cylinder(h=10, d=6.4, $fn=64);
}

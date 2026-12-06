// Bedenk. Ontwerp. Bouw. - project 18: controllersteun 18 x 60 x 55 mm (print er twee)
// Maak eerst een kartonnen proef met je eigen controller en pas de maten van de houder hieronder aan.
breedte = 18;           // dikte van de steun (x)
voet_l = 60;  voet_h = 5;
rug_h = 55;  wand = 4;
houder_z = 40;          // hoogte waarop de controller rust
houder_diep = 16;       // hoe ver de houder naar voren steekt
lip_h = 10;             // opstaande rand vooraan
gaten_y = [15, 35];  gat = 3.5;    // schroeven 3 x 16 door de voet
$fn = 40;
module profiel() {   // in het y/z-vlak
  square([voet_l, voet_h]);                                            // voet
  translate([voet_l - wand, 0]) square([wand, rug_h]);                 // rug achteraan
  translate([voet_l - wand - houder_diep, houder_z]) square([houder_diep, wand]);       // draagvlak
  translate([voet_l - wand - houder_diep, houder_z]) square([wand, wand + lip_h]);      // lip
  translate([voet_l - wand - 12, voet_h]) polygon([[0, 0], [12, 0], [12, 24]]);         // schoor
}
difference() {
  rotate([90, 0, 90]) linear_extrude(breedte) profiel();
  for (y = gaten_y) translate([breedte / 2, y, -1]) cylinder(d = gat, h = voet_h + 2);
}

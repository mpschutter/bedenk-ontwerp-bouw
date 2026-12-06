// Bedenk. Ontwerp. Bouw. - project 34: excentrische nok Ø56 x 12 mm
// Asgat Ø6,2 op 6 mm uit het midden: de volger gaat 12 mm op en neer. Print er drie en zet ze 120° verdraaid op de as.
// Klemschroef: een M3-stelschroef in het zijgat (Ø2,8 om in te tappen, of Ø4 voor een warmte-inzetmoer).
diameter = 56;  dikte = 12;
asgat = 6.2;  excentriciteit = 6;
klemgat = 2.8;
$fn = 120;
difference() {
  cylinder(d = diameter, h = dikte);
  translate([excentriciteit, 0, -1]) cylinder(d = asgat, h = dikte + 2, $fn = 40);
  // radiaal klemgat vanaf de dichtstbijzijnde rand naar het asgat
  translate([excentriciteit, 0, dikte / 2]) rotate([0, 90, 0]) cylinder(d = klemgat, h = diameter, $fn = 24);
  // markering: streepje bij het hoogste punt
  translate([-diameter / 2 - 1, -0.6, dikte - 0.6]) cube([4, 1.2, 1]);
}

// Bedenk. Ontwerp. Bouw. - project 05: puzzeltegel 38 x 38 x 6 mm met afgeronde hoeken (R1)
// Pas de maten aan en print acht tegels in PLA (0,20 mm lagen, 3 wanden, 15 % vulling).
zijde = 38;  dikte = 6;  hoek_r = 1;
cijfer = "";          // bijvoorbeeld "1" voor een cijfer in reliëf van 0,4 mm; leeg = geen cijfer
relief = 0.4;  cijfer_hoogte = 20;
$fn = 32;
translate([hoek_r, hoek_r, 0]) linear_extrude(dikte) offset(r = hoek_r) square(zijde - 2 * hoek_r);
if (cijfer != "")
  translate([zijde / 2, zijde / 2, dikte - 0.01]) linear_extrude(relief + 0.01)
    text(cijfer, size = cijfer_hoogte * 0.72, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");

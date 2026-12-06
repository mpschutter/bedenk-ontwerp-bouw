// Bedenk. Ontwerp. Bouw. - project 16: tandwiel 18 tanden, module 2 (steekdiameter 36 mm)
// Past bij 16_tandwiel_m2_36t: hartafstand (36 + 72) / 2 = 54 mm. Print vlak, 30 % gyroid, 4 wanden.
module_ = 2;  tanden = 18;  dikte = 8;
asgat = 5.2;   // test eerst Ø5,2 / 5,3 / 5,4 op je eigen as
tandwiel(module_, tanden, dikte, asgat);

// Gedeelde module: recht tandwiel met evolventprofiel (drukhoek 20°).
// Gebruik: tandwiel(module, tanden, dikte, asgat);
function _inv(r_b, t) = [r_b * (cos(t * 180 / PI) + t * sin(t * 180 / PI)), r_b * (sin(t * 180 / PI) - t * cos(t * 180 / PI))];
function _rot(p, a) = [p[0] * cos(a) - p[1] * sin(a), p[0] * sin(a) + p[1] * cos(a)];
module tandwiel(m = 2, z = 18, dikte = 8, asgat = 5.2, speling = 0.1, drukhoek = 20) {
  r_p = m * z / 2;  r_b = r_p * cos(drukhoek);  r_a = r_p + m;  r_f = max(r_p - 1.25 * m, r_b * 0.95 - 0.01);
  t_a = sqrt(pow(r_a / r_b, 2) - 1);
  t_p = sqrt(pow(r_p / r_b, 2) - 1);
  phi_p = atan2(_inv(r_b, t_p)[1], _inv(r_b, t_p)[0]);
  halve = 90 / z - speling / r_p * 180 / PI / 2 + phi_p;      // halve tanddikte op basis + evolventhoek
  n = 12;
  flank = [for (i = [0 : n]) _inv(r_b, t_a * i / n)];
  links  = [for (p = flank) _rot(p, -halve)];
  rechts = [for (i = [n : -1 : 0]) _rot([flank[i][0], -flank[i][1]], halve)];
  tand = concat([_rot([r_f, 0], -halve)], links, rechts, [_rot([r_f, 0], halve)]);
  linear_extrude(dikte) difference() {
    union() {
      circle(r = r_f + 0.01, $fn = 4 * z);
      for (k = [0 : z - 1]) rotate(k * 360 / z) polygon(tand);
    }
    circle(d = asgat, $fn = 40);
  }
}

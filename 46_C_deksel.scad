// Project 46 - onderdeel C_deksel
// PETG. Klikrand + ventilatiesleuven.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

difference() {
  difference() {
    difference() {
      difference() {
        difference() {
          union() {
            union() {
              union() {
                union() {
                  union() {
                    union() {
                      translate([3, 3, 0])
                        cylinder(h=3, d=6, $fn=64);
                      translate([67, 3, 0])
                        cylinder(h=3, d=6, $fn=64);
                    }
                    translate([67, 47, 0])
                      cylinder(h=3, d=6, $fn=64);
                  }
                  translate([3, 47, 0])
                    cylinder(h=3, d=6, $fn=64);
                }
                translate([3, 0, 0])
                  cube([64, 50, 3]);
              }
              translate([0, 3, 0])
                cube([70, 44, 3]);
            }
            translate([2.4, 2.4, -2])
              difference() {
                union() {
                  union() {
                    union() {
                      union() {
                        union() {
                          translate([1, 1, 0])
                            cylinder(h=2, d=2, $fn=64);
                          translate([64.2, 1, 0])
                            cylinder(h=2, d=2, $fn=64);
                        }
                        translate([64.2, 44.2, 0])
                          cylinder(h=2, d=2, $fn=64);
                      }
                      translate([1, 44.2, 0])
                        cylinder(h=2, d=2, $fn=64);
                    }
                    translate([1, 0, 0])
                      cube([63.2, 45.2, 2]);
                  }
                  translate([0, 1, 0])
                    cube([65.2, 43.2, 2]);
                }
                translate([2, 2, 0])
                  union() {
                    union() {
                      union() {
                        union() {
                          union() {
                            translate([1, 1, 0])
                              cylinder(h=2, d=2, $fn=64);
                            translate([60.2, 1, 0])
                              cylinder(h=2, d=2, $fn=64);
                          }
                          translate([60.2, 40.2, 0])
                            cylinder(h=2, d=2, $fn=64);
                        }
                        translate([1, 40.2, 0])
                          cylinder(h=2, d=2, $fn=64);
                      }
                      translate([1, 0, 0])
                        cube([59.2, 41.2, 2]);
                    }
                    translate([0, 1, 0])
                      cube([61.2, 39.2, 2]);
                  }
              }
          }
          translate([20, 10, -1])
            cube([30, 2, 5]);
        }
        translate([20, 17, -1])
          cube([30, 2, 5]);
      }
      translate([20, 24, -1])
        cube([30, 2, 5]);
    }
    translate([20, 31, -1])
      cube([30, 2, 5]);
  }
  translate([20, 38, -1])
    cube([30, 2, 5]);
}

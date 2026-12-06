// Project 44 - onderdeel A_onderbak
// PETG. Uno op afstandhouders, USB-openingen links/rechts; deksel acryl B met M3.
// Alle maten in mm. Gegenereerd voor Bedenk. Ontwerp. Bouw.

union() {
  union() {
    union() {
      union() {
        difference() {
          difference() {
            difference() {
              union() {
                difference() {
                  union() {
                    union() {
                      union() {
                        union() {
                          union() {
                            translate([3, 3, 0])
                              cylinder(h=30, d=6, $fn=64);
                            translate([137, 3, 0])
                              cylinder(h=30, d=6, $fn=64);
                          }
                          translate([137, 87, 0])
                            cylinder(h=30, d=6, $fn=64);
                        }
                        translate([3, 87, 0])
                          cylinder(h=30, d=6, $fn=64);
                      }
                      translate([3, 0, 0])
                        cube([134, 90, 30]);
                    }
                    translate([0, 3, 0])
                      cube([140, 84, 30]);
                  }
                  translate([3, 3, 3])
                    union() {
                      union() {
                        union() {
                          union() {
                            union() {
                              translate([0.5, 0.5, 0])
                                cylinder(h=30, d=1, $fn=64);
                              translate([133.5, 0.5, 0])
                                cylinder(h=30, d=1, $fn=64);
                            }
                            translate([133.5, 83.5, 0])
                              cylinder(h=30, d=1, $fn=64);
                          }
                          translate([0.5, 83.5, 0])
                            cylinder(h=30, d=1, $fn=64);
                        }
                        translate([0.5, 0, 0])
                          cube([133, 84, 30]);
                      }
                      translate([0, 0.5, 0])
                        cube([134, 83, 30]);
                    }
                }
                difference() {
                  difference() {
                    difference() {
                      difference() {
                        union() {
                          union() {
                            union() {
                              translate([24, 20.5, 3])
                                cylinder(h=6, d=6.5, $fn=64);
                              translate([25.3, 68.7, 3])
                                cylinder(h=6, d=6.5, $fn=64);
                            }
                            translate([76.1, 25.6, 3])
                              cylinder(h=6, d=6.5, $fn=64);
                          }
                          translate([76.1, 53.5, 3])
                            cylinder(h=6, d=6.5, $fn=64);
                        }
                        translate([24, 20.5, 3])
                          cylinder(h=8, d=2.8, $fn=64);
                      }
                      translate([25.3, 68.7, 3])
                        cylinder(h=8, d=2.8, $fn=64);
                    }
                    translate([76.1, 25.6, 3])
                      cylinder(h=8, d=2.8, $fn=64);
                  }
                  translate([76.1, 53.5, 3])
                    cylinder(h=8, d=2.8, $fn=64);
                }
              }
              translate([-2, 21, 9])
                cube([8, 14, 12]);
            }
            translate([-2, 63, 6])
              cube([8, 14, 7]);
          }
          translate([134, 63, 6])
            cube([8, 14, 7]);
        }
        translate([6, 6, 3])
          difference() {
            cylinder(h=27, d=7, $fn=64);
            cylinder(h=30, d=2.6, $fn=64);
          }
      }
      translate([134, 6, 3])
        difference() {
          cylinder(h=27, d=7, $fn=64);
          cylinder(h=30, d=2.6, $fn=64);
        }
    }
    translate([6, 84, 3])
      difference() {
        cylinder(h=27, d=7, $fn=64);
        cylinder(h=30, d=2.6, $fn=64);
      }
  }
  translate([134, 84, 3])
    difference() {
      cylinder(h=27, d=7, $fn=64);
      cylinder(h=30, d=2.6, $fn=64);
    }
}

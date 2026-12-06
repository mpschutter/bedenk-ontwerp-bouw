// Behuizing voor elektronica - Bedenk. Ontwerp. Bouw.
// Vul hieronder je eigen maten in (alles in mm), druk op F6 en exporteer als STL.
// Print de bak en het deksel apart, met de platte kant op de plaat.

binnen_l = 150;      // binnenlengte
binnen_b = 100;      // binnenbreedte
binnen_h = 60;       // binnenhoogte (bak)
wand     = 2.4;      // wanddikte (minstens 1,2)
bodem    = 2.4;      // bodemdikte
hoek_r   = 6;        // buitenhoek afronden (minstens 5 tegen kromtrekken)

// Arduino UNO op afstandsbusjes
uno      = true;
uno_x    = 8;        // afstand van de linker binnenwand tot de rand van de UNO met de USB-bus
uno_y    = 8;        // afstand van de voorste binnenwand tot de onderrand van de UNO
bus_h    = 6;        // hoogte van de afstandsbusjes
gaten    = [[14.0, 2.5], [15.3, 50.7], [66.1, 7.6], [66.1, 35.5]];   // gatpatroon UNO, meet je eigen bord na

// Openingen in de linker wand (x = 0). Meet vanaf de binnenkant van de bodem.
usb_y = uno_y + 38.1;  usb_z = bus_h + 1.6 + 5.5;  usb_w = 14;  usb_h = 13;   // USB-B van de UNO R3, 1 mm speling rondom
laad_y = 20;  laad_z = 15;  laad_d = 9;                                  // rond gat voor de laadstekker

// Ventilatie: sleuven in de voor- en achterwand, onder en boven
sleuf_h = 10;  sleuf_b = 3;  sleuven = 4;   // sleuven 3 mm breed, 10 mm hoog

$fn = 48;
buiten_l = binnen_l + 2 * wand;
buiten_b = binnen_b + 2 * wand;

module rblok(l, b, h, r) {
  hull() for (x = [r, l - r], y = [r, b - r]) translate([x, y, 0]) cylinder(h = h, r = r);
}

module bak() {
  difference() {
    intersection() {
     rblok(buiten_l, buiten_b, binnen_h + bodem, hoek_r);   // schroefbussen niet buiten de ronde hoek
     union() {
      difference() {
        rblok(buiten_l, buiten_b, binnen_h + bodem, hoek_r);
        translate([wand, wand, bodem]) rblok(binnen_l, binnen_b, binnen_h + 1, max(hoek_r - wand, 1));
      }
      // schroefbussen in de hoeken voor het deksel (M3, gat 2,5 mm)
      for (x = [wand + 4.5, buiten_l - wand - 4.5], y = [wand + 4.5, buiten_b - wand - 4.5])
        translate([x, y, 0]) cylinder(h = binnen_h + bodem, d = 10);
      if (uno) for (g = gaten)
        translate([wand + uno_x + g[0], wand + uno_y + g[1], bodem - 0.01]) cylinder(h = bus_h, d = 6.5);
     }
    }
    for (x = [wand + 4.5, buiten_l - wand - 4.5], y = [wand + 4.5, buiten_b - wand - 4.5])
      translate([x, y, bodem + 4]) cylinder(h = binnen_h, d = 2.5);
    if (uno) for (g = gaten)
      translate([wand + uno_x + g[0], wand + uno_y + g[1], bodem - 1]) cylinder(h = bus_h + 2, d = 2.8);
    // USB- en laadopening in de linker wand
    translate([-1, wand + usb_y - usb_w / 2, bodem + usb_z - usb_h / 2]) cube([wand + 2, usb_w, usb_h]);
    translate([-1, wand + laad_y, bodem + laad_z]) rotate([0, 90, 0]) cylinder(h = wand + 2, d = laad_d);
    // ventilatiesleuven voor en achter, onder en boven
    for (i = [0 : sleuven - 1], z = [bodem + 8, bodem + binnen_h - 14], y = [-1, buiten_b - wand - 1])
      translate([buiten_l / 2 - (sleuven * 2 - 1) * sleuf_b + i * 4 * sleuf_b, y, z]) cube([sleuf_b, wand + 2, sleuf_h]);
  }
}

module deksel() {
  difference() {
    rblok(buiten_l, buiten_b, 3, hoek_r);
    for (x = [wand + 4.5, buiten_l - wand - 4.5], y = [wand + 4.5, buiten_b - wand - 4.5])
      translate([x, y, -1]) cylinder(h = 5, d = 3.4);
  }
}

onderdeel = "beide";   // "bak", "deksel" of "beide"
if (onderdeel != "deksel") bak();
if (onderdeel != "bak") translate([0, onderdeel == "beide" ? buiten_b + 10 : 0, 0]) deksel();

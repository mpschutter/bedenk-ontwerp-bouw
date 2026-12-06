// Bedenk. Ontwerp. Bouw. - project 33: Modulaire lichtwand
// Bord: UNO R3. Bibliotheken: Adafruit NeoPixel.
#include <Adafruit_NeoPixel.h>
const byte PIN=6; const uint16_t N=48;
Adafruit_NeoPixel pixels(N,PIN,NEO_GRB+NEO_KHZ800);
void setup(){pixels.begin(); pixels.setBrightness(35); pixels.clear(); pixels.show();}
void loop(){
 for(uint16_t k=0;k<256;k++){
  for(uint16_t i=0;i<N;i++){
   uint16_t tint=(uint16_t)((uint32_t)(k+i*5)*256UL);
   pixels.setPixelColor(i,pixels.ColorHSV(tint,200,180));
  }
  pixels.show(); delay(35);
 }
}
// Helderheidslimiet is geen vervanging voor elektrische beveiliging.

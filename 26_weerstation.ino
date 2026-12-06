// Bedenk. Ontwerp. Bouw. - project 26: Eigen weerstation
// Bord: UNO R3 of Nano. Bibliotheken: Adafruit SHT31 Library, Adafruit SSD1306, Adafruit GFX Library.
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include <Adafruit_SHT31.h>
Adafruit_SHT31 sensor=Adafruit_SHT31();
Adafruit_SSD1306 scherm(128,64,&Wire,-1);
void setup(){
 Wire.begin(); Serial.begin(9600);
 if(!scherm.begin(SSD1306_SWITCHCAPVCC,0x3C)) while(true) delay(100);
 if(!sensor.begin(0x44)){
  scherm.clearDisplay(); scherm.setTextColor(SSD1306_WHITE); scherm.setCursor(0,0);
  scherm.print("Sensor fout"); scherm.display(); while(true) delay(100);
 }
}
void loop(){
 float t=sensor.readTemperature(), h=sensor.readHumidity();
 scherm.clearDisplay(); scherm.setTextColor(SSD1306_WHITE); scherm.setTextSize(2); scherm.setCursor(0,0);
 if(isnan(t)||isnan(h)) scherm.print("Meetfout");
 else {scherm.print(t,1); scherm.println(" C"); scherm.println(); scherm.print(h,1); scherm.print(" %");}
 scherm.display(); delay(2000);
}

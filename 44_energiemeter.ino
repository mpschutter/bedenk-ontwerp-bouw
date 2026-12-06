// Project 44 - USB-energiemeter met INA219 en oled
#include <Wire.h>
#include <Adafruit_INA219.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
Adafruit_INA219 meter;                     // adres 0x40
Adafruit_SSD1306 scherm(128,64,&Wire,-1);
float mWh=0; unsigned long vorige=0;
void setup(){
  Serial.begin(9600);
  if(!meter.begin()){ Serial.println("INA219?"); while(true) delay(100); }
  if(!scherm.begin(SSD1306_SWITCHCAPVCC,0x3C)){ while(true) delay(100); }
  scherm.setTextColor(SSD1306_WHITE);
  vorige=millis();
}
void loop(){
  if(millis()-vorige<1000) return;
  unsigned long nu=millis(); float dt=(nu-vorige)/1000.0; vorige=nu;
  float U=meter.getBusVoltage_V();          // spanning aan de apparaatkant
  float I=meter.getCurrent_mA();
  float P=meter.getPower_mW();
  mWh+=P*dt/3600.0;                         // mW x s / 3600 = mWh
  scherm.clearDisplay(); scherm.setTextSize(1); scherm.setCursor(0,0);
  scherm.print(U,2); scherm.println(" V");
  scherm.print(I,0); scherm.println(" mA");
  scherm.print(P,0); scherm.println(" mW");
  scherm.setTextSize(2); scherm.setCursor(0,40);
  scherm.print(mWh,1); scherm.print(" mWh");
  scherm.display();
  Serial.print(U); Serial.print(';'); Serial.print(I); Serial.print(';'); Serial.println(P);
}

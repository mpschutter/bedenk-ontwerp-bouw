// Bedenk. Ontwerp. Bouw. - project 23: Ledmatrixklok
// Bord: UNO R3 of Nano. Bibliotheken: MD_Parola, MD_MAX72XX, RTClib.
// Project 23 - MAX7219 FC16 + DS3231; Uno R3
#include <Wire.h>
#include <RTClib.h>
#include <MD_Parola.h>
#include <MD_MAX72xx.h>
RTC_DS3231 rtc;
MD_Parola scherm(MD_MAX72XX::FC16_HW, 11, 13, 10, 4);
const bool SET_RTC = false; // Eenmalig true, upload, daarna false en opnieuw upload.
void setup(){
  Wire.begin(); scherm.begin(); scherm.setIntensity(2); scherm.displayClear();
  if(!rtc.begin()){scherm.print("RTC?"); while(true) delay(100);}
  if(SET_RTC) rtc.adjust(DateTime(F(__DATE__),F(__TIME__)));
  if(rtc.lostPower() && !SET_RTC){scherm.print("SET"); while(true) delay(100);}
}
void loop(){
  DateTime nu=rtc.now(); char tekst[8];
  snprintf(tekst,sizeof(tekst),"%02d:%02d",(int)nu.hour(),(int)nu.minute());
  scherm.setTextAlignment(PA_CENTER); scherm.print(tekst); delay(1000);
}

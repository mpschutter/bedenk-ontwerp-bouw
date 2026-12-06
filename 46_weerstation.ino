// Project 46 - wifi-weerstation, Arduino UNO R4 WiFi + BME280
#include <WiFiS3.h>
#include <Wire.h>
#include <Adafruit_BME280.h>
const char NETWERK[]="jouw-wifi";          // niet delen!
const char WACHTWOORD[]="geheim";
Adafruit_BME280 bme;
WiFiServer server(80);
float t=0, h=0, p=0; unsigned long vorige=0; bool eerste=true;
void setup(){
  Serial.begin(115200);
  Wire.begin();
  if(!bme.begin(0x77) && !bme.begin(0x76)){ Serial.println("BME280?"); while(true) delay(100); }
  while(WiFi.begin(NETWERK,WACHTWOORD)!=WL_CONNECTED){ Serial.print('.'); delay(5000); }
  delay(2000); Serial.println(); Serial.println(WiFi.localIP());  // open dit adres in je browser
  server.begin();
}
void loop(){
  if(eerste || millis()-vorige>=10000){
    eerste=false; vorige=millis();
    t=bme.readTemperature(); h=bme.readHumidity(); p=bme.readPressure()/100.0;
  }
  WiFiClient c=server.available();
  if(!c) return;
  unsigned long start=millis();
  while(c.connected() && millis()-start<1000){                 // lees het verzoek tot de lege regel
    if(c.available()){ String r=c.readStringUntil('\n'); if(r=="\r") break; }
  }
  c.println("HTTP/1.1 200 OK"); c.println("Content-Type: text/html; charset=utf-8");
  c.println("Connection: close"); c.println();
  c.print("<html><head><meta http-equiv='refresh' content='10'></head><body><h1>Mijn weerstation</h1>");
  c.print("<p>Temperatuur: "); c.print(t,1); c.print(" &deg;C</p><p>Luchtvochtigheid: "); c.print(h,0);
  c.print(" %</p><p>Luchtdruk: "); c.print(p,0); c.println(" hPa</p></body></html>");
  delay(5); c.stop();
}

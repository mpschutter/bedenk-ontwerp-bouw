// Project 43 - bureauventilator met hysterese
#include <OneWire.h>
#include <DallasTemperature.h>
const byte SENSOR=2, FAN=5;
const float AAN=30.0, UIT=27.0;           // graden Celsius
OneWire bus(SENSOR);
DallasTemperature sensor(&bus);
bool draait=false;
void setup(){
  digitalWrite(FAN,LOW); pinMode(FAN,OUTPUT);  // ventilator uit bij opstart
  Serial.begin(9600); sensor.begin();
}
void loop(){
  sensor.requestTemperatures();
  float t=sensor.getTempCByIndex(0);
  if(t==DEVICE_DISCONNECTED_C) draait=false;   // sensor los: veilig uit
  else if(t>AAN) draait=true;
  else if(t<UIT) draait=false;                 // ertussen: niets veranderen
  digitalWrite(FAN,draait?HIGH:LOW);
  Serial.print(t,1); Serial.println(draait?" C  aan":" C  uit");
  delay(1000);
}

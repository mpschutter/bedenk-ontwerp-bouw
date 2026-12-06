// Project 48 - theaterprop: magneet op de geheime plek opent de klep
#include <Servo.h>
const byte REED=2, RESET=3, LED=6, SERVO_PIN=9;
const byte DICHT=20, OPEN=80;              // servohoeken: eerst los testen
Servo grendel;
bool geopend=false, raw=HIGH, stabiel=HIGH; unsigned long wijzig=0;
void zetDicht(){ grendel.write(DICHT); digitalWrite(LED,LOW); geopend=false; }
void setup(){
  pinMode(REED,INPUT_PULLUP); pinMode(RESET,INPUT_PULLUP); pinMode(LED,OUTPUT);
  grendel.write(DICHT); grendel.attach(SERVO_PIN); zetDicht();
}
void loop(){
  bool r=digitalRead(REED);
  if(r!=raw){ raw=r; wijzig=millis(); }
  if(r!=stabiel && millis()-wijzig>=30){     // 30 ms ontdendering
    stabiel=r;
    if(r==LOW && !geopend){ digitalWrite(LED,HIGH); grendel.write(OPEN); geopend=true; }
  }
  if(geopend && digitalRead(RESET)==LOW){    // eerst klep dichtdoen, dan reset
    delay(500); zetDicht();
  }
}

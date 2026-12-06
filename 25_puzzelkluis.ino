// Bedenk. Ontwerp. Bouw. - project 25: Elektronische puzzelkluis
// Bord: UNO R3. Bibliotheken: Servo (zit al in de IDE).
// Project 25 - drie knoppen en een servo, test hoeken zonder grendel.
#include <Servo.h>
Servo slot;
const byte knop[3]={2,3,4}, code[3]={0,2,1};
const byte LED=6, SERVO=9, DICHT=30, OPEN=75;
byte pos=0; bool geopend=false;
bool vorige[3]={HIGH,HIGH,HIGH}, stabiel[3]={HIGH,HIGH,HIGH};
unsigned long wijzig[3]={0,0,0};
void setup(){
 for(byte i=0;i<3;i++) pinMode(knop[i],INPUT_PULLUP);
 pinMode(LED,OUTPUT); slot.write(DICHT); slot.attach(SERVO);
}
void loop(){
 for(byte i=0;i<3;i++){
  bool r=digitalRead(knop[i]);
  if(r!=vorige[i]){vorige[i]=r; wijzig[i]=millis();}
  if(r!=stabiel[i] && millis()-wijzig[i]>=30){
   stabiel[i]=r;
   if(r==LOW){
    if(geopend){ // Alleen knop 1 sluit; controleer eerst dat de klep vrij is.
     if(i==0){geopend=false; pos=0; slot.write(DICHT); digitalWrite(LED,LOW);}
    }else if(i==code[pos]){
     if(++pos==3){slot.write(OPEN); geopend=true; pos=0; digitalWrite(LED,HIGH);}
    }else pos=(i==code[0])?1:0;
   }
  }
 }
}

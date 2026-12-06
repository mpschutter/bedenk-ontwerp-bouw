// Bedenk. Ontwerp. Bouw. - project 35: Bestuurbare terreinwagen
// Bord: UNO R3 of Nano. Bibliotheken: IRremote.
#include <IRremote.hpp> // Arduino-IRremote 4.x
const byte STBY=9, PWM_A=5, PWM_B=6, A1P=4,A2P=7,B1P=8,B2P=12;
const byte VOOR=0x18,ACHTER=0x52,LINKS=0x08,RECHTS=0x5A; // voorbeeld, vervang na uitlezen
const int SNEL=90; unsigned long laatst=0; byte cmd=0; bool geldig=false;
void motor(int a,int b){
 static int pa=999,pb=999; if(a==pa && b==pb) return; pa=a; pb=b;
 digitalWrite(STBY,LOW);
 digitalWrite(A1P,a>0); digitalWrite(A2P,a<0); analogWrite(PWM_A,abs(a));
 digitalWrite(B1P,b>0); digitalWrite(B2P,b<0); analogWrite(PWM_B,abs(b));
 if(a||b) digitalWrite(STBY,HIGH);
}
void setup(){
 digitalWrite(STBY,LOW); pinMode(STBY,OUTPUT);
 const byte uitgangen[]={PWM_A,PWM_B,A1P,A2P,B1P,B2P};
 for(byte i=0;i<6;i++) pinMode(uitgangen[i],OUTPUT);
 motor(0,0); Serial.begin(9600); IrReceiver.begin(2,DISABLE_LED_FEEDBACK);
}
void loop(){
 if(IrReceiver.decode()){
  auto &d=IrReceiver.decodedIRData;
  if(d.protocol==NEC){
   if(d.flags & IRDATA_FLAGS_IS_REPEAT){if(geldig) laatst=millis();}
   else {
    cmd=d.command; Serial.println(cmd,HEX);
    geldig=(cmd==VOOR||cmd==ACHTER||cmd==LINKS||cmd==RECHTS);
    if(geldig) laatst=millis();
   }
  }else geldig=false;
  IrReceiver.resume();
 }
 if(!geldig || millis()-laatst>350){geldig=false; motor(0,0); return;}
 if(cmd==VOOR) motor(SNEL,SNEL); else if(cmd==ACHTER) motor(-SNEL,-SNEL);
 else if(cmd==LINKS) motor(0,SNEL); else if(cmd==RECHTS) motor(SNEL,0);
}

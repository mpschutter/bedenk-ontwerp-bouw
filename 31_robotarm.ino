// Bedenk. Ontwerp. Bouw. - project 31: Robotarm
// Bord: UNO R3. Bibliotheken: Servo.
#include <Servo.h>
Servo basis,arm;
int a=90,b=90; unsigned long laatst=0;
int stap(int nu,int doel){return nu+(doel>nu?1:doel<nu?-1:0);}
void setup(){basis.write(a); arm.write(b); basis.attach(9); arm.attach(10);}
void loop(){
 if(millis()-laatst<25) return; laatst=millis();
 // Voorbeeldgrenzen: bepaal veilige hoeken eerst zonder mechaniek.
 int doelA=map(analogRead(A0),0,1023,45,135);
 int doelB=map(analogRead(A1),0,1023,60,120);
 a=stap(a,doelA); b=stap(b,doelB); basis.write(a); arm.write(b);
}

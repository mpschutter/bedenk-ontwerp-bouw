// Bedenk. Ontwerp. Bouw. - project 36: Elektronische flipperkast
// Bord: UNO R3. Bibliotheken: TM1637 (van Avishay Orpaz).
#include <TM1637Display.h>
TM1637Display scherm(10,11);
const byte ingang[4]={2,3,4,8}, led[3]={5,6,7};
const int punten[3]={10,20,50};
bool raw[4],stable[4]; unsigned long wijzig[4]={0}, licht[3]={0};
int score=0;
void setup(){
 for(byte i=0;i<4;i++){pinMode(ingang[i],INPUT_PULLUP);raw[i]=stable[i]=digitalRead(ingang[i]);}
 for(byte i=0;i<3;i++) pinMode(led[i],OUTPUT);
 scherm.setBrightness(2); scherm.showNumberDec(0,false);
}
void loop(){
 unsigned long nu=millis();
 for(byte i=0;i<4;i++){
  bool r=digitalRead(ingang[i]); if(r!=raw[i]){raw[i]=r; wijzig[i]=nu;}
  if(r!=stable[i] && nu-wijzig[i]>=25){
   stable[i]=r;
   if(r==LOW){
    if(i==3) score=0; else {score=min(9999,score+punten[i]); licht[i]=nu; digitalWrite(led[i],HIGH);}
    scherm.showNumberDec(score,false);
   }
  }
 }
 for(byte i=0;i<3;i++) if(nu-licht[i]>=200) digitalWrite(led[i],LOW);
}

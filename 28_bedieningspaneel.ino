// Bedenk. Ontwerp. Bouw. - project 28: Programmeerbaar bedieningspaneel
// Bord: UNO R4 WiFi. Bibliotheken: Keyboard.
#include <Keyboard.h>
const byte EN=8, LED=9;
bool raw[6], stable[6]; unsigned long wijzig[6];
bool wasAan=false;
void setup(){
 pinMode(EN,INPUT_PULLUP); pinMode(LED,OUTPUT);
 for(byte i=0;i<6;i++){
  pinMode(i+2,INPUT_PULLUP); raw[i]=stable[i]=digitalRead(i+2); wijzig[i]=millis();
 }
 Keyboard.begin();
}
void loop(){
 bool aan=digitalRead(EN)==LOW; digitalWrite(LED,aan);
 for(byte i=0;i<6;i++){
  bool r=digitalRead(i+2);
  if(aan!=wasAan){raw[i]=stable[i]=r; wijzig[i]=millis();}
  if(r!=raw[i]){raw[i]=r; wijzig[i]=millis();}
  if(r!=stable[i] && millis()-wijzig[i]>=30){
   stable[i]=r; if(aan && r==LOW) Keyboard.write('1'+i);
  }
 }
 if(!aan && wasAan) Keyboard.releaseAll(); wasAan=aan;
}

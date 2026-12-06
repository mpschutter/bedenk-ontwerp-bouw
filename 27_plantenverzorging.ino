// Bedenk. Ontwerp. Bouw. - project 27: Slimme plantenverzorging
// Bord: UNO R3. Bibliotheken: geen.
// Voorbeeldwaarde aanpassen. Bevestigingsknop, maximaal 2 s, 30 min rust.
const byte POMP=5, KNOP=2, PROBE=A0;
const int DROOG=750,NAT=350; // Vervang door eigen meetwaarden; richting mag omgekeerd.
const unsigned long PULS=2000UL, RUST=1800000UL;
bool aan=false, ooit=false, raw=HIGH, stable=HIGH;
unsigned long wijzig=0,start=0,einde=0;
void setup(){
 digitalWrite(POMP,LOW); pinMode(POMP,OUTPUT); pinMode(KNOP,INPUT_PULLUP);
 Serial.begin(9600); raw=stable=digitalRead(KNOP);
}
void loop(){
 unsigned long nu=millis();
 if(aan && nu-start>=PULS){digitalWrite(POMP,LOW); aan=false; einde=nu; ooit=true;}
 bool r=digitalRead(KNOP);
 if(r!=raw){raw=r; wijzig=nu;}
 if(r!=stable && nu-wijzig>=40){
  stable=r; int v=analogRead(PROBE); Serial.println(v);
  bool geldig=(v>20 && v<1000 && abs(DROOG-NAT)>100);
  // 80% van weg tussen nat en droog.
  int grens=NAT+(DROOG-NAT)*8/10;
  bool droog=(DROOG>NAT)?v>=grens:v<=grens;
  if(r==LOW && geldig && droog && !aan && (!ooit || nu-einde>=RUST)){
   digitalWrite(POMP,HIGH); aan=true; start=nu;
  }
 }
}
// Software kan een losgeraakte sensor niet betrouwbaar herkennen; alleen onder toezicht.

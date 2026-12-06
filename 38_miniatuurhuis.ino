// Bedenk. Ontwerp. Bouw. - project 38: Slim miniatuurhuis
// Bord: UNO R3. Bibliotheken: geen.
const byte LICHT=A0,KNOP=2,DEUR=3;
const byte PORTIEK=5,KAMER=6,ALARM=7;
bool donker=false,kameraan=false,raw=HIGH,stable=HIGH; unsigned long wijzig=0;
void setup(){
 pinMode(KNOP,INPUT_PULLUP);pinMode(DEUR,INPUT_PULLUP);
 pinMode(PORTIEK,OUTPUT);pinMode(KAMER,OUTPUT);pinMode(ALARM,OUTPUT);
 raw=stable=digitalRead(KNOP);
}
void loop(){
 int v=analogRead(LICHT);
 if(v<300) donker=true; if(v>380) donker=false;
 digitalWrite(PORTIEK,donker); digitalWrite(ALARM,digitalRead(DEUR)==HIGH);
 bool r=digitalRead(KNOP); if(r!=raw){raw=r;wijzig=millis();}
 if(r!=stable && millis()-wijzig>=30){stable=r; if(r==LOW) kameraan=!kameraan;}
 digitalWrite(KAMER,kameraan);
}

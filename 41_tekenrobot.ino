// Project 41 - tekenrobot: twee 28BYJ-48 + ULN2003, servo voor de stift
#include <Servo.h>
const byte L[4]={8,9,10,11}, R[4]={4,5,6,7};
const byte SERVO_PIN=3, OP=90, NEER=40;   // stifthoeken: eerst los testen
const float STAP_PER_MM=10.87;            // 2048 / (pi x 60)
const int DRAAI90=1263;                   // stappen per wiel voor 90 graden
const byte FASE[4][4]={{1,1,0,0},{0,1,1,0},{0,0,1,1},{1,0,0,1}};
Servo pen; int fl=0, fr=0;
void zet(const byte *p,int f){for(byte i=0;i<4;i++) digitalWrite(p[i],FASE[f][i]);}
void uit(){for(byte i=0;i<4;i++){digitalWrite(L[i],LOW); digitalWrite(R[i],LOW);}}
// dl, dr: +1 of -1 per stap; rechter motor is gespiegeld gemonteerd
void stappen(long n,int dl,int dr){
  for(long k=0;k<n;k++){
    fl=(fl+dl+4)%4; fr=(fr+dr+4)%4; zet(L,fl); zet(R,fr);
    delayMicroseconds(2500);
  }
  uit();                                  // spoelen uit: motor blijft koel
}
void rechtdoor(float mm){stappen((long)(mm*STAP_PER_MM+0.5),1,-1);}
void linksom(){stappen(DRAAI90,-1,-1);}
void setup(){
  for(byte i=0;i<4;i++){pinMode(L[i],OUTPUT); pinMode(R[i],OUTPUT);}
  uit(); pen.write(OP); pen.attach(SERVO_PIN); delay(2000);
  pen.write(NEER); delay(300);
  for(byte z=0;z<4;z++){rechtdoor(100); linksom();}  // vierkant 100 mm
  pen.write(OP);
}
void loop(){}

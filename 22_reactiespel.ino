// Vierknops-reactiespel - Arduino Uno R3
const byte knoppen[] = {2,3,4,5};
const byte leds[] = {6,7,8,9};

void setup() {
  for (byte i=0; i<4; i++) {
    pinMode(knoppen[i], INPUT_PULLUP);
    pinMode(leds[i], OUTPUT);
  }
  pinMode(LED_BUILTIN, OUTPUT);
  Serial.begin(9600); // reactietijd in de seriële monitor
  randomSeed(analogRead(A0)); // A0 niet aansluiten
}

int leesKnop() {
  int keuze = -1;
  for (byte i=0; i<4; i++) {
    if (digitalRead(knoppen[i]) == LOW) {
      if (keuze != -1) return -2; // meerdere
      keuze = i;
    }
  }
  return keuze;
}

void flits(byte pin, byte keer) {
  for (byte k=0; k<keer; k++) {
    digitalWrite(pin, HIGH); delay(150);
    digitalWrite(pin, LOW); delay(150);
  }
}

void loop() {
  while (leesKnop() != -1) delay(10);
  unsigned long wacht = millis();
  unsigned long duur = random(700, 2201);
  while (millis()-wacht < duur) {
    if (leesKnop() != -1) { flits(LED_BUILTIN, 1); return; } // te vroeg
    delay(5);
  }
  byte doel = random(4);
  digitalWrite(leds[doel], HIGH);
  unsigned long start = millis(), tijd = 0;
  int keuze = -1;
  while (millis()-start < 2000) {
    keuze = leesKnop();
    if (keuze != -1) {
      tijd = millis() - start; // reactietijd
      delay(20); // eenvoudige ontdendering
      keuze = leesKnop();
      if (keuze != -1) break;
    }
  }
  digitalWrite(leds[doel], LOW);
  if (keuze == doel) {
    Serial.print("Reactietijd: ");
    Serial.print(tijd);
    Serial.println(" ms");
    flits(leds[doel], 2); // goed: doel-led knippert twee keer
  } else {
    flits(LED_BUILTIN, 1); // fout of te laat
  }
  delay(250);
}

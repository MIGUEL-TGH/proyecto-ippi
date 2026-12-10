/*
  WHILE 02 · Mientras toques, parpadea
  ------------------------------------------------------------------
  Aquí no sabemos cuántas vueltas habrá: depende de ti.

  Conexión (con el USB desconectado): un cable jumper con un extremo en
  el pin 2. El otro extremo es tu «botón»: lo tocas en GND o lo dejas
  suelto. Si tienes un botón, ponlo entre el pin 2 y GND.

      suelto        = HIGH
      tocando GND   = LOW

  Mientras toques GND, el LED «L» de la placa parpadea rápido.
  Mira también el Monitor Serie (9600).
*/

const int PIN_BOTON = 2;
const int PIN_LED = 13;

void setup() {
  pinMode(PIN_BOTON, INPUT_PULLUP);
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  while (digitalRead(PIN_BOTON) == LOW) {
    Serial.println("  Dentro del while");
    digitalWrite(PIN_LED, HIGH);
    delay(100);
    digitalWrite(PIN_LED, LOW);
    delay(100);
  }

  Serial.println("Fuera del while");
  delay(500);
}

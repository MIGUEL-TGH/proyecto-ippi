/*
  IF 06 · Un if que mira el mundo (botón hecho con un cable)
  ------------------------------------------------------------------
  Ahora la condición no depende de lo que escribes, sino de un pin.

  Conexión (con el USB desconectado): un cable jumper con un extremo en
  el pin 2. El otro extremo es tu «botón»: lo tocas en GND o lo dejas
  suelto en el aire. Si tienes un botón, ponlo entre el pin 2 y GND.

  Con INPUT_PULLUP el pin se lee:
      suelto (sin presionar) = HIGH
      tocando GND            = LOW      <- al revés de lo que uno espera

  Verás el resultado en el LED «L» de la placa y en el Monitor Serie (9600).
*/

const int PIN_BOTON = 2;
const int PIN_LED = 13;

void setup() {
  pinMode(PIN_BOTON, INPUT_PULLUP);
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  if (digitalRead(PIN_BOTON) == LOW) {
    digitalWrite(PIN_LED, HIGH);
    Serial.println("Tocando GND (presionado): LED encendido");
  } else {
    digitalWrite(PIN_LED, LOW);
    Serial.println("Suelto: LED apagado");
  }

  delay(500);
}

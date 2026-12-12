/*
  FOR 06 · Luces que corren (el for recorre pines)
  ------------------------------------------------------------------
  La variable del for puede ser el NÚMERO DE PIN: así una sola línea
  sirve para varios LED.

  Circuito: el semáforo de la Sesión 2 (rojo en el pin 8, amarillo en
  el 9 y verde en el 10, cada LED con su resistencia de 220 Ω).

  Las luces van 8 - 9 - 10 - 9 - 8 - 9 - 10...
*/

const int PRIMER_PIN = 8;
const int ULTIMO_PIN = 10;
const int ESPERA_MS = 300;

void setup() {
  for (int pin = PRIMER_PIN; pin <= ULTIMO_PIN; pin++) {
    pinMode(pin, OUTPUT);
  }
}

void loop() {
  // de ida
  for (int pin = PRIMER_PIN; pin <= ULTIMO_PIN; pin++) {
    digitalWrite(pin, HIGH);
    delay(ESPERA_MS);
    digitalWrite(pin, LOW);
  }

  // de regreso, sin repetir las orillas (para que no parpadeen doble)
  for (int pin = ULTIMO_PIN - 1; pin > PRIMER_PIN; pin--) {
    digitalWrite(pin, HIGH);
    delay(ESPERA_MS);
    digitalWrite(pin, LOW);
  }
}

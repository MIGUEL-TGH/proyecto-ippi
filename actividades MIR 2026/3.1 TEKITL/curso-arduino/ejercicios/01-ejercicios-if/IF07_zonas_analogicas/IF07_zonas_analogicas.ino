/*
  IF 07 · Zonas de un número que cambia (BAJO, MEDIO, ALTO)
  ------------------------------------------------------------------
  analogRead(A0) da un número de 0 a 1023 según el voltaje (0 a 5 V).
  Con else if lo repartimos en tres zonas.

  Conexión (con el USB desconectado): un cable jumper con un extremo en
  A0. El otro extremo va a UNO solo de estos lugares:
      GND    -> cerca de 0      (BAJO)
      3.3V   -> cerca de 675    (MEDIO)
      5V     -> cerca de 1023   (ALTO)
  Cuida de no unir nunca 5V con GND: eso es un cortocircuito.

  Si tienes un potenciómetro: sus extremos a 5V y GND, el centro a A0.
  Con A0 suelto, el número es cualquiera (el pin «flota»).

  Monitor Serie a 9600.
*/

const int PIN_ENTRADA = A0;

void setup() {
  Serial.begin(9600);
}

void loop() {
  int valor = analogRead(PIN_ENTRADA);

  Serial.print(valor);

  if (valor < 200) {
    Serial.println("  -> BAJO");
  } else if (valor < 850) {
    Serial.println("  -> MEDIO");
  } else {
    Serial.println("  -> ALTO");
  }

  delay(500);
}

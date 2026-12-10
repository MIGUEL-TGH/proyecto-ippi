/*
  WHILE 07 · do ... while (primero hace, luego pregunta)
  ------------------------------------------------------------------
      do {
        // esto se hace al menos UNA vez
      } while (condición);        <- lleva punto y coma al final

  Con while, la pregunta va ANTES: puede que no se haga ninguna vez.
  Con do-while, la pregunta va DESPUÉS: siempre se hace por lo menos una.

  Aquí sirve para pedir una clave: hay que pedirla al menos una vez.
  Clave: 1234. Al acertar, enciende el LED «L» (la puerta) 2 segundos.

  Cómo usarlo: Monitor Serie a 9600.
  Material: la placa y el cable USB.
*/

const long CLAVE = 1234;
const int PIN_LED = 13;

void setup() {
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  long intento;              // se declara afuera: la usa el while de abajo

  do {
    Serial.println("Escribe la clave");
    intento = leerNumero();
  } while (intento != CLAVE);

  Serial.println("Clave correcta: puerta abierta");
  digitalWrite(PIN_LED, HIGH);
  delay(2000);
  digitalWrite(PIN_LED, LOW);
  Serial.println("Puerta cerrada");
}

// Espera a que escribas un número y lo devuelve.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

/*
  WHILE 04 · Sigue intentando hasta adivinar
  ------------------------------------------------------------------
  Mientras el intento sea distinto del secreto, se pide otro.
  Si adivinas a la primera, el while no se hace ni una vez.

  Cómo usarlo: Monitor Serie a 9600, escribe un número y Enter.
  Material: la placa y el cable USB.
*/

const long SECRETO = 7;

void setup() {
  Serial.begin(9600);
}

void loop() {
  Serial.println();
  Serial.println("Adivina el numero (del 1 al 10)");

  long intento = leerNumero();
  int veces = 1;

  while (intento != SECRETO) {
    Serial.println("No es. Intenta otra vez");
    intento = leerNumero();
    veces++;
  }

  Serial.print("ADIVINASTE. Intentos: ");
  Serial.println(veces);
}

// Espera a que escribas un número y lo devuelve.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

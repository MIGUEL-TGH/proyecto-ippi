/*
  FOR 04 · La tabla de multiplicar que pidas
  ------------------------------------------------------------------
  La variable del for (i) sirve para hacer cuentas dentro de él:
  en cada vuelta vale un número distinto.

  Cómo usarlo: Monitor Serie a 9600, escribe un número y Enter.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);
  Serial.println("Escribe un numero y presiona Enter");
}

void loop() {
  long n = leerNumero();

  for (int i = 1; i <= 10; i++) {
    Serial.print(n);
    Serial.print(" x ");
    Serial.print(i);
    Serial.print(" = ");
    Serial.println(n * i);
  }
  Serial.println();
}

// Espera a que escribas un número. No hace falta entender esto todavía.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

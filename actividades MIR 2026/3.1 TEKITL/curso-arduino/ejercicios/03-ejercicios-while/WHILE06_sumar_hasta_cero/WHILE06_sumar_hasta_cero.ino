/*
  WHILE 06 · Sumar hasta que escribas 0
  ------------------------------------------------------------------
  El 0 es la señal para terminar. Como una caja registradora: anotas
  precios hasta que dices «ya».

  Cómo usarlo: Monitor Serie a 9600. Escribe un número, Enter, otro
  número, Enter... y al final 0.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);
}

void loop() {
  Serial.println();
  Serial.println("Escribe numeros para sumar. Escribe 0 para terminar");

  long total = 0;
  int cuantos = 0;
  long n = leerNumero();

  while (n != 0) {
    total = total + n;
    cuantos++;
    Serial.print("Llevas ");
    Serial.println(total);
    n = leerNumero();          // el siguiente: sin esta línea no terminaría
  }

  Serial.print("Total: ");
  Serial.print(total);
  Serial.print("   Numeros sumados: ");
  Serial.println(cuantos);
}

// Espera a que escribas un número y lo devuelve.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

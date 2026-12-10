/*
  FOR 03 · Contar hacia atrás y de dos en dos
  ------------------------------------------------------------------
  El AVANCE no siempre es sumar 1:

      i++       súmale 1
      i--       réstale 1
      i += 2    súmale 2

  Al contar hacia atrás también cambia la CONDICIÓN (>= en vez de <=).

  Cómo usarlo: Monitor Serie a 9600. Presiona RESET para repetir.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);

  // Cuenta regresiva
  for (int i = 10; i >= 1; i--) {
    Serial.println(i);
    delay(500);
  }
  Serial.println("Despegue!");

  // De 2 en 2
  Serial.println();
  Serial.println("De 2 en 2:");
  for (int i = 0; i <= 10; i += 2) {
    Serial.print(i);
    Serial.print(" ");
  }
  Serial.println();
}

void loop() {
}

/*
  FOR 07 · Un if dentro del for (juntar lo aprendido)
  ------------------------------------------------------------------
  El for recorre los números del 1 al 20 y el if revisa cada uno.

      i % 2   es el RESIDUO de dividir i entre 2.
              Si es 0, el número es par.

  Cómo usarlo: Monitor Serie a 9600. Presiona RESET para repetir.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);

  for (int i = 1; i <= 20; i++) {
    Serial.print(i);

    if (i % 2 == 0) {
      Serial.println(" es par");
    } else {
      Serial.println(" es impar");
    }
  }
}

void loop() {
}

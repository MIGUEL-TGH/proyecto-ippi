/*
  FOR 01 · Contar del 1 al 10
  ------------------------------------------------------------------
  El for repite un bloque un número de veces. Tiene tres partes,
  separadas por punto y coma:

      for ( INICIO ; CONDICIÓN ; AVANCE ) {
        // esto se repite
      }

      INICIO     se hace una sola vez, al empezar:   int i = 1
      CONDICIÓN  se pregunta antes de cada vuelta:   i <= 10
      AVANCE     se hace al terminar cada vuelta:    i++   (súmale 1 a i)

  Cuando la condición deja de ser verdadera, el for termina.

  Cómo usarlo: sube y abre el Monitor Serie (9600).
  Está en setup(), así que se hace UNA vez: para verlo de nuevo,
  presiona RESET.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);

  for (int i = 1; i <= 10; i++) {
    Serial.print("Vuelta numero ");
    Serial.println(i);
    delay(500);
  }

  Serial.println("Listo: el for termino");
}

void loop() {
}

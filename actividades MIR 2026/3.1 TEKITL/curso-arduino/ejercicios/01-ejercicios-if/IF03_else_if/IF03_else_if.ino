/*
  IF 03 · else if (varias opciones)
  ------------------------------------------------------------------
  Se pregunta en orden, de arriba hacia abajo. En cuanto UNA condición
  es verdadera, se hace su bloque y ya no se revisan las demás.
  El último else (sin condición) atrapa «todo lo demás».

  Cómo usarlo: Monitor Serie a 9600, escribe una calificación de 0 a 10
  (número entero) y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿qué sale con 10? ¿7? ¿6? ¿5?
*/

void setup() {
  Serial.begin(9600);
  Serial.println("Escribe tu calificacion (0 a 10) y presiona Enter");
}

void loop() {
  long calificacion = leerNumero();

  Serial.print(calificacion);

  if (calificacion >= 9) {
    Serial.println(" -> Excelente");
  } else if (calificacion >= 7) {
    Serial.println(" -> Bien");
  } else if (calificacion >= 6) {
    Serial.println(" -> Suficiente");
  } else {
    Serial.println(" -> Reprobado");
  }
}

// Espera a que escribas un número. No hace falta entender esto todavía.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

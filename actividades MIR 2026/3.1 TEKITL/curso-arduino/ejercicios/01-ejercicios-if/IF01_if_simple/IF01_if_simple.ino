/*
  IF 01 · El «if» más simple
  ------------------------------------------------------------------
  Un if es una pregunta:

      if (condición) {
        // esto se hace SOLO si la condición es verdadera
      }

  Si la condición es falsa, lo que está entre las llaves { } se salta.
  Lo que está fuera de las llaves se hace siempre.

  Cómo usarlo: sube el programa, abre el Monitor Serie (9600 baudios),
  escribe un número y presiona Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿qué sale si escribes 5? ¿y 10? ¿y 11?
*/

void setup() {
  Serial.begin(9600);
  Serial.println("Escribe un numero y presiona Enter");
}

void loop() {
  long numero = leerNumero();

  Serial.print("Escribiste: ");
  Serial.println(numero);

  if (numero > 10) {
    Serial.println("  -> Es mayor que 10");
  }

  Serial.println("  (esta linea sale siempre)");
}

// Espera a que escribas un número. No hace falta entender esto todavía.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

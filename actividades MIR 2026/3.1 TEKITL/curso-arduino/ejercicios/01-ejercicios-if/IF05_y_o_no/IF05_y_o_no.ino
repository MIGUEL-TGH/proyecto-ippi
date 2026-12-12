/*
  IF 05 · Juntar condiciones: Y, O, NO
  ------------------------------------------------------------------
      &&   «y»    verdadero solo si LAS DOS son verdaderas
      ||   «o»    verdadero si AL MENOS UNA es verdadera
      !    «no»   voltea: lo verdadero se vuelve falso y al revés

  Aquí hay tres if SEPARADOS: se revisan los tres, y pueden salir
  varios mensajes (o ninguno). Compáralo con el else if del IF 03.

  Cómo usarlo: Monitor Serie a 9600, escribe una edad y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿qué sale con 16? ¿con 10? ¿con 30?
*/

void setup() {
  Serial.begin(9600);
  Serial.println("Escribe una edad y presiona Enter");
}

void loop() {
  long edad = leerNumero();

  Serial.println();
  Serial.print("Edad: ");
  Serial.println(edad);

  if (edad >= 15 && edad <= 18) {
    Serial.println("  Y  -> Edad de preparatoria");
  }

  if (edad < 12 || edad > 60) {
    Serial.println("  O  -> Entrada con descuento");
  }

  if (!(edad >= 18)) {
    Serial.println("  NO -> Eres menor de edad");
  }

  Serial.println("  (listo)");
}

// Espera a que escribas un número. No hace falta entender esto todavía.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

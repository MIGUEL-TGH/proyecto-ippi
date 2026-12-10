/*
  WHILE 03 · ¿En cuántas semanas junto 500?
  ------------------------------------------------------------------
  No sabemos cuántas vueltas serán: depende de cuánto ahorres.
  Se repite mientras todavía no juntes la meta.

  Cómo usarlo: Monitor Serie a 9600, escribe cuánto ahorras por semana
  (un número entero mayor que 0) y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿cuántas semanas con 100? ¿y con 150?
*/

const long META = 500;

void setup() {
  Serial.begin(9600);
}

void loop() {
  Serial.println();
  Serial.println("Cuanto ahorras cada semana?");
  long cadaSemana = leerNumero();

  long ahorro = 0;
  int semanas = 0;

  while (ahorro < META) {
    ahorro = ahorro + cadaSemana;
    semanas++;
    Serial.print("Semana ");
    Serial.print(semanas);
    Serial.print(": llevas ");
    Serial.println(ahorro);
  }

  Serial.print("Juntaste la meta en ");
  Serial.print(semanas);
  Serial.println(" semanas");
}

// Espera a que escribas un número y lo devuelve.
// Fíjate: ¡ya puedes entender este while!
long leerNumero() {
  while (Serial.available() == 0) {
    // mientras no haya llegado nada, no hace nada: solo espera
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

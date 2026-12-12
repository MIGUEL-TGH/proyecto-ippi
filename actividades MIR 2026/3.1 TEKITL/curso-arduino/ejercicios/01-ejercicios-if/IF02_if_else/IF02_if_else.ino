/*
  IF 02 · if ... else («si... si no...»)
  ------------------------------------------------------------------
      if (condición) {
        // se hace si es verdadera
      } else {
        // se hace si es falsa
      }

  Siempre se ejecuta uno de los dos caminos, nunca los dos.

  El ejemplo es un termostato de mentira: escribes la temperatura y la
  placa enciende o apaga su LED «L» (pin 13), como si fuera un ventilador.

  Cómo usarlo: Monitor Serie a 9600, escribe un número y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿qué pasa con 29? ¿y con 30?
*/

const int PIN_LED = 13;          // el LED que ya trae la placa

void setup() {
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
  Serial.println("Escribe la temperatura y presiona Enter");
}

void loop() {
  long temperatura = leerNumero();

  if (temperatura >= 30) {
    digitalWrite(PIN_LED, HIGH);
    Serial.println("Hace calor: enciendo el ventilador (LED)");
  } else {
    digitalWrite(PIN_LED, LOW);
    Serial.println("Esta fresco: apago el ventilador (LED)");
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

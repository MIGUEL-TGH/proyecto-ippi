/*
  WHILE 05 · No avanza hasta que el dato sea válido
  ------------------------------------------------------------------
  Un uso muy común del while: volver a preguntar mientras la respuesta
  esté mal.

  Pide un número del 1 al 10 y hace parpadear el LED «L» esa cantidad
  de veces.

  Cómo usarlo: Monitor Serie a 9600, escribe un número y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿qué pasa si escribes 25?
*/

const int PIN_LED = 13;

void setup() {
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  Serial.println();
  Serial.println("Escribe un numero del 1 al 10");
  long n = leerNumero();

  while (n < 1 || n > 10) {
    Serial.println("Ese no vale. Del 1 al 10, por favor");
    n = leerNumero();
  }

  Serial.print("Gracias. Parpadeos: ");
  Serial.println(n);

  int hechos = 0;
  while (hechos < n) {
    digitalWrite(PIN_LED, HIGH);
    delay(300);
    digitalWrite(PIN_LED, LOW);
    delay(300);
    hechos++;
  }
}

// Espera a que escribas un número y lo devuelve.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

/*
  FOR 05 · Ir sumando (el «acumulador»)
  ------------------------------------------------------------------
  Escribe 5 y la placa calcula 1 + 2 + 3 + 4 + 5.

  La variable «total» nace ANTES del for, para que no se borre en cada
  vuelta y para poder usarla DESPUÉS.

  Cómo usarlo: Monitor Serie a 9600, escribe un número (de 1 a 100) y Enter.
  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿cuánto sale con 5? ¿y con 0?
*/

void setup() {
  Serial.begin(9600);
  Serial.println("Escribe un numero y presiona Enter");
}

void loop() {
  long n = leerNumero();
  long total = 0;

  for (long i = 1; i <= n; i++) {
    total = total + i;
    Serial.print("i = ");
    Serial.print(i);
    Serial.print("   total = ");
    Serial.println(total);
  }

  Serial.print("La suma de 1 a ");
  Serial.print(n);
  Serial.print(" es ");
  Serial.println(total);
  Serial.println();
}

// Espera a que escribas un número. No hace falta entender esto todavía.
long leerNumero() {
  while (Serial.available() == 0) {
  }
  String texto = Serial.readStringUntil('\n');
  texto.trim();
  return texto.toInt();
}

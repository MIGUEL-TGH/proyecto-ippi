/*
  IF 04 · Las comparaciones (adivina el número)
  ------------------------------------------------------------------
  Una condición es una comparación que da VERDADERO (1) o FALSO (0).

      ==  es igual a            !=  es distinto de
      >   mayor que             <   menor que
      >=  mayor o igual         <=  menor o igual

  ¡Ojo!   =  GUARDA un valor.     ==  PREGUNTA si son iguales.

  Cómo usarlo: Monitor Serie a 9600, escribe un número y Enter.
  El número secreto es 7.
  Material: la placa y el cable USB.
*/

const long SECRETO = 7;

void setup() {
  Serial.begin(9600);
  Serial.println("Adivina el numero secreto (escribe y presiona Enter)");
}

void loop() {
  long n = leerNumero();

  Serial.println();
  Serial.print("Escribiste ");
  Serial.println(n);

  // Cada comparación se puede imprimir: 1 = verdadero, 0 = falso
  Serial.print("  n == 7  da ");  Serial.println(n == SECRETO);
  Serial.print("  n != 7  da ");  Serial.println(n != SECRETO);
  Serial.print("  n >  7  da ");  Serial.println(n > SECRETO);
  Serial.print("  n <  7  da ");  Serial.println(n < SECRETO);
  Serial.print("  n >= 7  da ");  Serial.println(n >= SECRETO);
  Serial.print("  n <= 7  da ");  Serial.println(n <= SECRETO);

  if (n == SECRETO) {
    Serial.println("ADIVINASTE");
  } else if (n > SECRETO) {
    Serial.println("Te pasaste");
  } else {
    Serial.println("Te falto");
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

/*
  IF 08 · Un if dentro de otro if (cajero automático)
  ------------------------------------------------------------------
  El if de adentro solo se revisa si el de afuera fue verdadero.
  Primero se pide la clave; solo si es correcta se pregunta cuánto retirar.

  Cómo usarlo: Monitor Serie a 9600. Clave: 1234. Saldo inicial: 500.
  Material: la placa y el cable USB.
*/

const long CLAVE = 1234;
long saldo = 500;                 // cambia cada vez que retiras

void setup() {
  Serial.begin(9600);
}

void loop() {
  Serial.println();
  Serial.println("Escribe tu clave");
  long clave = leerNumero();

  if (clave == CLAVE) {
    Serial.println("Cuanto quieres retirar?");
    long retiro = leerNumero();

    if (retiro > 0 && retiro <= saldo) {
      saldo = saldo - retiro;
      Serial.print("Retiro hecho. Te quedan: ");
      Serial.println(saldo);
    } else {
      Serial.print("No se puede. Tienes: ");
      Serial.println(saldo);
    }

  } else {
    Serial.println("Clave incorrecta");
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

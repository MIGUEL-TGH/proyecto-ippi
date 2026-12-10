/*
  FOR 02 · Parpadear exactamente 5 veces
  ------------------------------------------------------------------
  Sin for habría que escribir cinco veces las mismas cuatro líneas.
  Con for se escriben una vez y se dice cuántas veces repetirlas.

  El LED «L» de la placa (pin 13) parpadea 5 veces, descansa
  2 segundos y vuelve a empezar (porque loop() se repite siempre).

  Material: la placa y el cable USB.

  Antes de subir, adivina: ¿cuántos parpadeos hay entre pausa y pausa
  si cambias VECES por 3?
*/

const int PIN_LED = 13;
const int VECES = 5;

void setup() {
  pinMode(PIN_LED, OUTPUT);
}

void loop() {
  for (int i = 1; i <= VECES; i++) {
    digitalWrite(PIN_LED, HIGH);
    delay(300);
    digitalWrite(PIN_LED, LOW);
    delay(300);
  }

  delay(2000);          // pausa larga, ya fuera del for
}

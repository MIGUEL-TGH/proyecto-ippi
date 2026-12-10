/*
  WHILE 08 · Repetir durante un tiempo
  ------------------------------------------------------------------
  millis() dice cuántos milisegundos lleva encendida la placa.
  Guardamos la hora de salida y repetimos mientras no hayan pasado
  3 segundos:

      ahora - inicio  =  tiempo que ha pasado

  El LED «L» parpadea 3 segundos, descansa 2 y vuelve a empezar.
  Monitor Serie a 9600.
  Material: la placa y el cable USB.

  Antes de subir, adivina: si cada parpadeo dura 200 ms, ¿cuántos
  caben en 3 segundos?
*/

const int PIN_LED = 13;
const unsigned long DURACION = 3000;     // milisegundos

void setup() {
  pinMode(PIN_LED, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  Serial.println("Parpadeando 3 segundos...");

  unsigned long inicio = millis();
  int parpadeos = 0;

  while (millis() - inicio < DURACION) {
    digitalWrite(PIN_LED, HIGH);
    delay(100);
    digitalWrite(PIN_LED, LOW);
    delay(100);
    parpadeos++;
  }

  Serial.print("Parpadeos: ");
  Serial.println(parpadeos);
  delay(2000);
}

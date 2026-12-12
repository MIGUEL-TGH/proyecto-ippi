/*
  WHILE 01 · Contar del 1 al 10
  ------------------------------------------------------------------
  while significa «mientras»: repite el bloque MIENTRAS la condición
  sea verdadera.

      while (condición) {
        // esto se repite
      }

  Para contar hacen falta las mismas tres cosas que en el for, pero
  cada una en su lugar:

      int i = 1;          INICIO     antes del while
      while (i <= 10) {   CONDICIÓN  entre los paréntesis
        ...
        i++;              AVANCE     dentro del bloque
      }

  Si olvidas el avance, el while no termina nunca.

  Cómo usarlo: Monitor Serie a 9600. Presiona RESET para repetir.
  Material: la placa y el cable USB.
*/

void setup() {
  Serial.begin(9600);

  int i = 1;

  while (i <= 10) {
    Serial.print("Vuelta numero ");
    Serial.println(i);
    delay(500);
    i++;
  }

  Serial.println("Listo: el while termino");
}

void loop() {
}

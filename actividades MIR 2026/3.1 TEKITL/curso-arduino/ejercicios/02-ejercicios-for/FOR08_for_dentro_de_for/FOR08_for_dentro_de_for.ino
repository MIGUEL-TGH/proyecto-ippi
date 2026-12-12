/*
  FOR 08 · Un for dentro de otro for (dibujar con asteriscos)
  ------------------------------------------------------------------
  Por CADA vuelta del for de afuera, el de adentro se hace completo.

      el de afuera cuenta las FILAS
      el de adentro dibuja los asteriscos de ESA fila

  Cómo usarlo: Monitor Serie a 9600. Presiona RESET para repetir.
  Material: la placa y el cable USB.

  Antes de subir, dibuja en tu cuaderno lo que crees que va a salir.
*/

void setup() {
  Serial.begin(9600);

  for (int fila = 1; fila <= 5; fila++) {
    for (int columna = 1; columna <= fila; columna++) {
      Serial.print("*");
    }
    Serial.println();       // se acabó la fila: baja de renglón
  }
}

void loop() {
}

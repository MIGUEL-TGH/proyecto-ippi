# Ejercicios · El ciclo `while`

**Guía de práctica para el instructor**
**Prácticas y tiempos estimados (120 min):** idea 15 · WHILE01 contar 10 · WHILE02 mientras toques 15 · WHILE03 ahorro 15 · WHILE04 adivina 10 · WHILE05 número válido 15 · WHILE06 sumar hasta cero 10 · WHILE07 `do`…`while` 15 · WHILE08 por tiempo 10 · cierre 5. Los tiempos son una estimación sin probar; anota los reales en la tabla del final.
**Sketches:** `curso-arduino/ejercicios/03-ejercicios-while/` (`WHILE01` a `WHILE08`, un solo `.ino` por carpeta)
**Ideas nuevas:** repetir **mientras** se cumpla una condición; ciclos en los que **no se sabe cuántas vueltas** habrá; esperar a que pase algo; volver a preguntar hasta que el dato sea válido; `do`…`while`; repetir durante un tiempo con `millis()`.
**Cuándo usarlos:** después de los ejercicios de `if` (`../01-ejercicios-if/`) y de `for` (`../02-ejercicios-for/`). En el curso, `while` aparece en la **Sesión 8** (la barrera automática espera a que el paso quede libre).

## Materiales

| Cantidad | Material | Se usa en |
|---|---|---|
| 1 | Placa UNO y cable USB | Todos |
| 1 | Cable jumper macho-macho | WHILE02 |
| 1 | *Opcional:* un botón | WHILE02 |

## La idea (15 min, en el pizarrón)

1. **`while` significa «mientras».** «Mientras llueva, no salgo.»
2. **Cómo funciona:** pregunta → si es **sí**, hace el bloque y **vuelve a preguntar** → si es **no**, sigue con lo de abajo.
3. **¿`for` o `while`?** Si sabes **cuántas veces**, `for`. Si depende de que **pase algo**, `while`.
4. **Algo tiene que cambiar la respuesta**, dentro del bloque o afuera (un botón, el reloj). Si nada cambia, el `while` no termina nunca.
5. Son las mismas tres piezas del `for`, en otro lugar:

```text
for (int i = 1; i <= 10; i++) {          int i = 1;            ← inicio
  ...                                    while (i <= 10) {     ← condición
}                                          ...
                                           i++;                ← avance
                                         }
```

**Prueba de escritorio** (con la meta de 500, ahorrando 150 por semana):

| Vuelta | `ahorro` al preguntar | ¿`ahorro < 500`? | `ahorro` después | `semanas` |
|---|---|---|---|---|
| 1 | 0 | sí | 150 | 1 |
| 2 | 150 | sí | 300 | 2 |
| 3 | 300 | sí | 450 | 3 |
| 4 | 450 | sí | 600 | 4 |
| — | 600 | **no** | el `while` termina | — |

**Actividad sin placa (opcional):** «mientras yo tenga la mano levantada, aplaudan». Nadie sabe cuántos aplausos serán: eso es un `while`.

## Cómo trabajar cada ejercicio

Siempre igual: **leer → adivinar y anotar → subir → comparar → hacer un reto.** El Monitor Serie va a **9600**. En los que piden un número, escribirlo y presionar **Enter**.

La función `leerNumero()` que venía en los ejercicios de `if` y `for` **ya se puede explicar hoy**: `while (Serial.available() == 0) { }` significa «mientras no haya llegado nada, espera».

---

## WHILE01 · Contar del 1 al 10 (≈10 min)

### Idea de la práctica

El mismo conteo de FOR01, escrito con `while`, para ver dónde queda cada pieza.

### Código

```cpp
int i = 1;

while (i <= 10) {
  Serial.print("Vuelta numero ");
  Serial.println(i);
  delay(500);
  i++;
}

Serial.println("Listo: el while termino");
```

### Qué debes ver

`Vuelta numero 1` a `Vuelta numero 10` y `Listo: el while termino`. Se hace una vez: para repetir, **RESET**.

### Modifica (retos)

1. **Básico:** contar hasta 20. *Solución del instructor:* `i <= 20`.
2. **Medio:** solo los pares. *Solución:* `int i = 2;` y `i += 2;`.
3. **Desafío:** cuenta regresiva del 10 al 1. *Solución:* `int i = 10;`, `while (i >= 1)` e `i--;`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Borrar `i++;` | Compila y escribe `Vuelta numero 1` sin parar | Sin avance, la condición nunca cambia |
| Poner `;` después de `while (i <= 10)` | Compila y **no sale nada**: se queda atorado | El `;` es un bloque vacío que se repite para siempre |
| Empezar con `int i = 11;` | Sale directo `Listo` | El `while` pregunta antes: puede no hacerse ni una vez |

---

## WHILE02 · Mientras toques, parpadea (≈15 min)

### Idea de la práctica

La condición la cambia la persona, no el programa.

### Conexión

**Con el USB desconectado:** un extremo del cable en el **pin 2**. El otro se toca en **GND** o se deja suelto.

### Código

```cpp
while (digitalRead(PIN_BOTON) == LOW) {
  Serial.println("  Dentro del while");
  digitalWrite(PIN_LED, HIGH);
  delay(100);
  digitalWrite(PIN_LED, LOW);
  delay(100);
}

Serial.println("Fuera del while");
delay(500);
```

### Qué debes ver

Suelto: `Fuera del while` cada medio segundo. Tocando GND: el LED «L» parpadea rápido y sale `Dentro del while`. Al tocar puede tardar hasta medio segundo en reaccionar, por el `delay(500)` de abajo.

### Modifica (retos)

1. **Básico:** parpadeo más lento. *Solución:* `delay(300)` en los dos de adentro.
2. **Medio:** que parpadee mientras **no** toques. *Solución:* `== HIGH`.
3. **Desafío:** contar cuántos parpadeos hubo en cada toque. *Solución:* `int veces = 0;` antes del `while`, `veces++;` adentro, y después `if (veces > 0)` imprimirlo.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Poner `;` después de `while (...)` | Compila y funciona **al revés**: suelto parpadea; tocando, no pasa nada | Tocando, se queda en el `while` vacío; suelto, el bloque entre llaves se hace como código normal |

---

## WHILE03 · ¿En cuántas semanas junto 500? (≈15 min)

### Idea de la práctica

Un caso en el que **no se sabe** cuántas vueltas habrá.

### Código

```cpp
long ahorro = 0;
int semanas = 0;

while (ahorro < META) {
  ahorro = ahorro + cadaSemana;
  semanas++;
  // ...imprime la semana y lo que llevas
}
```

### Qué debes ver

| Se escribe | Resultado |
|---|---|
| 100 | 5 semanas |
| 150 | 4 semanas (termina con 600) |
| 500 | 1 semana |
| **0** | No termina nunca: presionar **RESET** |

Probar el 0 **a propósito** al final: es la mejor explicación de un ciclo sin fin. Pasa lo mismo si se escriben letras o se presiona Enter sin número, porque se toman como 0.

### Modifica (retos)

1. **Básico:** meta de 1000. *Solución:* `META = 1000`.
2. **Medio:** ya tienes 200 guardados. *Solución:* `long ahorro = 200;`.
3. **Desafío:** que no acepte 0 ni negativos. *Solución:* después de leer, `while (cadaSemana <= 0) { cadaSemana = leerNumero(); }` (adelanta WHILE05).

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Mover `long ahorro = 0;` **dentro** del `while` | No compila: `'ahorro' was not declared in this scope` | La condición se revisa antes de entrar: la variable tiene que existir ya |

---

## WHILE04 · Sigue intentando hasta adivinar (≈10 min)

### Idea de la práctica

Repetir hasta que se acierte. El número secreto es **7**.

### Código

```cpp
long intento = leerNumero();
int veces = 1;

while (intento != SECRETO) {
  Serial.println("No es. Intenta otra vez");
  intento = leerNumero();
  veces++;
}
```

### Qué debes ver

Con 3 y luego 7: `No es. Intenta otra vez` y `ADIVINASTE. Intentos: 2`. Si el primero es 7, el `while` no se hace y salen `Intentos: 1`.

### Modifica (retos)

1. **Básico:** otro número secreto. *Solución:* cambiar `SECRETO`.
2. **Medio:** decir «más alto» o «más bajo». *Solución:* un `if (intento < SECRETO)` … `else` dentro del `while`, antes de leer el siguiente.
3. **Desafío:** máximo 3 intentos. *Solución:* `while (intento != SECRETO && veces < 3)` y, al salir, un `if (intento == SECRETO)` para saber por qué salió.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `!=` por `==` | Con un número equivocado dice ADIVINASTE; con 7 dice «No es» | La condición dice **cuándo seguir**, no cuándo terminar |

---

## WHILE05 · No avanza hasta que el dato sea válido (≈15 min)

### Idea de la práctica

El uso más común del `while`: **volver a preguntar** mientras la respuesta esté mal. Se acepta del 1 al 10.

### Código

```cpp
long n = leerNumero();

while (n < 1 || n > 10) {
  Serial.println("Ese no vale. Del 1 al 10, por favor");
  n = leerNumero();
}
```

### Qué debes ver

Con 25 o con 0: `Ese no vale…` y vuelve a esperar. Con 3: `Gracias. Parpadeos: 3` y el LED parpadea 3 veces (el parpadeo se hace con otro `while`).

### Modifica (retos)

1. **Básico:** aceptar solo del 1 al 5. *Solución:* `n > 5`, y cambiar los mensajes.
2. **Medio:** aceptar solo números pares del 1 al 10. *Solución:* `while (n < 1 || n > 10 || n % 2 != 0)`.
3. **Desafío:** decir cuántas veces se equivocó. *Solución:* `int errores = 0;` antes y `errores++;` dentro.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `\|\|` por `&&` | Compila y **acepta cualquier número**: con 25 parpadea 25 veces | Ningún número es menor que 1 **y** a la vez mayor que 10 |

---

## WHILE06 · Sumar hasta que escribas 0 (≈10 min)

### Idea de la práctica

Un dato especial (el 0) avisa que ya terminamos. Como la caja de una tienda.

### Código

```cpp
long n = leerNumero();

while (n != 0) {
  total = total + n;
  cuantos++;
  Serial.print("Llevas ");
  Serial.println(total);
  n = leerNumero();
}
```

### Qué debes ver

Con 5, 10 y 0: `Llevas 5`, `Llevas 15` y `Total: 15   Numeros sumados: 2`. Si el primero es 0, el total es 0.

### Modifica (retos)

1. **Básico:** terminar con -1 en lugar de 0. *Solución:* `while (n != -1)`, y cambiar el mensaje.
2. **Medio:** mostrar el promedio. *Solución:* `if (cuantos > 0) { Serial.println(total / cuantos); }` (sale sin decimales).
3. **Desafío:** decir cuál fue el número mayor. *Solución:* `long mayor = 0;` y, dentro, `if (n > mayor) { mayor = n; }` antes de leer el siguiente.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Borrar el `n = leerNumero();` de adentro | Compila y, con el primer número, escribe `Llevas…` sin parar, cada vez más grande | Dentro del `while` hay que traer el dato siguiente |

---

## WHILE07 · `do` … `while` (≈15 min)

### Idea de la práctica

Con `while` la pregunta va **antes**; con `do`…`while` va **después**, así que el bloque se hace **al menos una vez**. La clave es **1234**.

### Código

```cpp
long intento;

do {
  Serial.println("Escribe la clave");
  intento = leerNumero();
} while (intento != CLAVE);
```

Lleva punto y coma al final.

### Qué debes ver

`Escribe la clave` hasta acertar. Con 1234: `Clave correcta: puerta abierta`, el LED enciende 2 segundos, `Puerta cerrada` y vuelve a pedirla.

### Modifica (retos)

1. **Básico:** otra clave. *Solución:* cambiar `CLAVE`.
2. **Medio:** avisar «Clave incorrecta» cuando falle. *Solución:* `if (intento != CLAVE) { ... }` después de leer, dentro del `do`.
3. **Desafío:** solo 3 oportunidades. *Solución:* `int intentos = 0;` afuera, `intentos++;` adentro, `while (intento != CLAVE && intentos < 3);` y después un `if` que abra solo si la clave es correcta.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Quitar el `;` después de `while (intento != CLAVE)` | No compila: `expected ';' before 'Serial'` | El `do`…`while` es el único ciclo que termina en `;` |
| Declarar dentro: `long intento = leerNumero();` (y borrar la de afuera) | No compila: `'intento' was not declared in this scope` | La condición está **fuera** de las llaves |

---

## WHILE08 · Repetir durante un tiempo (≈10 min)

### Idea de la práctica

`millis()` es el reloj de la placa: cuenta los milisegundos desde que se encendió. Restando la hora de salida se sabe cuánto ha pasado.

### Código

```cpp
unsigned long inicio = millis();
int parpadeos = 0;

while (millis() - inicio < DURACION) {
  digitalWrite(PIN_LED, HIGH);
  delay(100);
  digitalWrite(PIN_LED, LOW);
  delay(100);
  parpadeos++;
}
```

`unsigned long` es un número grande sin signo: es el tipo que devuelve `millis()`.

### Qué debes ver

El LED parpadea 3 segundos, sale `Parpadeos:` con un número cercano a **15** (3000 ÷ 200), descansa 2 segundos y repite.

### Modifica (retos)

1. **Básico:** que dure 5 segundos. *Solución:* `DURACION = 5000`.
2. **Medio:** predecir cuántos parpadeos habrá con `delay(50)`. *Respuesta:* alrededor de 30.
3. **Desafío:** un cronómetro de 10 segundos en el Monitor. *Solución:* `while (millis() - inicio < 10000) { Serial.println((millis() - inicio) / 1000); delay(1000); }`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `millis() - inicio` por `millis()` | Compila; parpadea solo la primera vez y después siempre dice `Parpadeos: 0` | `millis()` nunca vuelve a cero mientras la placa siga encendida: hay que restar la hora de salida |

---

## Si no funciona

| Síntoma | Causa probable |
|---|---|
| El Monitor no deja de escribir | Nada cambia la condición: falta el avance o falta leer el dato siguiente |
| No sale nada y la placa parece muerta | Un `;` después de `while (...)`; o la condición es verdadera para siempre y dentro no se imprime |
| El bloque no se hace nunca | La condición ya es falsa al empezar: revisar `<`, `>`, `==` y `!=` |
| No compila: `was not declared in this scope` | La variable de la condición se creó dentro de las llaves |
| Escribo un número y no pasa nada | Falta presionar Enter |
| WHILE02 reacciona solo | El cable está suelto o toca algo: revisar el pin 2 |

**RESET** siempre saca de un ciclo sin fin. Activar las **advertencias del compilador** (Archivo → Preferencias) ayuda a ver variables sin usar; de fábrica el IDE no las muestra.

## Cierre (5 min)

- Preguntas para el grupo: *¿cuándo usarías `for` y cuándo `while`?* · *¿qué diferencia hay entre `while` y `do`…`while`?* · *¿por qué `loop()` se parece a un `while (true)`?*
- Que cada equipo escriba una situación de su casa como `while`: «mientras el tinaco no esté lleno, la bomba sigue».

## Evidencia para la bitácora

- La **prueba de escritorio** de un `while`, hecha a mano antes de subirlo.
- Un reto resuelto, con la explicación de qué cambió y por qué.
- El equipo explica **qué haría que su `while` no terminara**.

## Tu práctica: anota lo que encuentres

Haz los ejercicios como lo haría un alumno y llena esto.

| Dato | Anota aquí |
|---|---|
| Tiempo real de la idea en el pizarrón y de cada ejercicio | |
| ¿Cuál se entendió con menos explicación? ¿Cuál costó más? | |
| ¿Salió lo que dice «Qué debes ver» en cada uno? | |
| WHILE02: ¿se notó el retraso al tocar? | |
| WHILE08: ¿cuántos parpadeos salieron? | |
| Dudas o errores que tuviste | |

## Para recompilar

- Los 8 sketches compilan para Arduino UNO sin errores ni avisos (comprobado con `arduino-cli`).
- Los mensajes de error de «Rompe y arregla» son los que dio el compilador al dañar cada programa a propósito.
- **No se han probado en la placa:** lo que dice «Qué debes ver» y lo que ocurre con cada fallo que sí compila sale de leer el código.

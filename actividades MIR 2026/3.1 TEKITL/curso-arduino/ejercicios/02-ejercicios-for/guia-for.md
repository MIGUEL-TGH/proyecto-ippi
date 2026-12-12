# Ejercicios · El ciclo `for`

**Guía de práctica para el instructor**
**Prácticas y tiempos estimados (120 min):** idea 15 · FOR01 contar 15 · FOR02 parpadeos 10 · FOR03 hacia atrás y saltos 10 · FOR04 tabla de multiplicar 10 · FOR05 acumulador 15 · FOR06 luces que corren 15 · FOR07 `if` dentro de `for` 10 · FOR08 `for` dentro de `for` 15 · cierre 5. Los tiempos son una estimación sin probar; anota los reales en la tabla del final.
**Sketches:** `curso-arduino/ejercicios/02-ejercicios-for/` (`FOR01` a `FOR08`, un solo `.ino` por carpeta)
**Ideas nuevas:** **repetir** un bloque sin copiarlo; las tres partes del `for` (inicio, condición, avance); la variable del `for` como **contador**, como **número de pin** y para hacer cuentas; el **acumulador**; un `for` dentro de otro.
**Cuándo usarlos:** como refuerzo. En el curso, el `for` aparece por primera vez en la **Sesión 4** (P07a, «Repetir con `for`»). FOR07 necesita saber usar `if` (ver `../01-ejercicios-if/`).

## Materiales

| Cantidad | Material | Se usa en |
|---|---|---|
| 1 | Placa UNO y cable USB | Todos |
| 1 | LED rojo, 1 amarillo y 1 verde | FOR06 |
| 3 | Resistencia de **220 Ω** (rojo · rojo · café) | FOR06 |
| 1 | Protoboard y los cables del semáforo de la Sesión 2 | FOR06 |

Siete de los ocho ejercicios solo necesitan la placa y el cable.

## La idea (15 min, en el pizarrón)

1. **Repetir sin copiar.** Si algo se hace 10 veces, no se escribe 10 veces: se escribe una y se dice cuántas.
2. **El `for` tiene tres partes**, separadas por punto y coma:

```text
for (int i = 1;   i <= 10;   i++) {
     ─────────    ───────    ───
      INICIO     CONDICIÓN   AVANCE
     una vez     antes de    al terminar
                 cada vuelta cada vuelta
    ...lo que se repite...
}
```

3. **El orden** es: inicio → ¿condición? → bloque → avance → ¿condición? → bloque → avance → … hasta que la condición sea falsa.
4. La variable **vale distinto en cada vuelta**, y se puede usar dentro del bloque.
5. Si la condición es falsa desde el principio, el bloque **no se hace ni una vez**.

**Prueba de escritorio** (hacerla juntos con `for (int i = 1; i <= 3; i++)` antes de encender ninguna placa):

| Vuelta | `i` al preguntar | ¿`i <= 3`? | Qué pasa | `i` después del avance |
|---|---|---|---|---|
| 1 | 1 | sí | se hace el bloque | 2 |
| 2 | 2 | sí | se hace el bloque | 3 |
| 3 | 3 | sí | se hace el bloque | 4 |
| — | 4 | **no** | el `for` termina | — |

**Para quien le cueste:** un alumno «es el Arduino»: tiene una hoja con el valor de `i`, la tacha y escribe el nuevo en cada vuelta, y da una palmada por cada bloque.

## Cómo trabajar cada ejercicio

Siempre igual: **leer → adivinar y anotar → subir → comparar → hacer un reto.** El Monitor Serie va a **9600**. En los programas que tienen el `for` en `setup()` (FOR01, FOR03, FOR07 y FOR08) se hace una sola vez: para repetir, presionar **RESET**.

---

## FOR01 · Contar del 1 al 10 (≈15 min)

### Idea de la práctica

Ver las tres partes funcionando, una vuelta cada medio segundo.

### Código

```cpp
for (int i = 1; i <= 10; i++) {
  Serial.print("Vuelta numero ");
  Serial.println(i);
  delay(500);
}

Serial.println("Listo: el for termino");
```

La última línea está **fuera** de las llaves del `for`: se hace una sola vez.

### Qué debes ver

`Vuelta numero 1` hasta `Vuelta numero 10`, de una en una, y al final `Listo: el for termino`.

### Modifica (retos)

1. **Básico:** que cuente hasta 20. *Solución del instructor:* `i <= 20`.
2. **Medio:** que cuente del 0 al 9. ¿Cuántas vueltas da? *Solución:* `int i = 0; i < 10`. Siguen siendo 10 vueltas.
3. **Desafío:** que muestre solo los impares del 1 al 19. *Solución:* `for (int i = 1; i <= 19; i += 2)`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `<=` por `<` | Llega solo hasta 9 | Revisar siempre si el último número entra o no |
| Poner `;` después de `for (...)` | No compila: `'i' was not declared in this scope` | El `;` termina el `for` ahí mismo; las llaves quedan sueltas y ahí `i` ya no existe |
| Separar con comas en vez de `;` | No compila: `expected ';' before '<=' token` | Las tres partes se separan con punto y coma |
| Cambiar `i++` por `i--` | Compila sin quejas y cuenta 1, 0, -1, -2… sin terminar | Si el avance no acerca la condición a ser falsa, el `for` no termina |

---

## FOR02 · Parpadear exactamente 5 veces (≈10 min)

### Idea de la práctica

Comparar con escribir las cuatro líneas del parpadeo cinco veces. Usa el LED «L» de la placa (pin 13).

### Código

```cpp
for (int i = 1; i <= VECES; i++) {
  digitalWrite(PIN_LED, HIGH);
  delay(300);
  digitalWrite(PIN_LED, LOW);
  delay(300);
}

delay(2000);          // pausa larga, ya fuera del for
```

### Qué debes ver

5 parpadeos, una pausa de 2 segundos y otra vez 5. Se repite porque todo está dentro de `loop()`: el `for` decide las 5 veces y `loop()` repite el grupo para siempre.

### Modifica (retos)

1. **Básico:** 10 parpadeos. *Solución:* `VECES = 10`.
2. **Medio:** que cada parpadeo dure más que el anterior. *Solución:* `delay(i * 100);` en los dos `delay` de adentro.
3. **Desafío:** 3 parpadeos cortos y luego 3 largos. *Solución:* dos `for` seguidos, uno con `delay(200)` y otro con `delay(600)`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Poner `;` después de `for (...)` | **Compila sin ningún aviso** y parpadea **una sola vez** entre pausas | El peor error es el que no avisa: el `for` dio 5 vueltas vacías |
| `VECES = 0` | No parpadea nunca | La condición es falsa desde el principio |
| Meter el `delay(2000)` dentro de las llaves | Una pausa larga entre cada parpadeo | Lo que está dentro de las llaves se repite |

---

## FOR03 · Contar hacia atrás y de dos en dos (≈10 min)

### Idea de la práctica

El avance puede restar o saltar, y entonces la condición también cambia.

### Código

```cpp
for (int i = 10; i >= 1; i--) {
  Serial.println(i);
  delay(500);
}
```

```cpp
for (int i = 0; i <= 10; i += 2) {
  Serial.print(i);
  Serial.print(" ");
}
```

### Qué debes ver

Del 10 al 1, `Despegue!`, una línea en blanco, `De 2 en 2:` y `0 2 4 6 8 10`.

### Modifica (retos)

1. **Básico:** cuenta regresiva desde 20. *Solución:* `int i = 20`.
2. **Medio:** de 100 a 0 bajando de 10 en 10. *Solución:* `for (int i = 100; i >= 0; i -= 10)`.
3. **Desafío:** mostrar 1, 2, 4, 8… hasta 128. *Solución:* `for (int i = 1; i <= 128; i *= 2)`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| En la cuenta regresiva, cambiar `i >= 1` por `i <= 1` | Sale directo `Despegue!`, sin números | `10 <= 1` es falso desde el principio: cero vueltas |
| Cambiar `i += 2` por `i + 2` | **Compila** e imprime `0 0 0 0…` sin parar. Con las advertencias del compilador activadas (Archivo → Preferencias), el IDE avisa `for increment expression has no effect`; de fábrica no lo muestra | `i + 2` hace la suma pero **no la guarda** |

---

## FOR04 · La tabla de multiplicar (≈10 min)

### Idea de la práctica

Usar `i` para hacer cuentas. El alumno escribe un número y presiona Enter.

### Código

```cpp
for (int i = 1; i <= 10; i++) {
  Serial.print(n);
  Serial.print(" x ");
  Serial.print(i);
  Serial.print(" = ");
  Serial.println(n * i);
}
```

La función `leerNumero()`, al final del sketch, solo espera lo que se escribe: no hace falta explicarla hoy.

### Qué debes ver

Con 3: de `3 x 1 = 3` a `3 x 10 = 30`.

### Modifica (retos)

1. **Básico:** la tabla hasta el 20. *Solución:* `i <= 20`.
2. **Medio:** la tabla al revés, del 10 al 1. *Solución:* `for (int i = 10; i >= 1; i--)`.
3. **Desafío:** una tabla que empiece en «por 0» y muestre solo los resultados pares. *Solución:* `int i = 0` y, dentro, `if ((n * i) % 2 == 0)`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `n * i` por `n + i` | Parece una tabla, pero los resultados son sumas | Hay que revisar los números, no solo la forma |

---

## FOR05 · Ir sumando: el acumulador (≈15 min)

### Idea de la práctica

Calcular 1 + 2 + … + n guardando la suma parcial en `total`. Es la idea más importante después de contar.

### Código

```cpp
long total = 0;

for (long i = 1; i <= n; i++) {
  total = total + i;
  Serial.print("i = ");
  Serial.print(i);
  Serial.print("   total = ");
  Serial.println(total);
}
```

`total = total + i` se lee: «el nuevo total es el total que tenía, más `i`».

### Qué debes ver

Con 5, `total` va 1, 3, 6, 10, 15 y al final `La suma de 1 a 5 es 15`.

### Explora

| Número | Resultado esperado |
|---|---|
| 0 | 0 (no entra al `for`) |
| 5 | 15 |
| 10 | 55 |
| 100 | 5050 |

### Modifica (retos)

1. **Básico:** predecir el resultado de 10 antes de escribirlo. *Respuesta:* 55.
2. **Medio:** sumar solo los números pares. *Solución:* `if (i % 2 == 0) { total = total + i; }`. Con 10 da 30.
3. **Desafío:** multiplicar en vez de sumar (factorial). *Solución:* `long total = 1;` y `total = total * i;`. Con 5 da 120. Solo es correcto hasta 12: a partir de 13 el resultado no cabe en un `long`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Mover `long total = 0;` **dentro** del `for` | No compila: `'total' was not declared in this scope` | Una variable creada dentro de las llaves no existe afuera (y además se borraría en cada vuelta) |
| Empezar con `long total = 1;` (dejando la suma) | Con 5 da 16 | El acumulador de una suma empieza en 0; el de una multiplicación, en 1 |

---

## FOR06 · Luces que corren (≈15 min)

### Idea de la práctica

La variable del `for` es el **número de pin**: con tres líneas se manejan tres LED (o diez).

### Conexión

Armar el **semáforo de la Sesión 2** (rojo en el pin 8, amarillo en el 9, verde en el 10). Los pasos están en `guias/S02-luces-con-tiempos.md`. **Armar con el USB desconectado.**

![Semáforo en el protoboard](../../diagramas/P04_semaforo.png)

![Semáforo, esquema de cableado](../../diagramas/P04_semaforo_cableado.png)

### Código

```cpp
// de ida
for (int pin = PRIMER_PIN; pin <= ULTIMO_PIN; pin++) {
  digitalWrite(pin, HIGH);
  delay(ESPERA_MS);
  digitalWrite(pin, LOW);
}

// de regreso, sin repetir las orillas
for (int pin = ULTIMO_PIN - 1; pin > PRIMER_PIN; pin--) {
  digitalWrite(pin, HIGH);
  delay(ESPERA_MS);
  digitalWrite(pin, LOW);
}
```

En `setup()` hay otro `for` que configura los tres pines como salida.

### Qué debes ver

La luz va rojo → amarillo → verde → amarillo → rojo, sin pararse.

### Modifica (retos)

1. **Básico:** más rápido. *Solución:* `ESPERA_MS = 100`.
2. **Medio:** que se vayan encendiendo y quedando encendidos, y al final se apaguen todos. *Solución:* un `for` que solo ponga `HIGH` (con `delay`) y otro que ponga `LOW`.
3. **Desafío:** que el rojo parpadee 1 vez, el amarillo 2 y el verde 3. *Solución:* dentro del `for` de los pines, otro: `for (int k = 1; k <= pin - 7; k++)`, con encender, esperar, apagar y esperar.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `pin > PRIMER_PIN` por `pin >= PRIMER_PIN` | El rojo se queda encendido el doble de tiempo | El regreso ya pasó por el pin 8 y la ida vuelve a empezar en él |
| Borrar el `for` de `setup()` | *Se espera:* los LED brillan muy tenues; anota lo que veas | Sin `pinMode(pin, OUTPUT)` el pin no entrega corriente suficiente |

---

## FOR07 · Un `if` dentro del `for` (≈10 min)

### Idea de la práctica

El `for` recorre los números y el `if` decide qué hacer con cada uno.

### Código

```cpp
for (int i = 1; i <= 20; i++) {
  Serial.print(i);

  if (i % 2 == 0) {
    Serial.println(" es par");
  } else {
    Serial.println(" es impar");
  }
}
```

`i % 2` es el **residuo** de dividir `i` entre 2: en los pares es 0.

### Qué debes ver

De `1 es impar` a `20 es par`.

### Modifica (retos)

1. **Básico:** hasta el 50. *Solución:* `i <= 50`.
2. **Medio:** contar cuántos pares hay. *Solución:* `int pares = 0;` antes del `for`, `pares++;` dentro del `if` e imprimirlo después. Da 10.
3. **Desafío:** del 1 al 30, decir «tin» en los múltiplos de 3, «tan» en los de 5 y «tin-tan» en los de ambos. *Solución:* preguntar primero `i % 15 == 0`, luego `i % 3 == 0`, luego `i % 5 == 0` (el orden importa, como en el IF03).

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `==` por `=` en `i % 2 == 0` | No compila: `lvalue required as left operand of assignment` | `=` guarda y `==` compara |

---

## FOR08 · Un `for` dentro de otro (≈15 min)

### Idea de la práctica

Por **cada** vuelta del `for` de afuera, el de adentro se hace **completo**. Antes de subir, todos dibujan en su cuaderno lo que creen que va a salir.

### Código

```cpp
for (int fila = 1; fila <= 5; fila++) {
  for (int columna = 1; columna <= fila; columna++) {
    Serial.print("*");
  }
  Serial.println();       // se acabó la fila: baja de renglón
}
```

### Qué debes ver

```text
*
**
***
****
*****
```

**Pregunta:** ¿cuántas veces se hizo `Serial.print("*")`? (1 + 2 + 3 + 4 + 5 = **15**).

### Modifica (retos)

1. **Básico:** un rectángulo de 3 filas por 8 columnas. *Solución:* `fila <= 3` y `columna <= 8`.
2. **Medio:** el triángulo al revés. *Solución:* `for (int fila = 5; fila >= 1; fila--)`.
3. **Desafío:** que salga `1`, `12`, `123`, `1234`, `12345`. *Solución:* imprimir `columna` en vez de `"*"`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Quitar `Serial.println();` | Los 15 asteriscos salen en un solo renglón | El salto de renglón pertenece al `for` de afuera |
| Cambiar `columna <= fila` por `columna <= 5` | Un cuadrado de 5 × 5 | El `for` de adentro puede depender de la variable del de afuera |

---

## Si no funciona

| Síntoma | Causa probable |
|---|---|
| No sale nada en el Monitor Serie | Velocidad distinta de 9600; o el `for` está en `setup()` y ya terminó: presionar RESET |
| No compila: `'i' was not declared in this scope` | Hay un `;` después de `for (...)`, o se usa `i` fuera de las llaves |
| El Monitor no deja de escribir | La condición nunca llega a ser falsa (avance al revés o que no guarda) |
| El LED parpadea una sola vez entre pausas | `;` después del `for` |
| Se escribe un número y no pasa nada | Falta presionar Enter |
| Un LED no enciende (FOR06) | LED al revés o cable en otro pin: revisar contra el diagrama del semáforo |

## Cierre (5 min)

- Preguntas para el grupo: *¿cuántas vueltas da `for (int i = 0; i < 10; i++)`?* (10) · *¿y `for (int i = 5; i < 5; i++)`?* (ninguna) · *¿en qué se parece `loop()` a un `for`, y en qué no?* (los dos repiten; `loop()` no se detiene ni lleva la cuenta).
- Enlace con el curso: en la Sesión 4 el `for` hace que el zumbador pite varias veces, y en la Sesión 5 hace «respirar» un LED (`S05-008-P10_led_respira`).

## Evidencia para la bitácora

- La **prueba de escritorio** de un `for` hecha a mano, antes de subirlo.
- Un reto resuelto, con la explicación de qué cambió y por qué.
- El equipo explica las **tres partes** del `for` con sus palabras.

## Tu práctica: anota lo que encuentres

Haz los ejercicios como lo haría un alumno y llena esto.

| Dato | Anota aquí |
|---|---|
| Tiempo real de la idea en el pizarrón y de cada ejercicio | |
| ¿Cuál se entendió con menos explicación? ¿Cuál costó más? | |
| FOR01 a FOR05: ¿salió lo que dice «Qué debes ver»? | |
| FOR05: ¿se entiende `total = total + i` o hace falta otra explicación? | |
| FOR06: ¿alcanzó el tiempo con el armado del semáforo? | |
| FOR06: sin el `for` de `setup()`, ¿cómo brillaron los LED? | |
| FOR08: ¿cuántos dibujaron bien el triángulo antes de subirlo? | |
| Dudas o errores que tuviste | |

## Para recompilar

- Los 8 sketches compilan para Arduino UNO sin errores ni avisos (comprobado con `arduino-cli`). `compilar-sketches.ps1` revisa solo la carpeta `sketches/`, no esta.
- Los mensajes de error de «Rompe y arregla» son los que dio el compilador al dañar cada programa a propósito.
- **No se han probado en la placa:** lo que dice «Qué debes ver» sale de leer el código.

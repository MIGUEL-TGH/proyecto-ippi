# Ejercicios · La decisión `if`

**Guía de práctica para el instructor**
**Prácticas y tiempos estimados (120 min):** idea 15 · IF01 `if` simple 15 · IF02 `if`…`else` 10 · IF03 `else if` 15 · IF04 comparaciones 15 · IF05 y, o, no 15 · IF06 botón 10 · IF07 zonas 10 · IF08 `if` anidado 10 · cierre 5. Los tiempos son una estimación sin probar; anota los reales en la tabla del final.
**Sketches:** `curso-arduino/ejercicios/01-ejercicios-if/` (`IF01` a `IF08`, un solo `.ino` por carpeta)
**Ideas nuevas:** el programa puede **decidir**; una **condición** es una pregunta que da verdadero o falso; `if`, `else`, `else if`; comparar (`==`) no es guardar (`=`); juntar condiciones con y, o, no.
**Cuándo usarlos:** como refuerzo. En el curso, el `if` aparece en la **Sesión 3** (botones) y se usa otra vez en la **Sesión 6** (decidir con un umbral). Conviene hacerlos **antes** que los ejercicios de `for` (`../02-ejercicios-for/`), porque FOR07 usa `if`.
**Ojo:** `LEEME.md`, en esta carpeta, trae las respuestas de los retos. No se reparte antes de trabajarlos.

## Materiales

| Cantidad | Material | Se usa en |
|---|---|---|
| 1 | Placa UNO y cable USB | Todos |
| 1 | Cable jumper macho-macho | IF06 e IF07 (el mismo sirve para los dos) |
| 1 | *Opcional:* un botón | IF06 |
| 1 | *Opcional:* un potenciómetro | IF07 |

## La idea (15 min, en el pizarrón)

1. **Un programa puede decidir.** Hasta ahora hacía siempre lo mismo; con `if` hace algo solo cuando se cumple una condición.
2. **Una condición es una pregunta de sí o no.** La placa la contesta con 1 (verdadero) o 0 (falso).
3. **La forma:**

```text
if ( condición ) {        ← la pregunta, entre paréntesis
   ...                    ← se hace si la respuesta es SÍ
} else {
   ...                    ← se hace si la respuesta es NO (opcional)
}
```

4. **Las comparaciones:**

| Símbolo | Se lee | Ejemplo con `n = 5` |
|---|---|---|
| `==` | es igual a | `n == 5` → verdadero |
| `!=` | es distinto de | `n != 5` → falso |
| `>` y `<` | mayor que, menor que | `n > 5` → falso |
| `>=` y `<=` | mayor o igual, menor o igual | `n >= 5` → verdadero |

5. **`=` no es `==`.** `n = 5` *guarda* un 5; `n == 5` *pregunta*.
6. **Juntar preguntas:** `&&` (y) pide las dos; `||` (o) pide al menos una; `!` (no) voltea la respuesta.

**Actividad sin placa (opcional):** el instructor dice una condición y se pone de pie quien la cumpla: «si tienes 16 años», «si tienes 16 años **y** llegaste caminando», «si **no** desayunaste». Cada quien es un `if`.

## Cómo trabajar cada ejercicio

Siempre igual: **leer → adivinar y anotar → subir → comparar → hacer un reto.** El Monitor Serie va a **9600**. En los que piden un número, escribirlo y presionar **Enter**. La función `leerNumero()` del final solo espera lo que se escribe; no hace falta explicarla. Solo se usan números enteros: si se escriben letras, las toma como 0.

---

## IF01 · El `if` más simple (≈15 min)

### Idea de la práctica

Ver que lo que está dentro de las llaves se hace a veces y lo de afuera siempre.

### Código

```cpp
if (numero > 10) {
  Serial.println("  -> Es mayor que 10");
}

Serial.println("  (esta linea sale siempre)");
```

### Qué debes ver

| Se escribe | Sale |
|---|---|
| 5 | `Escribiste: 5` y `(esta linea sale siempre)` |
| 10 | Igual que con 5: **10 no es mayor que 10** |
| 11 | Además, `-> Es mayor que 10` |

El 10 es la prueba importante: pregunta al grupo antes de escribirlo.

### Modifica (retos)

1. **Básico:** que avise cuando sea mayor que 100. *Solución del instructor:* `numero > 100`.
2. **Medio:** que 10 también cuente. *Solución:* `numero >= 10`.
3. **Desafío:** otro aviso, aparte, cuando el número sea negativo. *Solución:* un segundo `if (numero < 0) { ... }`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Poner `;` después de `if (numero > 10)` | **Compila** y el mensaje «Es mayor que 10» sale **siempre**, hasta con 5. Con las advertencias activadas, el IDE avisa `suggest braces around empty body` | El `;` termina el `if` ahí mismo; las llaves quedan sueltas |
| Borrar la llave `}` del `if` | No compila: `'leerNumero' was not declared in this scope`, `a function-definition is not allowed here` y `expected '}' at end of input` | Toda `{` necesita su `}`. El primer mensaje despista: hay que leerlos todos |

---

## IF02 · `if` … `else` (≈10 min)

### Idea de la práctica

Un termostato de mentira: dos caminos, y siempre se toma exactamente uno. El LED «L» (pin 13) hace de ventilador.

### Código

```cpp
if (temperatura >= 30) {
  digitalWrite(PIN_LED, HIGH);
  Serial.println("Hace calor: enciendo el ventilador (LED)");
} else {
  digitalWrite(PIN_LED, LOW);
  Serial.println("Esta fresco: apago el ventilador (LED)");
}
```

### Qué debes ver

Con 29, `Esta fresco…` y LED apagado. Con 30, `Hace calor…` y LED encendido.

### Modifica (retos)

1. **Básico:** que haga calor desde 25. *Solución:* `temperatura >= 25`.
2. **Medio:** que el LED encienda cuando haga **frío** (menos de 15). *Solución:* `temperatura < 15`, con los mensajes cambiados.
3. **Desafío:** tres estados: frío, templado y calor. *Solución:* un `else if` en medio (es el tema de IF03).

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `>=` por `>` | Con 30 dice que está fresco | En los límites es donde fallan los programas: hay que probarlos |
| Poner `;` después del `if (...)` | No compila: `'else' without a previous 'if'` | El `else` quedó separado de su `if` |

---

## IF03 · `else if` (≈15 min)

### Idea de la práctica

Varias opciones. Se pregunta de arriba hacia abajo y **solo se hace la primera que se cumple**.

### Código

```cpp
if (calificacion >= 9) {
  Serial.println(" -> Excelente");
} else if (calificacion >= 7) {
  Serial.println(" -> Bien");
} else if (calificacion >= 6) {
  Serial.println(" -> Suficiente");
} else {
  Serial.println(" -> Reprobado");
}
```

### Qué debes ver

`10 -> Excelente` · `7 -> Bien` · `6 -> Suficiente` · `5 -> Reprobado`.

**Pregunta:** el 10 también es mayor o igual que 6, ¿por qué no dice «Suficiente»?

### Modifica (retos)

1. **Básico:** poner la pregunta `>= 6` hasta arriba y predecir qué dice con 10. *Respuesta:* «Suficiente», y ya no revisa lo demás.
2. **Medio:** agregar «Perfecto» solo para el 10. *Solución:* `if (calificacion == 10)` al principio y el resto como `else if`.
3. **Desafío:** decir «No válido» si es mayor que 10 o menor que 0. *Solución:* al principio, `if (calificacion > 10 || calificacion < 0)` (adelanta IF05).

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar los dos `else if` por `if` | Con 10 salen **tres** mensajes: Excelente, Bien y Suficiente. Con 7, Bien y Suficiente | `else if` es «solo si lo anterior no se cumplió»; `if` sueltos se revisan todos |

---

## IF04 · Las comparaciones (≈15 min)

### Idea de la práctica

Adivinar el número secreto (7) y ver, en cada intento, qué contesta cada comparación: **1** es verdadero y **0** falso.

### Qué debes ver

| Se escribe | `==` | `!=` | `>` | `<` | `>=` | `<=` | Mensaje |
|---|---|---|---|---|---|---|---|
| 3 | 0 | 1 | 0 | 1 | 0 | 1 | Te falto |
| 7 | 1 | 0 | 0 | 0 | 1 | 1 | ADIVINASTE |
| 9 | 0 | 1 | 1 | 0 | 1 | 0 | Te pasaste |

Sugerencia: copiar la tabla vacía en el pizarrón y llenarla entre todos **antes** de escribir cada número.

### Modifica (retos)

1. **Básico:** cambiar el número secreto. *Solución:* `const long SECRETO = 42;`. Los textos que dicen «7» son solo letreros: también hay que cambiarlos.
2. **Medio:** contar los intentos. *Solución:* `int intentos = 0;` arriba y `intentos++;` al empezar `loop()`; imprimirlo al adivinar.
3. **Desafío:** decir «caliente» si faltó o sobró por 2 o menos. *Solución:* `else if (n >= SECRETO - 2 && n <= SECRETO + 2)` antes de «Te pasaste».

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `n == SECRETO` por `n = SECRETO` (en el `if`) | **Compila**. Con cualquier número dice ADIVINASTE, aunque arriba diga `n == 7 da 0` | `=` guarda 7 en `n`, y todo lo que no es 0 cuenta como verdadero |
| Escribirlo al revés: `SECRETO = n` | No compila: `assignment of read-only variable 'SECRETO'` | Una constante (`const`) no se puede cambiar |

---

## IF05 · Y, O, NO (≈15 min)

### Idea de la práctica

Juntar condiciones. Aquí hay **tres `if` separados**: pueden salir varios mensajes o ninguno.

### Código

```cpp
if (edad >= 15 && edad <= 18) { ... }   // Y
if (edad < 12 || edad > 60)   { ... }   // O
if (!(edad >= 18))            { ... }   // NO
```

### Qué debes ver

| Edad | Mensajes (además de `(listo)`) |
|---|---|
| 16 | Edad de preparatoria · Eres menor de edad |
| 10 | Entrada con descuento · Eres menor de edad |
| 18 | Edad de preparatoria |
| 30 | Ninguno |
| 70 | Entrada con descuento |

### Modifica (retos)

1. **Básico:** un mensaje para quienes tienen entre 6 y 12 años. *Solución:* `if (edad >= 6 && edad <= 12)`.
2. **Medio:** cambiar `&&` por `||` en la primera pregunta y predecir. *Respuesta:* sale con **cualquier** edad.
3. **Desafío:** escribir la condición de «menor de edad» sin usar `!`. *Solución:* `edad < 18`.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Escribir `edad >= 15 && <= 18` | No compila: `expected primary-expression before '<=' token` | Cada lado del `&&` es una pregunta completa: hay que repetir `edad` |

---

## IF06 · Un `if` que mira el mundo (≈10 min)

### Idea de la práctica

La condición ya no depende de lo que se escribe, sino de un pin. Un cable hace de botón.

### Conexión

**Con el USB desconectado:** un extremo del cable en el **pin 2**. El otro se toca en **GND** o se deja suelto.

### Código

```cpp
if (digitalRead(PIN_BOTON) == LOW) {
  digitalWrite(PIN_LED, HIGH);
  Serial.println("Tocando GND (presionado): LED encendido");
} else {
  digitalWrite(PIN_LED, LOW);
  Serial.println("Suelto: LED apagado");
}
```

Con `INPUT_PULLUP`, suelto se lee `HIGH` y tocando GND se lee `LOW`.

### Qué debes ver

Dos mensajes por segundo y el LED «L» que enciende al tocar GND.

### Modifica (retos)

1. **Básico:** que el LED esté encendido cuando el cable está **suelto**. *Solución:* `== HIGH`, con los mensajes cambiados.
2. **Medio:** que responda más rápido. *Solución:* `delay(100)`.
3. **Desafío:** que el LED parpadee mientras se toca GND. *Solución:* en el primer bloque, encender, esperar, apagar y esperar.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Cambiar `== LOW` por `= LOW` | No compila: `lvalue required as left operand of assignment`. El error señala `Arduino.h`, no tu archivo, porque `LOW` está definido ahí; la nota de abajo dice en qué línea tuya está | Otra vez `=` en lugar de `==` |
| Cambiar `INPUT_PULLUP` por `INPUT` | *Se espera:* con el cable suelto, el mensaje cambia solo o al acercar la mano; anota lo que veas | Un pin sin nada conectado «flota» |

---

## IF07 · Zonas: BAJO, MEDIO, ALTO (≈10 min)

### Idea de la práctica

Repartir un número de 0 a 1023 en tres zonas con `else if`.

### Conexión

**Con el USB desconectado:** un extremo del cable en **A0**. El otro va a **uno solo**: GND, 3.3V o 5V. **Nunca unir 5V con GND.**

### Qué debes ver

| El cable toca | Número aproximado | Zona |
|---|---|---|
| GND | 0 | BAJO |
| 3.3V | 675 | MEDIO |
| 5V | 1023 | ALTO |

### Modifica (retos)

1. **Básico:** cambiar los límites y predecir en qué zona queda 3.3V.
2. **Medio:** una cuarta zona «AL MÁXIMO» desde 1000. *Solución:* antes del último `else`, `else if (valor < 1000) { Serial.println("  -> ALTO"); }`, y el `else` final dice «AL MAXIMO».
3. **Desafío:** que el LED «L» encienda solo en ALTO. *Solución:* `pinMode(13, OUTPUT)` y un `digitalWrite` en cada bloque.

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Intercambiar los límites 200 y 850 | **MEDIO no sale nunca**: 0 y 675 dicen BAJO | El orden de las preguntas importa: la más amplia se traga a las demás |

---

## IF08 · Un `if` dentro de otro (≈10 min)

### Idea de la práctica

Un cajero: primero la clave; solo si es correcta, cuánto retirar. Clave **1234**, saldo inicial **500**.

### Código

```cpp
if (clave == CLAVE) {
  long retiro = leerNumero();

  if (retiro > 0 && retiro <= saldo) {
    saldo = saldo - retiro;      // retiro hecho
  } else {
    // no se puede
  }
} else {
  // clave incorrecta
}
```

### Qué debes ver

| Paso | Se escribe | Sale |
|---|---|---|
| 1 | 1111 | `Clave incorrecta` |
| 2 | 1234 y luego 600 | `No se puede. Tienes: 500` |
| 3 | 1234 y luego 200 | `Retiro hecho. Te quedan: 300` |
| 4 | 1234 y luego 400 | `No se puede. Tienes: 300` |

### Modifica (retos)

1. **Básico:** otra clave y otro saldo. *Solución:* cambiar `CLAVE` y `saldo`.
2. **Medio:** avisar «Saldo bajo» si quedan menos de 100. *Solución:* otro `if (saldo < 100)` después de restar.
3. **Desafío:** a la tercera clave equivocada, «Cuenta bloqueada». *Solución:* `int fallos = 0;` arriba; en el `else` de la clave, `fallos++;`; con la clave correcta, `fallos = 0;`; y al empezar `loop()`:

```cpp
if (fallos >= 3) {
  Serial.println("Cuenta bloqueada");
  while (true) {
  }                      // se queda aquí hasta presionar RESET
}
```

### Rompe y arregla

| Fallo plantado | Qué ocurre | Qué se aprende |
|---|---|---|
| Dejar solo `if (retiro > 0)` | Con 600 «se puede» y quedan **-100** | Un programa hace lo que se le pide: las comprobaciones las pone quien programa |

---

## Si no funciona

| Síntoma | Causa probable |
|---|---|
| No sale nada en el Monitor Serie | Velocidad distinta de 9600; o falta escribir el número y presionar Enter |
| Dice `Escribiste: 0` | Se escribieron letras o se presionó Enter sin número |
| El mensaje del `if` sale siempre | Hay un `;` después del paréntesis, o un `=` en lugar de `==` |
| No compila y aparecen varios errores | Revisar que cada `{` tenga su `}` y empezar por el primer renglón señalado |
| En IF06 o IF07 el número o el mensaje salta solo | El cable está suelto: el pin «flota» |

**Activar las advertencias del compilador** (Archivo → Preferencias → Advertencias del compilador → *Más* o *Todas*) ayuda a cazar el `;` y el `=`: de fábrica el IDE no las muestra.

## Cierre (5 min)

- Preguntas para el grupo: *¿qué diferencia hay entre `=` y `==`?* · *¿en un `if`…`else`, pueden ejecutarse los dos bloques?* (no) · *¿cuándo usarías `else if` y cuándo varios `if`?*
- Que cada equipo diga una decisión de su casa o su comunidad escrita como `if`: «si la tierra está seca, riego».

## Evidencia para la bitácora

- La **predicción** anotada antes de subir cada programa, junto a lo que salió.
- Un reto resuelto, con la explicación de qué cambió y por qué.
- Una decisión propia escrita como `if`… `else`.

## Tu práctica: anota lo que encuentres

Haz los ejercicios como lo haría un alumno y llena esto.

| Dato | Anota aquí |
|---|---|
| Tiempo real de la idea en el pizarrón y de cada ejercicio | |
| ¿Cuál se entendió con menos explicación? ¿Cuál costó más? | |
| ¿Salió lo que dice «Qué debes ver» en cada uno? | |
| IF06: sin `INPUT_PULLUP`, ¿qué hizo el pin suelto? | |
| IF07: números que salieron con GND, 3.3V y 5V | |
| Dudas o errores que tuviste | |

## Para recompilar

- Los 8 sketches compilan para Arduino UNO sin errores ni avisos (comprobado con `arduino-cli`).
- Los mensajes de error de «Rompe y arregla» son los que dio el compilador al dañar cada programa a propósito.
- **No se han probado en la placa desde aquí:** lo que dice «Qué debes ver» sale de leer el código.

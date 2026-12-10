# Ejercicios para entender el `if`

Ocho programas cortos, de menor a mayor dificultad. Cada carpeta tiene un solo `.ino`: ábrelo con **Archivo → Abrir**, súbelo y abre el **Monitor Serie** a **9600**. En los que piden un número, escríbelo y presiona **Enter**.

## El orden

| # | Carpeta | Qué practicas | Qué necesitas |
|---|---|---|---|
| 1 | `IF01_if_simple` | `if`: hacer algo solo si se cumple | Placa y USB |
| 2 | `IF02_if_else` | `if` … `else`: un camino o el otro | Placa y USB |
| 3 | `IF03_else_if` | Varias opciones, en orden | Placa y USB |
| 4 | `IF04_comparaciones` | `==` `!=` `>` `<` `>=` `<=` | Placa y USB |
| 5 | `IF05_y_o_no` | `&&` (y), `\|\|` (o), `!` (no) | Placa y USB |
| 6 | `IF06_if_con_boton` | `if` que lee un pin | 1 cable jumper |
| 7 | `IF07_zonas_analogicas` | `if` con un número que cambia | 1 cable jumper (o potenciómetro) |
| 8 | `IF08_if_anidado` | Un `if` dentro de otro | Placa y USB |

## Cómo estudiarlos

1. **Lee** el programa y fíjate solo en `loop()`.
2. **Adivina** qué va a salir y anótalo.
3. **Sube** y compara. Si no acertaste, ahí está lo que vale la pena entender.
4. **Haz el reto** antes de mirar la respuesta.

La función `leerNumero()` al final de varios programas solo espera lo que escribes; todavía no hace falta entenderla. Usa números enteros: si escribes letras, las toma como 0.

## Retos

| # | Prueba con | Reto |
|---|---|---|
| 1 | 5, 10, 11 | **a)** Que avise cuando sea mayor que 100. **b)** Pon un `;` justo después de `if (numero > 10)`. ¿Qué pasa? |
| 2 | 29, 30 | Ahora que el LED encienda cuando haga **frío** (menos de 15). |
| 3 | 10, 7, 6, 5 | **a)** Pon la pregunta `>= 6` hasta arriba. ¿Qué dice con un 10? **b)** Agrega «Perfecto» solo para el 10. |
| 4 | 3, 7, 9 | Dentro del `if`, cambia `n == SECRETO` por `n = SECRETO`. ¿Qué pasa y por qué? |
| 5 | 16, 10, 30, 70 | En la primera pregunta cambia `&&` por `\|\|`. ¿Con qué edades sale ahora? |
| 6 | Tocar y soltar GND | Que el LED esté encendido cuando el cable está **suelto**. |
| 7 | GND, 3.3V, 5V | Agrega una cuarta zona, «AL MÁXIMO», de 1000 para arriba. |
| 8 | Clave 1111; luego 1234 y 600; luego 200 | Que a la tercera clave equivocada diga «Cuenta bloqueada». |

## Para recordar

```cpp
if (condicion) {
  // si es verdadera
} else if (otraCondicion) {
  // si la primera fue falsa y esta es verdadera
} else {
  // si ninguna fue verdadera
}
```

Errores que casi todos cometemos:

- Escribir `=` (guardar) en vez de `==` (comparar).
- Poner `;` después del paréntesis del `if`.
- Olvidar las llaves `{ }` y creer que el `if` abarca dos líneas: sin llaves abarca solo la primera.

---

## Respuestas (mira solo después de intentar)

1. **a)** `if (numero > 100)`. **b)** El mensaje «Es mayor que 10» sale **siempre**: el `;` termina el `if` ahí mismo y las llaves quedan sueltas. Con 10 no salía antes porque 10 **no** es mayor que 10.
2. `if (temperatura < 15)`, y ajusta los mensajes.
3. **a)** Dice «Suficiente»: el 10 también es `>= 6` y ya no se revisa nada más. **b)** Al principio: `if (calificacion == 10) { ... } else if (calificacion >= 9) ...`
4. Siempre dice «ADIVINASTE»: `n = SECRETO` guarda 7 en `n`, y un valor distinto de 0 cuenta como verdadero.
5. Con **cualquier** edad: todo número es mayor o igual que 15, o menor o igual que 18.
6. Cambia `== LOW` por `== HIGH` (y ajusta los mensajes).
7. Antes del último `else`: `else if (valor < 1000) { Serial.println("  -> ALTO"); }` y el `else` final pasa a decir «AL MÁXIMO».
8. Una posible solución: crea arriba `int fallos = 0;` y, al empezar `loop()`:

```cpp
if (fallos >= 3) {
  Serial.println("Cuenta bloqueada");
  while (true) {
  }                      // se queda aquí hasta presionar RESET
}
```

En el `else` de la clave equivocada suma `fallos = fallos + 1;` y, cuando la clave sea correcta, regresa `fallos = 0;`.

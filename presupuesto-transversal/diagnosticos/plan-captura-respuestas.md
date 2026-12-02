# Plan de captura de respuestas por lotes (Cuestionarios 1 y 2)

Las respuestas se capturan en las hojas `captura_C1` y `captura_C2` del Excel `concentracion-cuestionarios-aplicados.xlsx`, una fila por folio. El significado de cada columna está en la hoja `diccionario`. Los PDF, el Excel y las herramientas están fuera del repo, en `C:\Users\IPPI 11\Documents\IPPI\2026\diagnosticos-ti\`.

## Alcance

| | Cuestionario 1 (estudiantes) | Cuestionario 2 (18 años o más) |
|---|---|---|
| Folios | 55 (C1-00001 a C1-00055) | 34 (C2-00001 a C2-00034) |
| Páginas por folio | 5 | 9 |
| Casillas impresas | 197 | 282 |
| Campos de texto a mano | unos 15 por folio | unos 25 por folio, según el módulo |

**No se captura:** nombres ni medios de contacto (están solo en `datos_sensibles`). Si una respuesta abierta trae nombres propios, se anota "nombre omitido" y el nombre no se copia.

## Método: tres capas

1. **Lectura automática de casillas.** Cada página escaneada se alinea con el cuestionario en blanco y se mide la tinta dentro de cada casilla. Cada casilla queda como marcada, vacía o dudosa.
2. **Lectura visual de lo que la máquina no resuelve:** las casillas dudosas, el texto manuscrito, los números y la tabla de prioridades (G-01 del C1, E-01 del C2).
3. **Controles.** La columna `revisar` del Excel, reglas de plausibilidad (por ejemplo, ninguna opción única con dos marcas sin explicación) y una auditoría visual de folios completos en cada lote.

### Resultados de la calibración (ya hecha en el C1)

- El alineado funcionó en las 275 páginas del C1 (todas con más de 60 puntos de coincidencia). El lector también funciona en el C2.
- Contra mi lectura visual de dos conjuntos (las 162 casillas de G-06 de los 54 folios con respuesta legible y las 197 casillas del folio 1), no hubo ningún error seguro en esa muestra. **El piloto lo contradijo en parte:** con más folios y en la matriz C-04 aparecieron 10 casillas vacías que la máquina daba por marcadas (ver "Resultado del piloto").
- Aproximadamente el 12% de las casillas queda como dudosa (unas 24 por folio). Esas siempre se verifican a ojo.
- **Limitaciones:** las marcas muy finas o de lápiz tenue, las palomitas largas que invaden la casilla vecina (en las matrices se decide por renglón, no por casilla) y las hojas con el escaneo desalineado.

## Lotes

| Lote | C1 | Qué se hace |
|---|---|---|
| 0 (piloto) | folios 1 a 5 | Se prueba todo el flujo. Compuerta: la persona responsable revisa folios completos contra el PDF antes de seguir. |
| 1 | folios 6 a 15 | 10 folios |
| 2 | folios 16 a 25 | 10 folios |
| 3 | folios 26 a 35 | 10 folios |
| 4 | folios 36 a 45 | 10 folios |
| 5 | folios 46 a 55 | 10 folios |

El C2 sigue después de cerrar el C1: piloto con los folios 1 a 4, y luego lotes de 10 (5 a 14, 15 a 24 y 25 a 34).

## Avance

| Lote | Estado |
|---|---|
| 0 (C1, folios 1 a 5) | Capturado el 2026-11-27 (filas 3 a 7 de `captura_C1`). Revisados por el responsable los folios 2 y 3: una corrección de texto (G-02 del folio 3), ya aplicada. |
| 1 (C1, folios 6 a 15) | Capturado el 2026-11-27 (filas 8 a 17). Se siguió al lote 2 con el visto bueno del responsable. |
| 2 (C1, folios 16 a 25) | Capturado el 2026-11-27 (filas 18 a 27). Se siguió al lote 3 por indicación del responsable. |
| 3 (C1, folios 26 a 35) | Capturado el 2026-11-27 (filas 28 a 37). Se siguió al lote 4 por indicación del responsable. Los folios por verificar están en `folios-por-revisar.md`. |
| 4 (C1, folios 36 a 45) | Capturado el 2026-11-30 (filas 38 a 47). Se siguió al lote 5 por indicación del responsable. Los folios por verificar están en `folios-por-revisar.md`. |
| 5 (C1, folios 46 a 55) | Capturado el 2026-11-30 (filas 48 a 57). Con este lote los 55 folios del C1 quedan capturados. Los folios por verificar están en `folios-por-revisar.md`. |
| C2, piloto (folios 1 a 4) | Capturado el 2026-11-30 (filas 3 a 6 de `captura_C2`). Los folios por verificar están en `folios-por-revisar.md`. |
| C2, lote 1 (folios 5 a 14) | Capturado el 2026-11-30 (filas 7 a 16 de `captura_C2`). Los folios por verificar están en `folios-por-revisar.md`. |
| C2, lote 2 (folios 15 a 24) | Capturado el 2026-11-30 (filas 17 a 26 de `captura_C2`). Los folios por verificar están en `folios-por-revisar.md`. |
| C2, lote 3 (folios 25 a 34) | Capturado el 2026-12-01 (filas 27 a 36 de `captura_C2`). Con este lote los 34 folios del C2 quedan capturados. Los folios por verificar están en `folios-por-revisar.md`. |
| Cruce con la copia de revisión | Hecho el 2026-12-01: 49 celdas de la copia del responsable (`Y:`) aplicadas al original (ver "Cruce con la copia de revisión"). Los folios del C2 de los lotes 1 a 3 siguen por revisar. |

## Resultado del piloto (lote 0)

- Se leyeron a ojo las 25 páginas (5 folios) y se compararon casilla por casilla con la lectura automática: 985 casillas, 242 marcadas.
- **Con la regla inicial, la máquina dio 10 casillas por marcadas que estaban vacías.** Eran sombras de la marca de agua y celdas de la matriz C-04 (valores de 0.30 a 0.36 en una escala donde las marcas reales casi siempre pasan de 0.45). La lectura a ojo las corrigió todas. Por eso la lectura automática sola no basta.
- La regla se recalibró con esos mismos 985 casillas: ahora no hay errores y solo 3 casillas quedan como dudosas (0.3%). **Esa calibración se hizo con la misma muestra**, así que su acierto real se mide en el lote 1.
- Las marcas muy tenues de lápiz (se vieron en G-06 de otros folios) bajan el parecido con la casilla en blanco; con la regla nueva quedan como dudosas y se revisan a ojo.
- Se confirmó que lo que la máquina no resuelve se lee bien a ojo: la letra manuscrita es legible con un zoom por zona (edad, grado, "otro", respuestas abiertas, G-01).
- Respuestas que no cabían en la casilla y cómo se capturaron: horas con texto ("media", "temprano", "7am - 12am", "En la mañana") van en observaciones y solo se captura un número si es inequívoco ("media" = 0.5); C-01 sin marca pero con "Es mío" marcado se captura tal cual; C-05 con 4 marcas se captura con las 4 (la columna `revisar` avisa).

### Ajuste al método para el lote 1

El lote 1 (folios 6 a 15) se lee a ojo completo, además de la máquina, para medir el acierto de la regla fuera de la muestra del piloto. Si no hay errores seguros en esas ~2,000 casillas, los lotes 2 a 5 se leen a ojo solo en dudosas, texto y 3 folios completos por lote. Si los hay, se sigue leyendo todo a ojo.

## Resultado del lote 1 (folios 6 a 15)

- Se leyeron a ojo las 50 páginas y se compararon con la máquina: 1,970 casillas, 437 marcadas.
- **La regla del piloto falló fuera de su muestra:** 6 casillas marcadas con palomita fina o lápiz tenue quedaron como vacías. Además, una página (la 5 del folio 9) salió estirada en vertical (hasta 25 pt de desfase abajo) y la máquina midió casillas vecinas.
- **Un error fue mío:** en el folio 14 leí "Afromexicano" como marcada al ver la página completa; el recorte mostró que era solo la sombra gris del fondo y la máquina tenía razón. Se corrigió y quedó anotado.
- Correcciones a las herramientas: segunda pasada de alineado por bandas verticales (corrige el estirón); una casilla solo es "vacía" si además no tiene trazos fuera del cuadro; en la matriz C-04 se decide por renglón (gana la casilla con más tinta si saca ventaja clara; si la ventaja es corta queda dudosa); el detector de letra baja su umbral para captar lápiz muy tenue.
- Con esas reglas, en las 2,955 casillas de los 15 folios: 0 errores seguros y 35 dudosas (1.2%). **Otra vez es calibración con la misma muestra:** se vuelve a medir en el lote 2.
- Por eso el lote 2 también se lee a ojo completo. La reducción (solo dudosas, texto y 3 folios completos) se decide después de ese lote.

## Resultado del lote 2 (folios 16 a 25)

- Se leyeron a ojo las 50 páginas y se compararon con la máquina: 1,970 casillas, 458 marcadas en el lote.
- **La regla del lote 1 falló otra vez fuera de su muestra:** 5 casillas marcadas con lápiz tenue o gris claro (folios 18 y 22) quedaron como vacías. Por lo tanto **no se cumplió la condición para reducir la lectura a ojo.**
- Causa: ciertas casillas vacías miden siempre algo (sombras de la marca de agua, texto pegado a la casilla en B-05/B-06 "Otro", D-01 "¿Funciona?", E-04 "¿abiertos?"), parecido a una marca tenue.
- Corrección: cada casilla se compara con su propia línea base (percentil 10 de sus mediciones en los 55 folios; no usa mi lectura; archivo `baseline_C1.json`) y solo se llama "marcada" o "vacía" cuando los rasgos coinciden; si no, queda "dudosa". En la matriz C-04 se decide por renglón con los rasgos ajustados.
- Los umbrales de la regla nueva se fijaron viendo solo los folios 1 a 15 y se probaron en los 16 a 25: **0 errores seguros y 0.9 % de dudosas** (en los 15 de ajuste, 1 error y 1.3 %). La idea de la línea base nació de los fallos del lote 2, así que la prueba limpia es el lote 3.
- **No encontré errores míos de lectura en este lote** (en el lote 1 hubo uno). Todo desacuerdo con la máquina se resolvió mirando el recorte de la casilla.
- **Corrección de privacidad:** al revisar vi que, en el lote 1, una observación del folio 13 en `captura_C1` repetía una frase que está en `datos_sensibles`. Ya se quitó y se dejó la referencia. Desde ahora, antes de cerrar cada lote se busca en `captura_C1` cualquier texto o número de `datos_sensibles`.
- **Decisión para el lote 3:** se sigue leyendo todo a ojo, y la máquina funciona como segundo lector. Si el lote 3 sale con 0 errores seguros, se propone reducir desde el lote 4 a: dudosas, texto, y 3 folios completos por lote.

## Resultado del lote 3 (folios 26 a 35): primera prueba ciega de la regla nueva

Cada folio se leyó a ojo y se capturó **antes** de ver qué decía la máquina. Se compararon 1,970 casillas.

- **La regla dio 2 errores seguros**, así que **no se cumple la condición para reducir la lectura a ojo**:
  - Folio 28, E-04 "Sí": el contorno de la casilla está repasado con tinta y el interior está vacío; la máquina la dio por marcada.
  - Folio 35, D-02 "No alcanzan": la cola de la palomita de la opción de abajo ("No hay horario") entra en el borde de esta casilla; la máquina la dio por marcada.
  - Los dos son artefactos que una medida de tinta sola no distingue (tinta en el borde con el centro vacío). Si se quisiera reducir la lectura a ojo habría que añadir una medida del centro de la casilla y volver a probarla.
- **También me equivoqué yo, una vez:** en el folio 35 leí "Con ayuda" en el renglón "Programar" de C-04; el recorte mostró que la marca está en "Solo" y que la cola de la palomita del renglón de abajo cruza hacia arriba. La máquina tenía razón y la dejó señalada. Se corrigió antes de escribir en el Excel. Esto confirma el valor de que haya dos lectores.
- 18 casillas quedaron como dudosas (0.9 %); a ojo, 5 eran marcadas y 13 vacías.
- Casos especiales del lote: palomitas largas que cruzan renglones (folios 27, 35), círculos de tinta rellenos en lugar de palomitas (32), contorno repasado (28), marcas hechas con manchas (33 a 35), G-01 con solo palomitas sin orden (34 y 35, esta con 4 renglones), un folio sin edad ni sección A (35) y otro casi sin respuestas abiertas (31).
- Búsqueda de datos de `datos_sensibles` dentro de `captura_C1`: ninguna coincidencia.
- **Decisión para los lotes 4 y 5:** se sigue leyendo todo a ojo, con la máquina como segundo lector. Al terminar el C1 se evalúa si el C2 (que trae más texto y casillas) justifica probar la reducción con una medida nueva.

## Resultado del lote 4 (folios 36 a 45): segunda prueba ciega de la regla

Cada folio se leyó a ojo y se capturó **antes** de ver qué decía la máquina. Se compararon 1,970 casillas (425 marcadas).

- **0 errores seguros de la máquina y 0 errores míos.** Los dos lectores coincidieron en las 1,954 casillas que la máquina dio por seguras.
- 16 casillas quedaron como dudosas (0.8 %). Con un recorte de cada una: 6 estaban marcadas (palomitas con cola en B-02 y en la matriz C-04) y 10 vacías (sombras grises de la marca de agua).
- **La decisión no cambia:** en el lote 3 la regla dio 2 errores seguros con el mismo método, así que un lote limpio no basta para reducir la lectura a ojo. Entre los lotes 3 y 4 son 3,940 casillas con 2 errores seguros. El lote 5 también se lee completo. Si se quiere reducir en el C2, primero habría que medir el centro de la casilla y volver a probar.
- **Un dato de contacto no estaba registrado:** el folio 43 trae un usuario de Instagram en G-06 que no estaba en `registro` ni en `datos_sensibles`. Se agregó a `datos_sensibles` (con la nota de que se agregó en este lote y de que la lectura es aproximada) y se marcó el Sí en `registro`. Los nombres de los folios 42 y 44 ya estaban registrados; el folio 40 trae la palabra "Desconocido" en el campo de nombre, que ya se había dejado como no válido.
- Casos especiales del lote: casillas vacías con sombra gris del fondo (varios folios), texto en lápiz muy tenue (39), "Otro" escrito sin marcar la casilla (40), C-05 con 8 marcas (40), D-01 con "No hay nada de esto" y "Casi nada" a la vez (40), dos marcas en B-02 (41), G-01 con solo palomitas (41, 42) y con anotaciones a mano en la columna de solución (43), páginas 5 en blanco (38, 39) y tiempos de traslado escritos como minutos (42, 44).
- Búsqueda de datos de `datos_sensibles` dentro de `captura_C1` y `captura_C2`: sin datos personales (dos coincidencias eran la palabra común "carrera").
- Avisos de la columna `revisar`: folio 38 (F-01 más de 3), 40 (C-05 más de 3), 41 (B-02 varias marcas, C-05 más de 3, G-01 sin orden) y 42 (G-01 sin orden).

## Resultado del lote 5 (folios 46 a 55): tercera prueba ciega y cierre del C1

Cada folio se leyó a ojo y se capturó **antes** de ver qué decía la máquina. Se compararon 1,970 casillas (436 marcadas).

- La máquina dio **10 errores seguros** (en los lotes 3 y 4 habían sido 2 y 0), todos en tres folios difíciles:
  - **Folios 49 y 54 (lápiz muy tenue):** 4 casillas con marca gris clara que la máquina dio por vacías (F-03 "En la mañana" y C-04 "Buscar información / Solo" en el 49; B-02 "Bachillerato" y C-04 "Buscar información / Solo" en el 54). Con el recorte se ve la marca; la lectura a ojo era la correcta. Además, 21 y 11 casillas de esos dos folios quedaron como dudosas.
  - **Folio 55 (palomitas de un solo trazo con la cola larga):** 6 desacuerdos. La máquina mide solo el interior de la casilla; en este folio varias casillas solo tienen el arranque del trazo en el borde y el trazo cruza la casilla vecina. Ahí la decisión depende de a qué casilla pertenece cada trazo, y esa lectura es menos segura (queda en `folios-por-revisar.md`).
- **Un fallo de diseño de la línea base:** para casillas que casi todos marcan (por ejemplo B-02 "Bachillerato") el percentil 10 ya es nivel de marca, y la regla las descuenta de más: en la práctica esa casilla sale siempre como dudosa o como vacía. Para el C2 hay que calcular la línea base solo con casillas que tengan folios vacíos, o con otro criterio.
- **Un error mío corregido antes de escribir:** en el folio 55, C-02, solo había leído "Datos del celular"; la máquina dejó "Wi-Fi de la escuela" como dudosa y con un zoom vi un segundo trazo que arranca en esa casilla.
- 56 casillas quedaron como dudosas (2.8 %, contra 0.8-0.9 % en los lotes 3 y 4), sobre todo por los tres folios difíciles. Con un recorte de cada una se resolvieron a ojo.
- **Decisión:** se confirma que no se reduce la lectura a ojo. En los lotes 3 a 5 (5,910 casillas) la regla dio 12 errores seguros. Si se quisiera automatizar algo en el C2 haría falta medir el centro de la casilla, mirar los trazos que salen del borde y corregir la línea base antes de probar de nuevo.
- Contactos y nombres: `registro` ya coincidía con lo que se vio (nombre y contacto en el 46, contacto en el 47, nombre en el 48 y en el 55). No se agregó ningún registro nuevo ni se copió ningún dato personal a `captura_C1`.
- Búsqueda de datos de `datos_sensibles` dentro de `captura_C1` y `captura_C2`: sin coincidencias. La hoja `datos_sensibles` quedó igual que antes del lote.
- Avisos de la columna `revisar`: folio 46 (D-03 varias marcas), 48 (G-03 varias marcas) y 55 (C-05 más de 3).
- Casos especiales del lote: hoja completa en lápiz tenue (49 y 54), "Otro" escrito sin marcar la casilla (48 y 51), sin celular pero con respuestas a todo (48), dos marcas en un renglón de C-04 (50), formato marcado sin contenido (52), X grande sobre una casilla (55).

## Cierre del Cuestionario 1

Los 55 folios del C1 están en `captura_C1` con estado `Capturado`. Siguen pendientes la revisión contra el PDF (al final, según `folios-por-revisar.md`) y el paso a `Revisado`, que pone el responsable.

## Resultado del piloto del Cuestionario 2 (folios 1 a 4)

- **Preparación.** Se midieron los 34 folios del C2 (9 páginas cada uno; el alineado funcionó en las 306 páginas, todas con más de 60 puntos de coincidencia) y se calculó la línea base del C2 con el criterio corregido tras el lote 5 del C1: si una casilla casi siempre viene marcada (percentil 10 del contraste a nivel de marca) no se le descuenta línea base. Solo se omitió una (B-03 "Indígena").
- **Zonas de letra.** El C2 no usa las zonas fijas del C1. Se agregó a las herramientas un detector de bandas de letra (trazos que no están en la plantilla, agrupados por altura) que arma las tiras para leer a mano en cualquier página, y se descartan el encabezado, el pie y las colas de palomitas.
- **Lectura a ciegas.** Cada folio se leyó a ojo completo (9 páginas) y se capturó antes de ver la máquina. Se compararon 1,128 casillas (165 marcadas): **0 errores seguros de la máquina** y 17 dudosas (1.5 %), casi todas en la matriz B-10. Con un recorte de cada una se resolvieron: 4 marcadas y 13 vacías, igual que mi lectura. No hubo errores míos.
- **Lo propio del C2 que apareció.** `D-00` indica "Hogar" (pase a E) y aun así una persona contestó D1-02; dobles marcas en opción única (folio 3: C-01, C-04 y C-05; C-02 con 3 marcas); en E-01 una X sobre un número emborronado (folio 1); "30 años" escrito en la edad (folio 4); una persona de la sección D5 (docente) llenó solo las computadoras y el internet; un teléfono en el Talón (folio 2, solo en `datos_sensibles`).
- **Avisos de la columna `revisar`:** folio 3 (C-01, C-02, C-04 y C-05 con varias marcas).
- **Controles:** `registro` ya coincidía con lo visto (nombre en los 4; contacto solo en el 2); la hoja `datos_sensibles` quedó igual; no hay datos de `datos_sensibles` dentro de `captura_C1` ni `captura_C2`; 0 errores de fórmula tras recalcular.
- **Decisión:** el C2 también se lee completo a ojo, con la máquina como segundo lector; no se prueba reducir la lectura.

## Resultado del lote 1 del Cuestionario 2 (folios 5 a 14)

Cada folio se leyó a ojo completo (9 páginas) y se capturó **antes** de ver qué decía la máquina. Se compararon 2,820 casillas (506 marcadas).

- **La máquina dio 2 errores seguros:** la casilla "Solo" del primer renglón de B-10 ("Hacer llamadas o videollamadas") en los folios 5 y 10; en las dos hay una marca clara y la máquina la dio por vacía. Es el mismo tipo de falla del C1 (marca que arranca en el borde de la casilla).
- **Yo cometí un error de lectura:** en el folio 10, B-10, anoté como vacíos los renglones 5, 6, 8 y 10 de la columna "No sé / no lo hago" y sí traen marca. La máquina los dio por marcadas con seguridad, el recorte lo confirmó y lo corregí antes de escribir. Es la segunda vez que la máquina evita un error mío (la primera fue el folio 35 del C1).
- 28 casillas quedaron como dudosas (1.0 %); con un recorte de cada una se resolvieron a ojo (las de la matriz B-10 y las casillas vecinas a palomitas con cola larga). Todas coinciden con mi lectura final.
- **Decisión:** el C2 se sigue leyendo completo a ojo, con la máquina como segundo lector. En el piloto y este lote (3,948 casillas) la regla dio 2 errores seguros.
- **Lo propio de estos folios:**
  - 9 de los 10 marcaron "Hogar" en D-00 (pase a E), pero varias personas contestaron módulos que no les tocaban (folios 5, 8, 9, 10, 11, 13 y 14); se capturan todos.
  - E-01 viene con X o palomita sin orden en 5 de los 10 folios (5, 10, 12, 13 y 14) y con "1" repetido en los folios 6 y 7.
  - En C-04 "¿cuántos?" y en C-10 "horas" varias personas escribieron texto o rangos ("Hay varios lugares", "Como tres cibers", "Siber", "de 4 a 6"); van solo en observaciones, y se captura un número únicamente cuando es inequívoco (folios 12 y 14).
  - Folio 6: "1o de Primaria" escrito junto a "Primaria" sin marcar la casilla (se captura como anotación, columna B05a).
- **Contactos y nombres:** `registro` ya coincidía con lo visto (nombre en los 10 folios; teléfono en los folios 6, 10, 11 y 12; el folio 7 escribió "No tiene" y no es un contacto). No se agregó nada a `datos_sensibles` y no se copió ningún dato personal a `captura_C2`.
- **Controles:** búsqueda de datos de `datos_sensibles` dentro de `captura_C1` y `captura_C2` sin coincidencias; `datos_sensibles` quedó igual; 0 errores de fórmula tras recalcular. La columna `revisar` marca E-01 sin orden (folios 5, 10, 12, 13 y 14), E-01 con orden repetido (6 y 7) y D-00 con varias marcas (9).

## Resultado del lote 2 del Cuestionario 2 (folios 15 a 24)

Cada folio se leyó a ojo completo (9 páginas) y se capturó **antes** de ver qué decía la máquina. Se compararon 2,820 casillas (521 marcadas).

- **La máquina dio 7 errores seguros, todos en el folio 24:** un folio con palomitas de un solo trazo gris largo que termina dentro de la casilla (marca tenue y delgada). Se le escaparon 6 marcas claras (D-00 "Agricultura" y "Hogar", D1-06 "Registrar la marca", D2-02 "Plagas", B-10 "Llamadas / Con ayuda" y B-11 "Trámites") y una más que es un caso límite (C-02 "Lento", donde solo la cola del trazo toca la esquina). Es el mismo tipo de falla del C1 (lápiz tenue y trazos largos); en los otros 9 folios no hubo ningún error seguro.
- **No hubo errores míos de lectura en este lote.** Los 45 desacuerdos y casillas dudosas se resolvieron con un recorte de cada una y coinciden con mi lectura final. Una duda de mi lado (B-11 del folio 19) se resolvió con un zoom: son tres trazos diagonales que cruzan cada casilla.
- **Decisión:** el C2 se sigue leyendo completo a ojo. En el piloto y los lotes 1 y 2 (6,768 casillas) la regla dio 9 errores seguros.
- **Lo propio de estos folios:**
  - Los folios 20 a 24 se aplicaron el 25 de noviembre en otra localidad (Santa Ana Teloxtoc, Tehuacán); `registro` ya lo traía así.
  - Muchas personas marcaron más casillas de las permitidas: B-11 con 5 marcas (folios 17 y 24), D1-05 con 3 (23), D-00 con 2 o 3 casillas (16, 18, 23 y 24), C-01 y C-02 con varias marcas (24).
  - En los folios 18, 19 y 24 se llenaron módulos distintos de los marcados en D-00 (por ejemplo, D1 sin marcar "Artesanía"); la sección D5 solo la contestó el folio 17, que sí marcó "Docente o directivo". Se capturan todos.
  - Texto en la línea de "Otro" sin marcar la casilla (16 y 17) y números escritos sobre un trazo previo (folio 24, edad: no se capturó).
- **Contactos y nombres:** `registro` ya coincidía con lo visto (nombre en los 10 folios; contacto en los folios 15, 16, 20, 21 y 24). No se agregó nada a `datos_sensibles` y no se copió ningún dato personal ni ningún tema del Talón a `captura_C2`.
- **Controles:** búsqueda de datos de `datos_sensibles` dentro de `captura_C1` y `captura_C2` sin coincidencias; `datos_sensibles` quedó igual; 0 errores de fórmula tras recalcular. La columna `revisar` marca D-00 con varias marcas (folios 16, 18, 23 y 24), E-01 sin orden (16, 23 y 24), B-06 con varias marcas (17), B-11 con más de 3 (17 y 24), D1-05 con más de 2 (23) y C-01 y C-02 con varias marcas (24).

## Resultado del lote 3 del Cuestionario 2 (folios 25 a 34)

Cada folio se leyó a ojo completo (9 páginas) y se capturó **antes** de ver qué decía la máquina. Se compararon 2,820 casillas (598 marcadas).

- **La máquina dio 14 errores seguros**, todos casillas que sí traen marca: palomitas de un solo trazo largo o muy tenue cuyo arranque queda en el borde de la casilla y deja el interior vacío (folio 29: C-06, C-09 y D4-01; folio 32: B-09, D1-05 y D2-04; folio 33: C-05, C-08 y B-10), más la casilla "Solo" del primer renglón de B-10 del folio 25. Es la misma falla de los lotes anteriores. En los folios 26, 27, 28, 30, 31 y 34 no hubo errores seguros de la máquina.
- **La máquina detectó dos errores míos, los dos en el folio 33:** E-04 "Productores" y E-07 "Sí" las había leído como vacías y la máquina las dio por marcadas con seguridad. Con el recorte de cada una vi que el trazo arranca en la casilla (E-04) y que hay una palomita dibujada sobre la casilla (E-07), y las corregí antes de escribir. Además cambié E-04 "Mujeres" a marcada (misma razón, lectura menos segura) y C-08 "No sabe" a no marcada (solo un trazo pequeño en la esquina). Los 82 desacuerdos y casillas dudosas se revisaron con un recorte de cada una; esas cuatro del folio 33 quedan en `folios-por-revisar.md`.
- **Decisión:** el C2 se leyó completo a ojo en todos los lotes. En el piloto y los 3 lotes (9,588 casillas) la regla dio 23 errores seguros, así que no se justifica reducir la lectura a ojo con esta regla.
- **Lo propio de estos folios:**
  - Folios 25 a 27 de Santa Ana Teloxtoc (Tehuacán), 25 de noviembre; folios 28 a 34 de San Juan Atzingo y San Gabriel Chilac, 24 de noviembre.
  - Varias personas marcaron más de lo permitido: B-11 con 7 y 5 opciones (folios 29 y 31), C-06 con 7 y 4 (29 y 33), C-09 con las 11 opciones (29), D-00 con dos casillas (29 y 31), D1-04 con varias opciones (29, 32 y 34, en el 34 contradictorias: "En cuaderno" y "No las lleva"), D1-05 con 3 (29).
  - E-01 con palomitas o rayas sin número en 4 de los 10 folios (29, 32, 33 y 34) y con 4 prioridades numeradas en lugar de 3 (folio 31).
  - Folio 29: la persona marcó casi todo en B-10, B-11, C-06, C-09 y D1; lectura menos segura en las casillas con solo el arranque del trazo.
  - Folio 32: lápiz muy tenue en toda la hoja (marcas de tamaño muy pequeño dentro de las casillas de B-10).
  - D5 la contestaron los folios 31 (preescolar, 28 estudiantes, 5 docentes, 5 computadoras que funcionan) y 32 (5 computadoras, ninguna funciona, sin nivel ni número de estudiantes); el folio 31 marcó "Docente o directivo" y "Cargo comunitario" a la vez y el 32 marcó "Artesanía".
- **Contactos y nombres:** `registro` ya coincidía con lo visto (nombre en los 10 folios; teléfono en los folios 25, 27, 28, 29, 31, 32, 33 y 34; tema del Talón en 28, 29, 31, 32 y 34). No se agregó nada a `datos_sensibles` y no se copió ningún dato personal ni ningún tema del Talón a `captura_C2`.
- **Controles:** `datos_sensibles` quedó igual; la búsqueda de datos sensibles en `captura_C1` y `captura_C2` solo encontró el nombre de la localidad "San Gabriel Chilac" (no es dato personal); 0 errores de fórmula tras recalcular. La columna `revisar` marca D-00 con varias marcas (29 y 31), B-11 con más de 3 (29 y 31), C-06 con más de 3 (29 y 33), C-09 con más de 3 (29), D1-04 con varias marcas (29, 32 y 34), D1-05 con más de 2 (29), E-01 sin orden (29, 32, 33 y 34) y E-01 con más de 3 órdenes (31).

## Cierre del Cuestionario 2

Los 34 folios del C2 están en `captura_C2` con estado `Capturado`. Con el C1 son 89 folios capturados en total. Siguen pendientes la revisión contra el PDF (al final, según `folios-por-revisar.md`) y el paso a `Revisado`, que pone el responsable.

## Cruce con la copia de revisión (2026-12-01)

Mientras se capturaban los lotes 1 a 3 del C2, el responsable hizo una copia del Excel en `Y:\Proyecto Diagnosticos\consentracion` y avanzó la revisión contra el PDF en esa copia. La copia traía el C1 completo y el piloto del C2; en `captura_C2` era idéntica al respaldo `concentracion-antes-c2-lote1.xlsx`. El 2026-12-01 se cruzó con el original de `diagnosticos-ti`:

- **Método:** comparación celda por celda de las 7 hojas entre la copia y los respaldos de cada lote, para fijar la base común (el estado del original al momento de la copia) y separar lo que cambió el responsable de lo que se capturó después. Se aplicaron al original solo las celdas que cambió el responsable, y para cada una se comprobó que el original no la hubiera tocado (sin conflictos).
- **Resultado:** 49 celdas aplicadas (20 en `captura_C1`, 29 en `datos_sensibles`); `captura_C2` quedó igual, con los lotes 1 a 3 intactos. Las demás hojas, los estilos y los 89 PDF son idénticos en ambos lados.
- **Observaciones:** se reescribieron 15 notas de `observaciones_captura` del C1 que describían como dudoso algo que el responsable ya corrigió (por ejemplo "se deja sin capturar" donde ahora hay un valor).
- **Controles:** 0 errores de fórmula tras recalcular; 55 de 55 folios del C1 y 34 de 34 del C2 en `Capturado`; la búsqueda de nombres y teléfonos de `datos_sensibles` (ya con las correcciones) en `captura_C1`, `captura_C2` y `registro` no encontró coincidencias reales.
- **Respaldo previo al cruce:** `respaldos\concentracion-antes-cruce-copia-Y.xlsx`.
- **Pendiente de la revisión:** los folios del C2 de los lotes 1 a 3 no estaban en la copia y siguen por revisar; ningún folio está en `Revisado`.

## Qué se hace en cada lote

1. Lectura automática de casillas de todos los folios del lote.
2. Decisión por pregunta: opción única y matriz se deciden por renglón o por pregunta (gana la casilla con más tinta; si hay dos fuertes, se capturan las dos y se marca para revisar); opción múltiple se decide casilla por casilla.
3. Lectura visual de las casillas dudosas, con recortes de la casilla y su etiqueta.
4. Lectura visual del texto manuscrito: una hoja de campos por folio (edad, grado, textos de "Otro", respuestas abiertas, horas, G-01).
5. Escritura en la hoja de captura con estado `Capturado` y las dudas anotadas en `observaciones_captura`.
6. Controles: columna `revisar`, conteo de marcas por pregunta y auditoría visual de 2 folios completos por lote.
7. Reporte del lote: folios capturados, dudas resueltas, observaciones y anomalías.
8. Se borran las imágenes temporales, porque son copias de las hojas.

## Reglas de lectura

- **Marcada:** casilla rellenada, con X o con palomita, dentro o cruzando el cuadro. Se captura `1`.
- **Tachada o borrada:** no marcada, con nota en observaciones.
- **Dos marcas en una opción única:** se capturan las dos (la columna `revisar` lo avisa). No se elige una por la persona.
- **Sin respuesta:** se deja vacío.
- **Matriz:** `Solo`, `Con ayuda`, `No sé` (en el C2, `No sé / no lo hago`). `Varias marcas` si marcó más de una.
- **Prioridades (G-01 del C1, E-01 del C2):** el orden que anotó (1, 2, 3… aunque pase de 3) o `X` si solo palomeó sin orden.
- **Texto manuscrito:** transcripción literal, con la ortografía de la persona. Lo ilegible se escribe `[ilegible]` o `[dudoso: …]`.
- **Números con rango o texto** (por ejemplo "2 a 3 horas"): se anota en observaciones y solo se captura un valor si es inequívoco.

## Revisión y compuertas

- **Después del piloto:** el equipo revisa 2 de los 5 folios completos contra el PDF. Si hay más de 2 diferencias por folio, se ajusta el método antes del lote 1.
- **Después de cada lote:** se entrega el reporte y se sigue al lote siguiente cuando el responsable lo indique. **Desde 2026-11-30 la revisión de folios contra el PDF se deja para el final:** los folios con duda (los 3 de mayor duda por lote y las lecturas dudosas) se anotan en [folios-por-revisar.md](folios-por-revisar.md) y se atienden cuando termine la captura.
- **Estado de la fila:** `Capturado` lo pongo yo; `Revisado` lo pone otra persona después de comparar contra el PDF.

## Hallazgos del instrumento que afectan la captura

- En el Cuestionario 2, B-04 ("¿Qué lengua(s) habla?") se imprimió **sin casilla** en la opción "Otro: ________". La respuesta, si existe, queda en el texto, no en una casilla.
- G-01 (C1) pide anotar "1, 2 y 3", pero varios estudiantes numeraron hasta 10, otros solo palomearon y otros lo dejaron vacío. E-01 (C2) ni siquiera pide numerar y casi todas las personas usan una X.
- En el C2 hay personas que llenaron módulos D1 a D5 que no les tocaban según D-00. Se capturan todos.

## Decisiones confirmadas (2026-11-27)

1. **Tamaño de lote y compuertas:** piloto de 5 folios y luego lotes de 10, con revisión de 3 folios entre lotes.
2. **Quién revisa:** el responsable del proyecto, después de la captura. Yo dejo `Capturado`; `Revisado` lo pone esa persona.
3. **Reglas de lectura:** tachada se toma como no marcada; dos marcas en opción única se capturan las dos; G-01 admite orden hasta 11 o X.

## Decisiones confirmadas (2026-11-30)

4. **Revisión al final:** los folios por verificar contra el PDF se registran en [folios-por-revisar.md](folios-por-revisar.md) y se revisan cuando termine la captura, no entre lotes.

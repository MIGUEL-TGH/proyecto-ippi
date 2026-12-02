# Folios por revisar contra el PDF (se atienden al final)

Aquí se anotan los folios cuya captura conviene verificar contra el PDF. La revisión se hace **al final**, cuando termine la captura de todos los lotes. Mientras tanto la captura sigue avanzando y esta lista crece.

Los PDF y el Excel están fuera del repo, en `C:\Users\IPPI 11\Documents\IPPI\2026\diagnosticos-ti\`. Este archivo solo dice **qué campo mirar y por qué**; no copia respuestas, nombres ni medios de contacto. Cada fila de captura trae además el detalle en la columna `observaciones_captura`.

## Cómo se usa

1. Abrir el PDF del folio y la fila indicada de `captura_C1` (o `captura_C2`).
2. Comparar el campo señalado. Si hay que corregir, se corrige en el Excel.
3. Cambiar el estado de la fila a `Revisado` en el Excel y anotar aquí el resultado.

Estado de cada renglón de esta lista: `Pendiente`, `Revisado` (coincide), `Corregido` o `Corregido en parte` (había diferencia y se corrigió) o `Sin cambios en la copia de Y:` (ver abajo; no se sabe si se verificó y coincide o si no se revisó).

Los renglones con ★ son los que se propusieron como revisión mínima de cada lote (los de mayor duda). Los demás son dudas menores de lectura.

## Cruce con la copia de revisión (2026-12-01)

El responsable trabajó la revisión en una copia del Excel (`Y:\Proyecto Diagnosticos\consentracion`, última modificación 2026-11-30 17:57). Esa copia traía el C1 completo y el piloto del C2 (folios 1 a 4); **no traía los lotes 1 a 3 del C2**. El 2026-12-01 se cruzó con el original de `diagnosticos-ti`:

- **Se aplicaron al original 49 celdas de la copia:** 20 en `captura_C1` (textos corregidos y 5 cambios de marcas o números) y 29 en `datos_sensibles` (nombres, un teléfono, un usuario de red social, filas sin contacto y notas de lectura quitadas). No hubo ediciones en `captura_C2`.
- **Sin conflictos:** el original no había tocado esas celdas desde que se hizo la copia. Los lotes 1 a 3 del C2 del original se conservaron tal cual.
- **15 observaciones de `captura_C1` se actualizaron** para que no contradigan las correcciones (folios 21, 23, 27, 28, 30, 32, 33, 34, 35, 40, 41, 43, 46, 49 y 51).
- **Estado:** la copia no cambió ningún `estado_captura`; los 89 folios siguen en `Capturado`. Poner `Revisado` queda al responsable.
- Respaldo del original antes del cruce: `respaldos\concentracion-antes-cruce-copia-Y.xlsx`.
- A partir de aquí el archivo de trabajo es **uno solo**, el original de `diagnosticos-ti`; si se vuelve a trabajar en una copia, hay que avisar para cruzar otra vez.

## Pendientes

### Lote 0 (C1, folios 1 a 5)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00005 | 7 | C-07 "Otro": lectura dudosa. F-02: renglones 2 y 3 con trazo tenue (lectura aproximada). | Sin cambios en la copia de Y: (2026-11-30) |

### Lote 1 (C1, folios 6 a 15)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00007 | 9 | G-02: última palabra dudosa (trazo tenue). | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00008 | 10 | G-05: una palabra dudosa. | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00010 | 12 | G-04: una palabra dudosa. | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00012 | 14 | G-02: transcripción aproximada (la segunda línea empieza con una letra poco clara). | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00015 | 17 | G-01: el número de "Venta en línea" se leyó como 3 (trazo dudoso). | Sin cambios en la copia de Y: (2026-11-30) |

### Lote 2 (C1, folios 16 a 25)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00017 | 19 | D-04: algunas palabras de lectura aproximada. | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00018 | 20 | D-04, F-02, G-02 y G-05 escritos en lápiz muy tenue. Una palabra dudosa en D-04 y otra en G-02. Además hubo casillas con marca tenue de lápiz. | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00021 | 23 | D-04 y G-02: una palabra ilegible en cada uno. | Corregido en parte (copia de Y:, 2026-11-30): G-02. D-04 sin cambios. |
| C1-00022 | 24 | Casillas marcadas con lápiz tenue (se leyeron a ojo). | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00023 | 25 | G-02 y G-04: palabras dudosas. | Corregido (copia de Y:, 2026-11-30): G-02 y G-04. |
| C1-00024 | 26 | G-01, renglón "Reparación": hay un garabato junto al número (parece tachadura). Se capturó el número. | Sin cambios en la copia de Y: (2026-11-30) |

### Lote 3 (C1, folios 26 a 35)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00027 | 29 | G-04: lectura dudosa. | Corregido (copia de Y:, 2026-11-30): G-04. |
| ★ C1-00028 | 30 | E-01 y E-04 con el contorno de la casilla repasado y el interior vacío (se tomaron como no marcadas). D-05: "horas" tachado y "minutos" (se capturó 0.25 h). F-02: primera palabra dudosa. | Corregido en parte (copia de Y:, 2026-11-30): F-02. E-01, E-04 y D-05 sin cambios. |
| C1-00030 | 32 | D-05: "horas" tachado y "minutos" (se capturó 0.33 h). F-02: última palabra dudosa. | Corregido en parte (copia de Y:, 2026-11-30): F-02. D-05 sin cambios. |
| C1-00032 | 34 | B-05: el texto de la variante está cubierto por un garabato. D-05: "horas" tachado y "minutos" (se capturó 0.5 h). Círculos de tinta rellenos en lugar de palomitas. | Corregido en parte (copia de Y:, 2026-11-30): B-05 (se quitó el texto cubierto por el garabato) y B-02 grado. D-05 y los círculos sin cambios. |
| C1-00033 | 35 | D-05: dígito con repaso y garabato (parece 9). No se capturó número. | Corregido (copia de Y:, 2026-11-30): D-05 horas = 2. |
| ★ C1-00034 | 36 | Marcas hechas con manchas de tinta. F-04 "Historia y cultura": solo un trazo pequeño dentro de la casilla (se tomó como marcada, lectura menos segura). F-04 "Otro": trazo ilegible. "Otro" marcado sin texto en B-07, C-06, D-02 y E-05. | Corregido en parte (copia de Y:, 2026-11-30): F-04 "Historia y cultura" quedó sin marca y se quitó el texto ilegible de F-04 "Otro" (la casilla sigue marcada). Los "Otro" sin texto, sin cambios. |
| ★ C1-00035 | 37 | Sección A y edad en blanco. G-01: 4 renglones con palomita y sin número. C-04: las palomitas tienen la cola larga y cruzan hacia el renglón de arriba. | Corregido en parte (copia de Y:, 2026-11-30): G-01 quedó con 3 renglones (se quitó "Equipo para la escuela"). C-04 sin cambios. |
| C1-00031 | 33 | Control sugerido: casi solo casillas y ninguna respuesta abierta. Hay una escritura fantasma (transparencia del reverso) junto a "Secundaria", sin marca real. | Sin cambios en la copia de Y: (2026-11-30) |

### Lote 4 (C1, folios 36 a 45)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00039 | 41 | D-04 y F-02 (qué problema) escritos en lápiz muy tenue; lectura probable. La página 5 está en blanco. | Sin cambios en la copia de Y: (2026-11-30) |
| ★ C1-00040 | 42 | B-05: escribió un texto en "Otro" sin marcar la casilla (se capturó el texto y la casilla quedó vacía). C-01: sin opción de celular, pero con "Es mío" y una nota. C-05: 8 marcas. D-01: "No hay nada de esto" y "Casi nada" a la vez. D-04: una palabra tachada. | Corregido en parte (copia de Y:, 2026-11-30): B-05, se marcó la casilla "Otro". C-01, C-05, D-01 y D-04 sin cambios. |
| ★ C1-00041 | 43 | B-01 en blanco. B-02: dos casillas marcadas. D-04: un trazo que no se entiende. G-01: 4 renglones con palomita y sin número. G-04: lectura "campotadora" (probablemente "computadora"). G-05: tachón sin texto legible. | Corregido en parte (copia de Y:, 2026-11-30): G-04. B-02, D-04, G-01 y G-05 sin cambios. |
| ★ C1-00043 | 45 | G-01: anotaciones a mano junto a los 3 renglones numerados (van en observaciones). E-04 "cuántos": respuesta en texto, no en número. D-04: la frase queda cortada. G-06: contacto que se agregó a `datos_sensibles` (ver abajo). | Corregido en parte (copia de Y:, 2026-11-30): D-04 (se completó la última palabra) y el contacto de `datos_sensibles`. G-01 y E-04 sin cambios. |

### Lote 5 (C1, folios 46 a 55)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C1-00046 | 48 | D-03: dos casillas marcadas ("En mi casa" y "No la puedo hacer"). D-04: una palabra dudosa. G-01: el 1 de "Internet" tiene un pie largo. B-05: marcó "Otro" sin texto. | Corregido en parte (copia de Y:, 2026-11-30): D-04. D-03, G-01 y B-05 sin cambios. |
| C1-00048 | 50 | C-01 "No" y C-02 "No me conecto", pero contestó el resto. C-07, E-05 y F-04: texto escrito en "Otro" sin marcar la casilla. G-03: dos casillas marcadas. | Sin cambios en la copia de Y: (2026-11-30) |
| ★ C1-00049 | 51 | Hoja completa en lápiz muy tenue (21 casillas que la máquina dejó como dudosas). G-01: el número de "Sala de cómputo" está escrito sobre un trazo previo (se leyó 2). G-04: "compotadora". | Corregido en parte (copia de Y:, 2026-11-30): G-04. G-01 y las casillas tenues sin cambios. |
| C1-00050 | 52 | C-04, renglón "Enviar fotos o documentos...": palomita en "Solo" y en "Con ayuda" (se capturaron las dos). En "Hacer un trabajo en computadora" y "Programar", "Solo" trae solo una mota. | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00051 | 53 | B-04: texto escrito en "Otro" sin marcar casilla. D-04: la última palabra es un trazo suelto. G-04: "carera". | Corregido en parte (copia de Y:, 2026-11-30): G-04. B-04 y D-04 sin cambios. |
| C1-00052 | 54 | E-05: 4 marcas. F-04: sin contenido marcado, solo los formatos Video e Imágenes. G-06: en la línea de contacto escribió "Sí" (no es un medio de contacto). | Sin cambios en la copia de Y: (2026-11-30) |
| C1-00053 | 55 | C-05: "Otro" con texto. D-01: "No hay nada de esto" y "Casi nada" a la vez. E-04 y F-03: respuestas en texto o rango (solo en observaciones). | Sin cambios en la copia de Y: (2026-11-30) |
| ★ C1-00054 | 56 | Hoja completa en lápiz tenue. B-05: escribió "NO" en la variante. G-02: el texto continúa en otra línea. | Sin cambios en la copia de Y: (2026-11-30) |
| ★ C1-00055 | 57 | Palomitas de un solo trazo con la cola larga; varias casillas solo tienen el arranque del trazo y la máquina las vio vacías. C-02: "Wi-Fi de la escuela" marcada solo por el arranque de un trazo. C-05: 7 marcas ("Aprender", "Videos y música" y "Comunicarme" por el arranque del trazo). F-01: "Reparación" y "Seguridad digital" por el arranque del trazo; "Video y radio comunitaria" se tomó como vacía (la cola de "Seguridad digital" pasa junto a su casilla). D-02 por qué: trazo corto sobre "No hay horario" (no se tomó como marca). C-04 "Arreglar un celular": "Con ayuda" por el arranque del trazo. G-01: el número de "Sala de cómputo" se leyó 3 (trazo poco claro). G-06: X grande sobre "No" (se tomó como marca, no como tachadura). D-07 texto: "¿que agon una?". | Corregido en parte (copia de Y:, 2026-11-30): D-07 texto y G-05. Las marcas de trazo largo, G-01 y G-06 sin cambios. |

### Cuestionario 2

#### Piloto (C2, folios 1 a 4)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| ★ C2-00001 | 3 | E-01: el renglón "Equipo para la escuela" trae una X grande sobre un trazo emborronado que parece un 1 (se capturó X; puede ser un 1 tachado). | Sin cambios en la copia de Y: (2026-11-30) |
| C2-00002 | 4 | D-00 "Hogar" (pase a E) pero contestó D1-02 ("No"), que se capturó. Teléfono en el Talón (ver abajo). | Sin cambios en la copia de Y: (2026-11-30) |
| ★ C2-00003 | 5 | Dobles marcas en opción única: C-01, C-04 y C-05 (se capturaron las dos); C-02 con 3 marcas. B-03 sin marca. B-06 sin tipo de celular pero con "Lo comparto". E-02: letra difícil, palabras marcadas `[dudoso: …]`. | Sin cambios en la copia de Y: (2026-11-30) |
| C2-00004 | 6 | B-01 escrito "30 años" (se capturó 30). B-06 sin "Es mío" ni "Lo comparto". D5-01 "Docentes" en blanco; D5-02 solo computadoras e internet. | Sin cambios en la copia de Y: (2026-11-30) |

#### Lote 1 (C2, folios 5 a 14)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C2-00005 | 7 | B-10, "Hacer llamadas o videollamadas": marca en "Solo" y en "Con ayuda" (se capturaron las dos; la máquina no vio la de "Solo"). E-01: dos X pequeñas sin número. D-00 "Hogar" pero contestó varios módulos de D1 a D5. | Pendiente (no estaba en la copia de Y:) |
| C2-00006 | 8 | B-05: "1o de Primaria" escrito junto a "Primaria" sin marcar la casilla (se capturó como anotación). B-10: "No sé / no lo hago" en los 10 renglones. E-01: dos "1" (en "Equipo para la escuela" y en "Reparación y mantenimiento"). | Pendiente (no estaba en la copia de Y:) |
| C2-00007 | 9 | B-10: "No sé / no lo hago" en los 10 renglones. E-01: dos "1" (igual que el folio 6). E-02 y E-03 casi idénticos a los del folio 6. Talón: escribió "No tiene" y "ninguno". | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00008 | 10 | E-01: el número de "Contenidos digitales en nuestra lengua" se parece a un 9 y se capturó 2 (por la secuencia 1-2-3). C-02: "No hay internet" aunque se conecta con datos del celular. C-08: "Sí" y "Muy útil" con "¿qué fue?" en blanco. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00009 | 11 | D-00: marcó "Salud o cuidados" y "Hogar" (dos casillas); contestó D1 completo hasta D1-06 aunque no marcó "Artesanía". D1-05: marcó dos. C-04 "¿cuántos?": "Hay varios lugares" (texto). B-01: se lee 33. C-08: marcó "No" pero contestó la utilidad ("Poco"). | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00010 | 12 | **Folio con la lectura que corregí:** B-10, renglones 5, 6, 8 y 10 de "No sé / no lo hago" (verificar). D-00 "Hogar" pero contestó D1, D2, D3, D4 y D5 completos (386 estudiantes, 14 docentes, "asta sexto grado"). D5-02: puso una palomita en lugar del número de computadoras y "no" en las que funcionan (capturé 0). C-04 "¿cuántos?": "Pocos y serenta una computadora" (palabra dudosa). B-04: marcó Español y Mazateco y escribió "nahuatl Sierra negra" en la variante. D3-01: "tehuacán" dudosa. E-01: tres X sin número. | Pendiente (no estaba en la copia de Y:) |
| C2-00011 | 13 | D-00 "Servicios / turismo": contestó D3 completo y también D1-03 y D1-04. B-06 sin tipo de celular. Talón: teléfono (ver abajo). | Pendiente (no estaba en la copia de Y:) |
| C2-00012 | 14 | B-10: palomitas con cola larga hacia la derecha (se asignó cada una a la casilla donde cae el cuadro). B-06: "Lo comparto" sin tipo de celular. E-01: dos palomitas sin número. C-10: marcó "Tarde" y "Fin de semana". | Pendiente (no estaba en la copia de Y:) |
| C2-00013 | 15 | C-04 "¿cuántos?": "Como tres cibers" (texto). C-11: marcó 3 contenidos. D-00 "Hogar" pero contestó D1 y D4. B-10 con palomitas muy tachadas. E-01: tres X sin número. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00014 | 16 | D-00: "Salud o cuidados" trae solo un punto de tinta (no se tomó como marca) y "Hogar" sí está marcada; contestó D1, D2, D3 y parte de D4. C-04 "¿cuántos?": "Siber" (texto). D1-07 y D2-04: lectura de palabras con faltas de ortografía. | Pendiente (no estaba en la copia de Y:) |

#### Lote 2 (C2, folios 15 a 24)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C2-00015 | 17 | E-02: la palabra "necesidades" está en lápiz muy tenue (lectura probable). B-10: "Solo" en los 10 renglones. Teléfono en el Talón (ver abajo). | Pendiente (no estaba en la copia de Y:) |
| C2-00016 | 18 | B-01: "5 [tachado] (57)" (se capturó 57). D-00: marcó "Artesanía" y "Hogar". D1-05 y D1-06: texto en la línea de "Otro" sin marcar la casilla ("No menciono ninguno" y "Desconce"). B-10: "No sé / no lo hago" en 9 renglones. Teléfono en el Talón. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00017 | 19 | B-06: marcó "Sí, de botones" y "Sí, smartphone" y escribió una nota pequeña ("no") sobre la casilla de "de botones"; en otros aparatos hay otra nota igual sobre "Tableta" (que sí está marcada). B-11: 5 marcas (el límite es 3). B-13: texto "Desconfianza." en "Otro" sin marcar la casilla. D5-01: el número de estudiantes se lee "1_0" con el dígito del centro repasado (no se capturó). D5-02: porcentajes en lugar de cantidades (solo en observaciones). E-01 a E-07 en blanco. | Pendiente (no estaba en la copia de Y:) |
| C2-00018 | 20 | B-04: variante escrita "nahuatl olegra negra" (palabra dudosa). D-00: marcó "Comercio" y "Agricultura / ganadería"; contestó D1 sin marcar "Artesanía". D1-07: palabra tachada ilegible. E-01: a cada número le agregó una palomita. | Pendiente (no estaba en la copia de Y:) |
| C2-00019 | 21 | C-01: "TLIXCO" en "¿dónde NO hay?" (lectura dudosa). D-00 y E-05: marcó "Otro" sin escribir texto. D1-07: "bajarle" dudosa. Palomitas con el trazo largo que baja desde arriba a la izquierda. | Pendiente (no estaba en la copia de Y:) |
| C2-00020 | 22 | C-10: horas, el dígito parece un 2 con rizo arriba (se capturó 2). E-01: 1, 2 y 3 con una X al lado de cada uno. B-04: marcó N'guiva y Español sin variante. Teléfono y tema en el Talón. Fecha escrita 25 de noviembre (registro ya dice 2026-11-25). | Pendiente (no estaba en la copia de Y:) |
| C2-00021 | 23 | B-04: marcó solo N'guiva (no Español). C-01: "No hay" aunque describe cómo es el internet. C-04: "No sabe". Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |
| C2-00022 | 24 | D1-07: "una desebradora" (probablemente "desfibradora"). E-03: "que benga comición" (probablemente "que venga comisión"). Sin B-12 ni E-06. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00023 | 25 | D-00: marcó "Artesanía" y "Hogar". D1-05: 3 marcas (el límite es 2). C-10 "A pie": la palomita sale de la casilla hacia el texto (se tomó como marcada). D1-07: "hilo?" dudosa. E-01: solo una X sin número. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00024 | 26 | **Folio más difícil del lote.** Cada palomita es un solo trazo gris largo que termina dentro de la casilla (la máquina no vio 7 de ellas). B-01: el número está escrito sobre un trazo previo y se lee "81." o "31." (no se capturó). B-11: 5 marcas ("Trámites o servicios" con el trazo más tenue). C-01: dos marcas. C-02: 3 marcas; "Lento" solo tiene la cola del trazo sobre la esquina de la casilla (lectura menos segura). D-00: 3 marcas. B-10 renglones 4, 7 y 8 con marca tenue. D1-07 "foros" dudosa. Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |

#### Lote 3 (C2, folios 25 a 34)

| Folio | Fila | Qué verificar | Estado |
|---|---|---|---|
| C2-00025 | 27 | B-10: palomitas con cola larga hacia la derecha (se asignó cada una a la casilla donde cae el cuadro). C-10 horas: "9" con rizo (lectura menos segura). E-01: un 3 de trazo poco claro. Teléfono en el Talón. | Pendiente (no estaba en la copia de Y:) |
| C2-00026 | 28 | Hoja con ruido de escaneo. B-10: en "Hacer un trámite" la casilla "Con ayuda" trae solo una mota. Sin datos de contacto. | Pendiente (no estaba en la copia de Y:) |
| C2-00027 | 29 | C-04 "¿cuántos?": "sí 1 lugar" (se capturó 1). C-10 horas: "3 horas". Teléfono en el Talón. | Pendiente (no estaba en la copia de Y:) |
| C2-00028 | 30 | D-00 "Cargo comunitario" pero contestó D1 a D4 completos. C-04: "Siete" (se capturó 7). B-10: palomitas cruzadas. Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00029 | 31 | **Folio más difícil del lote.** La persona marcó casi todo con trazos largos. B-11: 7 opciones; C-06: 7; C-09: las 11 (varias solo con el arranque del trazo: "Cuentas y hoja de cálculo", "Venta en línea y fotografía", "Contenidos en mi lengua", "Seguridad digital"); C-06 "Servicios de salud" y "Avisos y emergencias"; D4-01 "Llamada de celular" (trazo largo hasta la pregunta); D-00 con dos casillas; D1-04 con 3; D1-05 con 3. E-01: cinco rayas sin número. C-08: marcó "No sabe" pero contestó la utilidad "Muy útil". Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |
| C2-00030 | 32 | D-00 "Otro" sin texto (pase a E) pero contestó D1-01 a D1-05. E-01: 1, 3 y 2. C-04 "No sabe". Sin datos de contacto. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00031 | 33 | D-00: "Docente o directivo" y "Cargo comunitario" a la vez; contestó D1 a D5 (D5: preescolar, 28 estudiantes, 5 docentes, 5 computadoras). E-01: cuatro prioridades (1, 2, 4 y 3; el 4 es de trazo claro). D3-04: "Perifonco" (probablemente "Perifoneo"). D1-02: la casilla "Sí" trae solo un punto. B-11: 5 marcas. Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00032 | 34 | **Lápiz muy tenue.** B-10: marcas muy pequeñas dentro de las casillas "Solo" (se tomaron como marcadas en los 10 renglones). B-09: "Hijos o nietos" solo con una marca pequeña (menos segura). D1-05 "Fotos del producto": marca pequeña (menos segura). E-01: solo una marca oscura y borrosa en "Sala de cómputo" (se capturó X). C-04 "¿cuántos?": "Escuelas". D5-02: 5 computadoras, "funcionan: NO" (se capturó 0). D4-01 y D2-03: una raya sobre la etiqueta con la casilla vacía (no se tomó como marca). Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |
| ★ C2-00033 | 35 | **Casillas con lectura menos segura:** E-04 "Mujeres" y "Productores / artesanos" (solo el arranque del trazo; se capturaron marcadas), E-07 "Sí" (palomita dibujada sobre la casilla vacía; se capturó marcada), C-08 "No sabe" (trazo pequeño en la esquina; se capturó no marcada) y C-08 utilidad "Poco" (solo un punto; se capturó marcada). C-08 "¿qué fue?": "centro de aprendizaje." E-05: "Financiamiento" escrito en "Otro" sin marcar la casilla. E-01: tres palomitas sin número. E-06: un tachón. Teléfono en el Talón. | Pendiente (no estaba en la copia de Y:) |
| C2-00034 | 36 | D-00 "Cargo comunitario" pero contestó D1 a D4 completos. D1-04: marcó "En cuaderno" y "No las lleva" (contradictorias, se capturaron las dos). E-01: tres rayas sin número (la tercera es más una curva). C-04 y C-08: las casillas "Sí" y "No" traen solo una mota (no se tomaron como marca). Teléfono y tema en el Talón. | Pendiente (no estaba en la copia de Y:) |

## Decisiones por confirmar

- **G-01 con más de 3 palomitas sin número** (C1-00041): en la copia de Y: C1-00035 pasó de 4 a 3 renglones con palomita; C1-00041 sigue con 4 y es el único folio del C1 con más de 3. Si el motivo del cambio en el 35 fue el mismo, conviene volver a mirar el 41.
- **Marca pequeña dentro de la casilla** (C1-00034 F-04 "Historia y cultura"): en la copia quedó sin marca. Mismo tipo de lectura menos segura en C2-00032 (B-10, B-09, D1-05) y C2-00033; confirmar si el criterio es que un trazo pequeño no cuenta como marca.
- **Minutos a horas.** Se capturó 15 min = 0.25, 20 min = 0.33, 30 min = 0.5 (reglas dadas por el responsable) y 10 min = 0.17 y 5 min = 0.08 (calculados con la misma regla). Folios afectados: C1-00028, 30, 32, 42 y 44. Confirmar el redondeo.
- **"Otro" escrito sin casilla marcada** (C1-00040 B-05; C1-00048 C-07, E-05 y F-04; C1-00051 B-04): hoy se captura el texto y la casilla queda vacía. En la copia de Y: el responsable marcó la casilla en C1-00040 B-05; los otros cuatro siguen con la casilla vacía. Confirmar si es deliberado o si se aplica el mismo criterio a los cuatro.
- **Palomitas de un solo trazo con la cola larga** (C1-00055, y en menor grado 35, 41 y 43): se asignó cada trazo a la casilla donde empieza. En el 55 eso da 7 marcas en C-05. Confirmar el criterio al revisar el PDF.
- **X grande sobre una casilla** (C1-00055, G-06 "No"): se tomó como marca y no como tachadura. Confirmar.
- **C2: módulos D1 a D5 contestados aunque D-00 mande a otro** (C2-00002 y los que sigan): se capturan todas las respuestas, como se acordó.
- **C2, texto en la línea de "Otro" sin marcar la casilla** (C2-00016 D1-05 y D1-06; C2-00017 B-13): se captura el texto y la casilla queda vacía, igual que en el C1. Confirmar.
- **C2, trazo tenue que solo toca la esquina de la casilla** (C2-00024 C-02 "Lento"): se tomó como marcada por el criterio del trazo, con lectura menos segura. Confirmar.
- **C2, número ilegible en la edad** (C2-00024 B-01, "81." o "31."): se dejó vacío. Confirmar contra el PDF.
- **C2, folios con casi todas las casillas marcadas** (C2-00029 y en menor grado 31 y 33): se capturaron todas las marcas, aunque superen el límite de la pregunta (C-06, C-09, B-11, D1-05). La columna `revisar` los señala. Confirmar si se prefiere otro tratamiento al analizar.
- **C2-00032, lápiz muy tenue:** las marcas pequeñas dentro de las casillas de B-10 se tomaron como marcadas porque se repiten en todos los renglones. Confirmar contra el PDF.
- **C2, E-01 con 4 prioridades numeradas** (C2-00031): se capturaron los cuatro números (1, 2, 4 y 3), sin recortar a tres.
- **C2, E-01 con "1" repetido** (C2-00006 y 7): se capturó el 1 en las dos filas, sin elegir una. Confirmar.
- **C2, C-04 "¿cuántos?" y C-10 "horas" con texto o rangos:** van en observaciones y solo se captura número cuando es inequívoco ("3" en el folio 12, "2 horas" en el 14, "de 4 a 6" solo en observaciones). Confirmar si se prefiere otra regla para los rangos.

## Hoja `datos_sensibles` (la depura el responsable)

| Folio | Qué revisar | Estado |
|---|---|---|
| C1-00043 | Contacto agregado al capturar el lote 4 (no estaba registrado). La lectura del final del usuario es aproximada. Se puso Sí en `registro`. | Atendido en la copia: se corrigió la lectura del usuario y se quitó la nota. |
| C1-00012 | Número con dígitos de lectura aproximada. | Atendido en la copia: se corrigió un dígito y se quitó la nota. |
| C1-00013 | El texto escrito no es un medio de contacto; quitar de la hoja si se confirma. | Atendido en la copia: se quitó el texto que no era contacto. `registro` ya decía No. |
| C1-00040 | La palabra "Desconocido" en el campo de nombre no es un nombre; quitar si aparece en la hoja. | No hay fila de este folio en la hoja; no hay nada que quitar. |
| C1-00046 | Teléfono escrito dos veces en G-06 (una encima del renglón y otra en la línea). Confirmar los dígitos. | Atendido en la copia: se quitó la nota; el número quedó igual. |
| C1-00047 | Teléfono en G-06. Confirmar los dígitos. | Sin cambios en la copia. |
| C1-00055 | La fila de `datos_sensibles` dice "texto (no es contacto)": en la línea de contacto solo se lee "NO". Quitar de la hoja si se confirma. | Atendido en la copia: se quitó el texto "NO". `registro` ya decía No. |
| C2-00002 | Teléfono del Talón. Confirmar los dígitos contra el PDF. | Atendido en la copia: se quitó la nota; el número quedó igual. |
| C2-00006 | Teléfono del Talón (con la palabra "wats" al final). Confirmar los dígitos. | Atendido en la copia: se quitó la nota; el número quedó igual. |
| C2-00010, 11 y 12 | Teléfono del Talón. Confirmar los dígitos en cada uno. | C2-00011 atendido en la copia (se quitó la nota; el número quedó igual). C2-00010 y 12 sin cambios. |
| C2-00015, 16, 20, 21 y 24 | Teléfono del Talón (en el 20, 21 y 24 también hay un tema de interés). Confirmar los dígitos en cada uno. | C2-00016 y 21 atendidos en la copia (se quitó la nota; en el 16 también se corrigió el nombre). C2-00015, 20 y 24 sin cambios. |
| C2-00025, 27, 28, 29, 31, 32, 33 y 34 | Teléfono del Talón (en el 28, 29, 31, 32 y 34 también hay un tema de interés). Confirmar los dígitos en cada uno. | C2-00031 atendido en la copia (se corrigió el nombre y se quitó la nota). Los demás sin cambios. |
| Otras filas (C1-00018, 22, 29, 42 y 48; C2-00004 y 07) | Se quitó la nota de lectura en todas y se corrigió el nombre en C1-00048, C2-00004 y C2-00007. | Atendido en la copia (2026-11-30) |
| C2-00032 | Es la única fila que conserva su nota de lectura (segundo apellido dudoso). Confirmar contra el PDF y quitar la nota. | Pendiente |

## Revisados

| Folio | Fila | Resultado | Fecha |
|---|---|---|---|
| C1-00002 | 4 | Revisado por el responsable. Se confirmaron las 4 marcas de C-05, "media" = 0.5 h, B-02 Bachillerato y D-07 "Sí, a menos de 2 horas". Correcciones aplicadas. | 2026-11-27 |
| C1-00003 | 5 | Revisado por el responsable. Se corrigió el texto de G-02 y se confirmó que D-01 "Una parte" no está marcado (solo "Casi nada"). Correcciones aplicadas. | 2026-11-27 |

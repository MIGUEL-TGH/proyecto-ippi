# Plan de renombrado de los sketches

**Estado:** **aplicado el 10 de diciembre de 2026**, y ese mismo día se cambió la numeración de los retos: las soluciones ya no llevan `R`, sino que siguen contando después de las prácticas de su sesión. La columna «Nombre actual» de las tablas es el nombre **anterior** al cambio, por si hace falta consultarlo. Los sketches nuevos deben seguir la misma regla.

**Objetivo:** que el nombre de cada carpeta diga en qué sesión se usa y en qué orden, siguiendo las guías de `guias/`.

## La regla

`S<sesión>-<número de 3 cifras>-<nombre original>`

| Orden dentro de la sesión | Ejemplo (Sesión 2) |
|---|---|
| Primero los programas de práctica, en el orden de la guía | `S02-001-P03_dos_led_alternados`, `S02-002-P04_semaforo` |
| Después las soluciones de retos, **siguiendo la cuenta**, en el orden de la guía | `S02-003-P03_dos_tiempos`, `S02-004-P04_verde_parpadea` |

- La carpeta y su `.ino` se llaman igual (lo exige el IDE).
- Se conserva el código `P##`, que es el que aparece en las guías y en las láminas.
- Un sketch que se usa en varias sesiones **existe una sola vez**, con el número de la sesión donde aparece por primera vez como práctica.
- En las tablas, la columna «Tipo» dice cuáles son soluciones de retos.

**Cambian 64 de 66** (30 prácticas y 34 retos). `X01_dado_leds` y `X02_semaforo_peatonal` se quedan igual: son ampliaciones que no pertenecen a ninguna sesión y quedan al final de la lista.

## Tabla de nombres

### Sesión 1 · Hola, Arduino

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P02_led_parpadeo` | `S01-001-P02_led_parpadeo` |
| Reto (solución) | `P02_SOS` | `S01-002-P02_SOS` |

### Sesión 2 · Luces con tiempos

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P03_dos_led_alternados` | `S02-001-P03_dos_led_alternados` |
| Práctica | `P04_semaforo` | `S02-002-P04_semaforo` |
| Reto (solución) | `P03_dos_tiempos` | `S02-003-P03_dos_tiempos` |
| Reto (solución) | `P04_verde_parpadea` | `S02-004-P04_verde_parpadea` |

### Sesión 3 · Botones

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P05_boton_led` | `S03-001-P05_boton_led` |
| Práctica | `P06_boton_toggle` | `S03-002-P06_boton_toggle` |
| Reto (solución) | `P05_dos_led_opuestos` | `S03-003-P05_dos_led_opuestos` |
| Reto (solución) | `P06_parpadeo_cada_5` | `S03-004-P06_parpadeo_cada_5` |
| Reto (solución) | `P06_semaforo_con_boton` | `S03-005-P06_semaforo_con_boton` |

### Sesión 4 · Sonido y alarma de movimiento

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P07a_zumbador_activo` | `S04-001-P07a_zumbador_activo` |
| Práctica | `P07b_zumbador_notas` | `S04-002-P07b_zumbador_notas` |
| Práctica | `P08a_pir_monitor` | `S04-003-P08a_pir_monitor` |
| Práctica | `P08_alarma_pir` | `S04-004-P08_alarma_pir` |
| Reto (solución) | `P07a_pitidos_con_for` | `S04-005-P07a_pitidos_con_for` |
| Reto (solución) | `P07b_sirena_for` | `S04-006-P07b_sirena_for` |
| Reto (solución) | `P07b_cumpleanos` | `S04-007-P07b_cumpleanos` |
| Reto (solución) | `P08_alarma_completa` | `S04-008-P08_alarma_completa` |

### Sesión 5 · Perilla y brillo

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P09_perilla_serie` | `S05-001-P09_perilla_serie` |
| Práctica | `P09a_perilla_plotter` | `S05-002-P09a_perilla_plotter` |
| Práctica | `P10a_pwm_a_mano` | `S05-003-P10a_pwm_a_mano` |
| Práctica | `P10_perilla_brillo` | `S05-004-P10_perilla_brillo` |
| Reto (solución) | `P10_brillo_invertido` | `S05-005-P10_brillo_invertido` |
| Reto (solución) | `P10_solo_pasada_la_mitad` | `S05-006-P10_solo_pasada_la_mitad` |
| Reto (solución) | `P10_rango_20_200` | `S05-007-P10_rango_20_200` |
| Reto (solución) | `P10_led_respira` | `S05-008-P10_led_respira` |

### Sesión 6 · Luz y decisiones

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P11_ldr_serie` | `S06-001-P11_ldr_serie` |
| Práctica | `P12_lampara_automatica` | `S06-002-P12_lampara_automatica` |
| Reto (solución) | `P12_media_luz` | `S06-003-P12_media_luz` |
| Reto (solución) | `P12_boton_de_paro` | `S06-004-P12_boton_de_paro` |

### Sesión 7 · Servo

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P13_servo_barrido` | `S07-001-P13_servo_barrido` |
| Práctica | `P14_servo_perilla` | `S07-002-P14_servo_perilla` |
| Reto (solución) | `P13_rango_45_135` | `S07-003-P13_rango_45_135` |
| Reto (solución) | `P13_saludo` | `S07-004-P13_saludo` |
| Reto (solución) | `P14_servo_limitado` | `S07-005-P14_servo_limitado` |
| Reto (solución) | `P14_servo_invertido` | `S07-006-P14_servo_invertido` |

### Sesión 8 · Distancia y barrera automática

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P15_distancia` | `S08-001-P15_distancia` |
| Práctica | `P16_barrera_automatica` | `S08-002-P16_barrera_automatica` |
| Reto (solución) | `P16_contador_vehiculos` | `S08-003-P16_contador_vehiculos` |
| Reto (solución) | `P16_objeto_quieto` | `S08-004-P16_objeto_quieto` |

### Sesión 9 · Transistor y motor

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P17_motor_boton` | `S09-001-P17_motor_boton` |
| Práctica | `P18_motor_perilla` | `S09-002-P18_motor_perilla` |
| Reto (solución) | `P17_un_toque` | `S09-003-P17_un_toque` |
| Reto (solución) | `P17_tres_segundos` | `S09-004-P17_tres_segundos` |
| Reto (solución) | `P18_dos_botones` | `S09-005-P18_dos_botones` |

### Sesión 10 · Temperatura

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P19_termistor_celsius` | `S10-001-P19_termistor_celsius` |
| Práctica | `P20_dht11` | `S10-002-P20_dht11` |
| Práctica | `P20_comparar_sensores` | `S10-003-P20_comparar_sensores` |
| Reto (solución) | `P19_led_30c` | `S10-004-P19_led_30c` |
| Reto (solución) | `P19_registro_minuto` | `S10-005-P19_registro_minuto` |

### Sesión 11 · Pantalla LCD

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P21_lcd_hola` | `S11-001-P21_lcd_hola` |
| Práctica | `P22_estacion_clima` | `S11-002-P22_estacion_clima` |
| Reto (solución) | `P21_desplazar` | `S11-003-P21_desplazar` |
| Reto (solución) | `P22_alterna_mensajes` | `S11-004-P22_alterna_mensajes` |
| Reto (solución) | `P22_led_humedad` | `S11-005-P22_led_humedad` |

### Sesión 12 · Ventilador automático

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P23_ventilador_automatico` | `S12-001-P23_ventilador_automatico` |
| Reto (solución) | `P23_velocidad_proporcional` | `S12-002-P23_velocidad_proporcional` |
| Reto (solución) | `P23_aviso_35` | `S12-003-P23_aviso_35` |

### Sesión 13 · Campo y agua

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `P24_humedad_suelo` | `S13-001-P24_humedad_suelo` |
| Práctica | `P25_nivel_agua` | `S13-002-P25_nivel_agua` |
| Reto (solución) | `P24_zumbador_seco` | `S13-003-P24_zumbador_seco` |
| Reto (solución) | `P25_bomba_simulada` | `S13-004-P25_bomba_simulada` |

### Proyecto final (Sesiones 14 a 16)

| Tipo | Nombre actual | Nombre nuevo |
|---|---|---|
| Práctica | `Proyecto_plantilla` | `S14-001-Proyecto_plantilla` |

## Notas sobre casos particulares

- **Sesión 1:** la práctica P01 usa el ejemplo «Blink» que trae el IDE y no tiene carpeta; por eso la sesión empieza en P02.
- **Sesión 5:** el Paso 0 usa `S01-001-P02_led_parpadeo`.
- **Sesión 13:** el Paso 0 usa `S02-002-P04_semaforo`.
- **Sesiones 15 y 16:** no tienen sketches propios; usan el de la plantilla y los de sesiones anteriores.

## Qué hay que actualizar además de las carpetas

| Qué | Cuánto |
|---|---|
| Guías de las sesiones | 14 archivos, 234 menciones |
| `plan-curso-arduino.md`, `preparacion-computadoras.md`, `progreso-practica-miguel.md`, `revision-kit-arduino.md` | 66 menciones |
| Comentarios dentro de los `.ino` que nombran a otro sketch | 6 archivos, 7 menciones |
| Guía de ejercicios de `for` | 1 mención |
| Presentación | Se vuelve a generar (muestra los nombres en las láminas de código) |

**No se tocan:** las imágenes de `diagramas/` ni sus enlaces. Veinte de ellas se llaman igual que un sketch (por ejemplo `P11_ldr_serie.png`), así que el cambio se hace excluyéndolas expresamente.

## Cómo se haría y cómo se comprobaría

1. Cerrar el **Arduino IDE** (si tiene abierto un sketch, Windows no deja renombrar su carpeta).
2. Renombrar carpetas y archivos con esta tabla y actualizar las menciones.
3. Comprobar: los 66 compilan; ninguna guía cita un nombre viejo ni uno que no exista; todas las imágenes de las guías siguen abriendo.
4. Regenerar la presentación y revisar que ningún texto se salga de su cuadro.

## Para tener en cuenta

- Si ya copiaste los sketches a las computadoras del curso, habrá que volver a copiarlos.
- La lista de «recientes» del IDE apuntará a los nombres viejos; se abren de nuevo desde la carpeta.
- Todo está en git, así que se puede deshacer. El commit lo haces tú.

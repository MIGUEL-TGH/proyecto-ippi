# Procedimiento de prueba del nobreak del Site

**Institución:** Instituto Poblano de los Pueblos Indígenas (IPPI)
**Área responsable:** Subdirección de Desarrollo de Tecnologías de la Información (SDTI) / Departamento de Tecnologías de la Información
**Referencia:** Plan de Recuperación ante Desastres (Acción 1.2), escenario E y Anexo E; Plan de Mejora de Infraestructura TIC (Acción 1.3)
**Equipo probado:** nobreak Enson ENS-EA2150 (1,500 VA / 900 W) del Site
**Primera prueba:** viernes 04/12/2026. Todas las pruebas se hacen una vez terminados los respaldos programados del día, para no afectar las actividades administrativas ni interrumpir un respaldo
**Estatus:** Borrador para revisión

## 1. Objetivo

Medir cuánto tiempo sostiene el nobreak a los equipos del Site con su carga real y comprobar si el servidor se apaga solo de forma ordenada. Con ello se completa el escenario E del DRP y se fija cuándo apagar las NAS a mano.

**Carga de la prueba:** servidor del SIG IN-TI, NAS, router, switch, teléfono, monitor y placa del ventilador, todos encendidos como en el uso normal. Los valores marcados como «propuesta» deben validarse con la SDTI.

## 2. Precauciones

- **No llevar la batería hasta agotarse con las NAS encendidas.** Un corte brusco puede dañar volúmenes que no tienen redundancia (RAID 0 y modo «Expansión»). Por eso la Etapa 1 es una descarga parcial.
- Las descargas profundas acortan la vida de las baterías: la Etapa 1 se detiene en 50 %.
- La prueba la hacen **dos personas** (titular de la SDTI y analista suplente), presentes en el Site hasta restablecerlo todo.
- Esta prueba solo cubre el nobreak Enson. La PC de la DAF (Smartbitt NB500) no se toca.

## 3. Antes de la prueba

1. El nobreak lleva conectado a la corriente varias horas y su pantalla marca la batería completa.
2. Hay un respaldo del SIG IN-TI reciente y terminado, y los respaldos programados de esa noche ya terminaron: no hay copias en curso ni programadas durante la prueba. Nadie está actualizando el sistema.
3. Se avisó a la DAF y al personal que use el SIG IN-TI o las NAS después de las 18:00 h.
4. **Software de apagado del nobreak:** confirmar que está instalado en el servidor, que el cable USB del nobreak está conectado al servidor y que el software detecta al nobreak. Anotar su nombre, versión y los valores configurados (apagar tras X minutos en batería o a Y % de batería).
5. En ese software, confirmar que la opción de **apagar el nobreak (o su salida) después de apagar el sistema está desactivada**. Si estuviera activa, cortaría la energía del router y de las NAS de golpe.
6. Tener un cronómetro (el del teléfono) y el formato de la sección 7. Opcional: un medidor de consumo (wattímetro) para anotar la carga real en vatios.

## 4. Etapa 1 — Autonomía (descarga parcial)

1. Anotar el estado inicial (T0): voltaje de entrada, nivel de batería, carga (porcentaje o barras, según lo que muestre la pantalla) y equipos encendidos.
2. Desconectar de la pared el cable de alimentación del nobreak. **No apagar el nobreak.** Iniciar el cronómetro.
3. Cada 2 minutos anotar el nivel de batería y la carga, y comprobar que el servidor, las NAS y el router siguen encendidos. Un aviso de Telegram del ventilador confirma que la placa y el internet siguen vivos.
4. **Reconectar el nobreak a la pared** en cuanto ocurra lo primero de esto:
   - la batería llega a 50 % (o a la mitad de las barras);
   - se cumple el tiempo previsto: **20 minutos** en las pruebas semestrales (en la línea base de diciembre de 2026, al minuto 20 quedaban 3 de 4 barras);
   - suena la alarma de batería baja o de sobrecarga;
   - cualquier equipo se reinicia o falla.
5. Anotar el tiempo total y el nivel final. Dejar que la batería se recargue.
6. **Cálculo.** Sea *t* los minutos transcurridos y *C* el porcentaje de batería consumido (si la pantalla muestra barras, *C* = barras perdidas × 100 ÷ total de barras).
   - Autonomía estimada hasta 20 % de batería: **A = (t ÷ C) × 80**.
   - La descarga se acelera al final, por lo que se propone usar **A × 0.7** como autonomía de planeación.
   - Ejemplo ilustrativo (no es una medición): si en 8 minutos se consumió 40 %, A = 16 minutos y la autonomía de planeación es de unos 11 minutos.

## 5. Etapa 2 — Apagado automático del servidor

Se hace el mismo viernes solo si la batería ya recuperó al menos 90 %; si no, el siguiente día hábil, después de que terminen los respaldos de las 18:10.

1. Anotar los valores definitivos del software de apagado y configurar un disparo corto para la prueba (por ejemplo, apagar tras 2 minutos en batería).
2. Confirmar el respaldo y que nadie usa el SIG IN-TI.
3. Desconectar el nobreak de la pared y cronometrar. Comprobar que el servidor **inicia solo** el apagado ordenado. El visor de eventos de Windows y el registro del software lo confirman.
4. Con el servidor ya apagado, reconectar el nobreak a la pared y observar si el servidor **se enciende solo**.
5. Si no se enciende, encenderlo a mano y anotarlo. Revisar en el BIOS (F2 al encender) la opción de recuperación tras pérdida de corriente (en equipos Dell suele llamarse «AC Recovery» o «Restore on AC Power Loss»; confirmar el nombre en el equipo). Esa opción solo actúa si el equipo pierde de verdad la energía, por lo que depende de que el nobreak corte su salida tras el apagado; solo la prueba lo dice.
6. **Restaurar los valores definitivos** del software. Propuesta: iniciar el apagado del servidor a los 20 minutos en batería. Las NAS se apagan a mano desde su panel a los 15 minutos, porque el cable USB del nobreak va al servidor y las NAS no reciben la orden.

## 6. Al terminar

1. Orden de encendido si algo se apagó: router y switch, NAS, servidor.
2. Verificar que los volúmenes de las NAS están en estado «Bueno» y sin alertas, que el SIG IN-TI abre desde la red interna y desde fuera, que Windows no muestra un apagado incorrecto y que el ventilador sigue reportando.
3. Verificar que el nobreak volvió a modo normal y que está cargando.

## 7. Registro de la prueba

**Fecha:** 04/12/2026  **Personas:** ____________________  **Software de apagado (nombre y versión):** ____________________
**Valores definitivos del software (antes de la prueba):** ____________________

| Hora | Minuto | Batería | Carga (% o barras / W) | Observaciones |
|---|---|---|---|---|
| | 0 | | | Estado inicial |
| | 2 | | | |
| | 4 | | | |
| | 6 | | | |
| | 8 | | | |
| | 10 | | | |
| | 12 | | | |
| | 14 | | | |

| Resultado | Valor |
|---|---|
| Tiempo total en batería y nivel final (Etapa 1) | 15 minutos seguidos; 4 de 4 barras (sin descenso) |
| Autonomía estimada A y autonomía de planeación (A × 0.7) | No calculable, porque no se perdió ninguna barra. Comprobado: al menos 15 minutos |
| ¿El servidor se apagó solo de forma ordenada? ¿A los cuántos minutos? | No se probó (Etapa 2 pendiente) |
| ¿El servidor se encendió solo al volver la energía? | No se probó |
| ¿Algún equipo falló o se reinició? | Sin incidentes reportados |
| Valores definitivos del software restaurados | No aplica (no se modificaron) |

El indicador de cuatro barras es poco preciso: una batería de este tipo conserva el voltaje al principio de la descarga, así que «sin descenso» no significa que no se haya gastado nada.

### Resumen de las pruebas de autonomía (diciembre de 2026)

| Prueba | Minutos en batería | Barras al final (de 4) | Autonomía estimada A | Planeación (A × 0.7) |
|---|---|---|---|---|
| 1 (04/12/2026) | 15 | 4 | No calculable | No calculable |
| 2 | 20 | 3 | 64 min (poco confiable: solo bajó una barra) | 45 min (no se usa) |
| 3 | 30 | 1 | 32 min | **22 min** |

En las tres pruebas ningún equipo se apagó. En la prueba 3, la pantalla del nobreak empezó a parpadear en el minuto 27. Se toma la prueba 3 como referencia, porque es la que más descargó la batería: **autonomía de planeación de 22 minutos**, y el minuto 27 como límite observado.

## 8. Qué se hace con los resultados

- La autonomía de planeación sustituye el dato pendiente del escenario E del DRP (Acción 1.2) y de la fila de respaldo eléctrico del Plan de Mejora (Acción 1.3).
- Si la autonomía de planeación no alcanza para apagar con orden las NAS y el servidor, o si el servidor no se apaga solo, se registra como mejora prioritaria en el 1.3. Hoy las NAS no reciben la orden de apagado del nobreak; se pueden valorar opciones como conectar una NAS al nobreak por USB (el fabricante documenta ese modo) o un nobreak con tarjeta de red.
- Con la autonomía de planeación de 22 minutos se propone apagar las NAS a los 15 minutos sin energía y el servidor a los 20.
- Las siguientes pruebas duran 20 minutos y no se repiten las descargas largas, que acortan la vida de las baterías. Si al minuto 20 quedan menos de 3 barras, la batería se está degradando y se revisa su reemplazo.
- Se programa la siguiente prueba a los seis meses (periodicidad semestral del DRP) y tras cualquier cambio de baterías o de equipos conectados.

---
*Pendiente de validación técnica y visto bueno de la Subdirección de Desarrollo de Tecnologías de la Información.*

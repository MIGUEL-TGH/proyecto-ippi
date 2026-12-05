# Registro de configuración del sistema de respaldos (Iperius Backup)

**Institución:** Instituto Poblano de los Pueblos Indígenas (IPPI)
**Área responsable:** Subdirección de Desarrollo de Tecnologías de la Información (SDTI) / Departamento de Tecnologías de la Información
**Referencia:** Plan de Recuperación ante Desastres (Acción 1.2), sección 5 y Anexo F
**Creado:** 03/12/2026 · **Última actualización:** 03/12/2026
**Estatus:** En configuración

> Este registro documenta cómo está configurado cada tarea de respaldo, para poder reconstruirla si falla el servidor y para el monitoreo. **No se registran contraseñas ni nombres de cuentas:** las credenciales se resguardan en custodia con la Dirección y el suplente (DRP, sección 6). «Confirmado» significa visto en pantalla; «Por aplicar» significa definido pero aún sin comprobar en pantalla; «Por confirmar» significa que falta ver o decidir.

## 1. Datos generales

| Concepto | Valor |
|---|---|
| Programa | Iperius Backup, edición Full, versión 4.8.2 (muy anterior a la serie vigente; valorar actualización). La licencia parece no estar activa: varias funciones aparecen como «no disponibles en la versión freeware» (instalación como servicio, copia de archivos abiertos con VSS, sincronización, cifrado de zip y permisos de seguridad) |
| Equipo donde corre | Servidor del Site (Dell Vostro 3268, Windows 10 Pro 22H2) |
| Tareas existentes al 01/12/2026 | «Archivos Dep_DRF», «nsarcii» y «xampp». Las tres terminaron con errores (30/11 y 01/12/2026): no pudieron crear su carpeta de destino en la red y no copiaron nada |
| Destino principal | Carpeta compartida `respaldos` de la NAS de la SDTI (FILE-UDTI): cuenta exclusiva para respaldos, acceso público desactivado, papelera de reciclaje desactivada, cuota de 1000 GB |
| Otros destinos previstos | NAS de la DAF (segunda copia, por crear) y SSD externo de 1 TB (copia semanal, cifrada y fuera del Site) |
| Elementos de base de datos | La edición incluye elementos MySQL, SQL Server, PostgreSQL y Oracle, y no incluye Firebird |
| Notificaciones por correo | Sin configurar. Durante el monitoreo se revisa el registro cada día |

**Estructura del destino** (`\\FILE-UDTI\respaldos`):
```
Archivos\
NSARCII\
NSARCII2\
SIG_IN-TI\BD\
SIG_IN-TI\Codigo\
SIG_IN-TI\Config\
SIG_IN-TI\Multimedia\
```

## 2. Tarea «NSARCII» (en configuración)

**Qué respalda:** carpeta compartida NSARCII de la PC del sistema contable: programa, licencia y reportes (.txt y .pdf). No contiene bases de datos. Según el inventario del 03/12/2026: 1,480 archivos, 308.0 MiB. Parece ser la carpeta `Programa` de NSARCII2 compartida por separado (por confirmar).

**Origen:** `\\192.168.1.10\NSARCII` · **Destino:** `\\FILE-UDTI\respaldos\NSARCII`

| Pestaña | Opción | Valor | Estado |
|---|---|---|---|
| Elementos | Elementos de la tarea | Uno: la carpeta NSARCII (la tarea no incluye NSARCII2, que tendrá su propia tarea) | Confirmado |
| Elementos | Ruta | `\\192.168.1.10\NSARCII` (ruta de red, no letra de unidad) | Confirmado |
| Elementos | Cuenta de usuario para el acceso a la red | Desmarcada: el recurso compartido de origen solo admite conexiones de los equipos registrados como admitidos (el servidor lo está) y no pide cuenta de usuario | Confirmado |
| Elementos | Recrear la ruta completa del elemento | Marcada (valor por defecto): crea dentro de cada copia una carpeta con la ruta de origen (la primera copia quedó en `NSARCII001\<dirección del origen>\NSARCII\`). Se recomienda desmarcarla para no depender de la dirección en los nombres de carpeta | Confirmado |
| Elementos | Filtros de extensión y de tamaño | Ninguno (se copia todo) | Confirmado |
| Destinos | Ruta | `\\FILE-UDTI\respaldos\NSARCII` (un solo destino) | Confirmado |
| Destinos | Tipo de copia de seguridad | «Crear una copia de seguridad completa y copiar siempre todos los archivos» | Confirmado |
| Destinos | Número de copias | 60 (unas 12 semanas de lunes a viernes; unos 18 GB) | Confirmado |
| Destinos | Compresión zip | Desactivada | Confirmado |
| Destinos (pestaña «Opciones») | Utilice la siguiente cuenta de usuario para acceder a la red | Marcada, con una cuenta de acceso agregada en Iperius (su etiqueta y sus datos no se registran aquí); corresponde a la cuenta exclusiva de respaldos de la NAS | Confirmado |
| Destinos (pestaña «Opciones») | No crear carpetas vacías durante la copia | Desmarcada, para que una restauración recupere la misma estructura de carpetas | Confirmado |
| Destinos (pestaña «Opciones») | Eliminar siempre las carpetas vacías de este destino; carpeta de destino personalizada; Eject drive; Sincronización | Desmarcadas (Sincronización está deshabilitada) | Confirmado |
| Destinos (pestaña «Opciones») | Crear la carpeta de destino con el nombre de la tarea | Marcada: cada copia se guarda en una carpeta numerada con el nombre de la tarea (NSARCII001, NSARCII002…) dentro de `...\respaldos\NSARCII\`. Se espera que, al llegar a 60, se reutilicen los números más antiguos; la fecha de la copia se lee en la fecha de modificación de la carpeta (primera copia observada el 03/12/2026) | Confirmado |
| Planificación | Frecuencia | Semanal, de lunes a viernes | Confirmado |
| Planificación | Horario | 18:10, acordado el 03/12/2026 con la DAF para copiar al cierre de la jornada (antes 08:50; el 09:00 original se eliminó) | Por aplicar |
| Opciones | Incluir archivos abiertos o bloqueados (VSS) | No disponible (deshabilitada) en rutas de red | Confirmado |
| Opciones | Include links and junction points / deduplicated files | Marcada (valor por defecto) | Confirmado |
| Opciones | Incluir los archivos ocultos y los archivos de sistema | Marcadas, para que la cantidad copiada coincida con la del origen | Confirmado |
| Opciones | Crear archivo de registro | Marcada, con la lista completa de archivos procesados | Confirmado |
| Opciones | Archivos de registro en formato de texto plano | Marcada | Confirmado |
| Opciones | Limit number of file errors and warnings | Desmarcada | Confirmado |
| Opciones | Grupo «Copia normal» (fecha y hora, 2 segundos, método de comparación) | Sin cambios; no aplica al tipo de copia completa | Confirmado |
| Opciones | Notificaciones a la Consola Web; apagar el ordenador; no mostrar advertencia si ningún archivo es copiado; no mostrar errores de archivos movidos o borrados | Todas desmarcadas (se desea ver los avisos y los errores) | Confirmado |
| Opciones | Visualización de la operación en curso | Marcada, con ventana de estado | Confirmado |
| Notificaciones | Correo electrónico | Desmarcado (sin cuenta de envío configurada) | Confirmado |
| Otros procesos | Programa o tarea posterior | Ninguno | Confirmado |
| Resumen | Nombre y descripción | Nombre «NSARCII»; descripción en blanco (se sugiere «Copia de NSARCII: programa y reportes») | Por aplicar |

**Verificación esperada en cada corrida:** 1,480 archivos copiados (el número puede variar si se generan reportes nuevos), 0 errores y tamaño de la copia igual al del origen.

### Tarea «NSARCII2» (configurada el 04/12/2026)

**Qué respalda:** carpeta compartida NSARCII2: el programa (`Programa`) y 13 bases de datos Firebird (`Datos`, un .FDB por ejercicio, de 2014 a 2026). Inventario del 03/12/2026: 1,495 archivos, 820.8 MiB.

**Origen:** `\\192.168.1.10\NSARCII2` · **Destino:** `\\FILE-UDTI\respaldos\NSARCII2`

Misma configuración que «NSARCII» (tabla anterior), con estas diferencias: nombre «NSARCII2», un solo elemento y un solo destino distintos, y horario de lunes a viernes a las 18:15 (después de NSARCII, para no correr dos copias a la vez). Las opciones de la pestaña «Opciones» se confirmaron en captura el 04/12/2026: ocultos y de sistema marcados, registro con lista completa y en texto plano, Consola Web desmarcada. Cuenta del destino, 60 copias, copia completa y «No crear carpetas vacías» desmarcada, confirmados.

**Primeras copias (pruebas manuales del 04/12/2026):** `NSARCII2001` (13:07) y `NSARCII2002` (13:15) tuvieron 1,492 archivos, sin `desktop.ini` ni `Thumbs.db`, porque faltaba marcar los archivos de sistema. `NSARCII2003` (13:19) tiene 1,495 archivos y 823.2 MiB, con las mismas cantidades por extensión que el inventario (13 .FDB, 542 .txt, 926 .pdf…). Las .FDB de 2025 y 2026 tienen la misma fecha y tamaño en las tres copias.

**Comparación del hash SHA256 (04/12/2026, con el sistema en uso):** 11 de las 13 bases (2014 a 2024) son idénticas en origen y copia. Las de 2025 y 2026, que son las activas, coinciden en fecha y tamaño pero no en hash: o se escribió en ellas después de la copia (`NSARCII2003`, 13:19), o la copia las tomó con el sistema en uso. Con el sistema en uso no se puede distinguir.

**Pendiente:** repetir la comparación con el sistema cerrado (copia de las 18:15 contra `NSARCII2004`) y ver las pestañas Notificaciones, Otros procesos y Resumen.

### Respaldos del SIG IN-TI (propuesta del 04/12/2026)

**Tamaños en el servidor (04/12/2026):** `C:\xampp` 6.58 GB; `htdocs\IPPI` (código) 663 MB; `htdocs\multimedia` 4.51 GB; base de datos 18.9 MB. Los demás proyectos y las versiones anteriores se movieron a `respaldos\xampp-5.6.32-htdocs` en la NAS de la SDTI, como histórico (unos 177 GiB: archivos .rar y 1.7 GB de volcados anteriores de MariaDB). Esa carpeta no tiene segunda copia.

| Tarea | Origen | Destino (`\\FILE-UDTI\respaldos\SIG_IN-TI\...`) | Tipo y copias | Horario |
|---|---|---|---|---|
| «SIG-BD» | `C:\Respaldos\BD`: volcado completo de la base de datos con `Volcado-BD.bat` (que lanza `Volcado-BD.ps1`), que Iperius ejecuta antes de la copia | `BD` | Copia completa y actualización con archivos nuevos: se acumula un volcado por día; se conservan 90 días y se podan a mano | Lunes a viernes, 18:30 |
| «SIG-Multimedia» | `C:\xampp\htdocs\multimedia` | `Multimedia` | Copia completa y luego actualización con archivos nuevos o modificados (una sola copia; el historial lo da la copia semanal de XAMPP) | Lunes a viernes, 18:40 |
| «SIG-Codigo» | `C:\xampp\htdocs\IPPI` | `Codigo` | Copia completa, 12 copias | Manual, después de cada actualización del sistema |
| «SIG-XAMPP» | `C:\xampp`, sin `mysql\data` (archivos vivos de la base de datos), sin registros ni temporales | `XAMPP` | Copia completa, 12 copias (unos 6.5 GB cada una) | Viernes, 19:00 |

Las tareas se escalonan porque una reseña indica que la versión gratuita de Iperius no corre varias copias a la vez. La base de datos no se copia como archivos con el servicio en marcha: se restaura desde el volcado.

### Programación con el Programador de tareas de Windows (desde el 04/12/2026)

**Estado: en pausa (decisión del 04/12/2026).** Como Iperius no puede instalarse como servicio sin licencia, se propuso programar los respaldos con el Programador de tareas de Windows. Se deja pendiente hasta ver cómo trabaja Iperius en la práctica: durante una semana (del 04/12 al 11/12/2026) se monitorean las copias que genere Iperius con su propio horario de las 18:10, y el 14/12/2026 se evalúa la opción 2: probar primero `Iperius.exe startbackup "NSARCII"` desde el Programador de tareas y decidir según el resultado. Mientras tanto, la programación de Iperius sigue activa. Lo que sigue describe la propuesta con scripts.

| Concepto | Valor |
|---|---|
| Tarea de Windows | «Respaldo NSARCII», de lunes a viernes a las 18:10, con una cuenta de Windows del servidor (no se registra), con o sin sesión iniciada |
| Scripts | `COCODI\scripts\Respaldo-NSARCII.ps1`, que llama a `Respaldo-Carpeta.ps1`. En el servidor: `C:\Respaldos\scripts` |
| Orden | 1. NSARCII2: comprueba que las bases .FDB no estén en uso (espera hasta dos veces 5 minutos), copia y compara el hash SHA256 de cada base; 2. NSARCII |
| Destino | Carpetas con fecha, `...\respaldos\NSARCII2\AAAA-MM-DD_HHMM\` y `...\respaldos\NSARCII\AAAA-MM-DD_HHMM\`, sin el nivel de la dirección IP. Se conservan las últimas 60 copias de cada una y solo se borran carpetas con nombre de fecha |
| Acceso a la NAS | Credenciales guardadas en el Administrador de credenciales de la cuenta que ejecuta la tarea; los scripts no contienen contraseñas |
| Registros | `C:\Respaldos\logs\`: un registro por corrida, el detalle de robocopy y `resumen_respaldos.csv` con una línea por corrida (OK, ADVERTENCIA o ERROR) |
| Pruebas | Los scripts se probaron con datos de prueba locales (rotación, base en uso, origen o destino inaccesibles); falta la primera corrida real en el servidor |
| Estado | En pausa: los scripts están escritos y probados con datos de prueba, sin instalar en el servidor |

## 3. Tareas pendientes de configurar

| Tarea | Origen | Destino | Notas |
|---|---|---|---|
| «NSARCII2» (ya configurada: ver la sección anterior) | `\\192.168.1.10\NSARCII2` (821 MiB: programa y 13 bases de datos Firebird, .FDB, 513 MiB) | `\\FILE-UDTI\respaldos\NSARCII2` | Mismas opciones que NSARCII, con horario de lunes a viernes a las 18:15 (después de NSARCII, para no correr dos copias a la vez); 60 copias ocupan unos 48 GB. Una base Firebird no debe copiarse mientras está en uso: verificar cada semana que una copia abre con las herramientas de Firebird. Tras la primera corrida: comprobar 1,495 archivos y 820.8 MiB, y comparar el hash (SHA256) de los 13 .FDB entre origen y copia con el sistema cerrado |
| «xampp» (SIG IN-TI) | Sustituida por las cuatro tareas de la sección «Respaldos del SIG IN-TI» | `\\FILE-UDTI\respaldos\SIG_IN-TI\...` | Plataforma XAMPP 5.6.32, PHP 5.6.32, Apache 2.4.29 y MariaDB 10.3.16 |
| «Archivos Dep_DRF» | Por definir (carpeta de la NAS de la DAF) | Por definir | No usar letras de unidad en el origen. La copia debe ir a un equipo distinto del que contiene el origen |

## 4. Riesgos y limitaciones conocidas

- Con el origen en una ruta de red no se pueden copiar archivos abiertos (VSS no disponible): la copia de una base de datos en uso no es confiable.
- El recurso compartido de origen solo admite conexiones de los equipos registrados como admitidos: si cambia la dirección o el nombre del servidor, la tarea falla hasta registrarlo de nuevo. Conviene reservar la IP del servidor en el router.
- Para que la tarea corra a las 18:10, la PC de origen debe seguir encendida a esa hora y nadie debe tener el sistema abierto. Si el personal apaga los equipos al cerrar, la tarea fallará: acordar con la DAF que la PC quede encendida hasta que terminen los respaldos (hacia las 18:30). Acuerdo con la DAF (03/12/2026): no usan los sistemas de 18:10 a 18:30, aunque se queden a trabajar más tarde; falta confirmar que la PC no se apaga al cierre.
- El servicio de Iperius figura como «No instalado» y sus botones están deshabilitados («instalación como servicio no disponible en la versión freeware»). Sin servicio, las tareas programadas solo corren con el programa abierto en una sesión iniciada. El 03/12 y el 04/12 no se ejecutó ninguna corrida programada. El servidor tampoco debe suspenderse.
- La fecha y el tamaño de una base Firebird en uso no prueban que no haya cambiado: el 04/12/2026 las dos bases activas coincidían en fecha y tamaño y no en hash. La validación es el hash con el sistema cerrado, o revisar la copia con las herramientas de Firebird (`gfix -v -full`).
- Las unidades de red mapeadas (W:, X:, Y:) no se usan en las tareas: pueden no estar disponibles al correr una tarea programada.
- La cuenta de respaldos y la del origen deben mantenerse vigentes; si se cambia una contraseña, hay que actualizarla en la tarea.

## 5. Seguimiento de la tarea «NSARCII» (semana de monitoreo del 04/12 al 11/12/2026; evaluación el 14/12/2026)

| Fecha | Corrió a las 18:10 (sí/no) | Duración | Archivos copiados | Errores | Tamaño igual al origen | Observaciones |
|---|---|---|---|---|---|---|
| Jue 03/12/2026 (prueba manual, 17:15) | No aplica | — | 1,480 | 0 | Sí (308.0 MiB) | Completada correctamente. Revisada en la NAS: 1,480 archivos, 12 carpetas, ocho reportes recientes con el mismo tamaño y fecha que en el inventario |
| Jue 03/12/2026 (primera programada, si el horario se guarda antes de las 18:10) | | | | | | |
| Vie 04/12/2026 | | | | | | |
| Lun 07/12/2026 | | | | | | |
| Mar 08/12/2026 | | | | | | |
| Mié 09/12/2026 | | | | | | |
| Jue 10/12/2026 | | | | | | |
| Vie 11/12/2026 | | | | | | |
| Lun 14/12/2026 | | | | | | |
| Mar 15/12/2026 | | | | | | |
| Mié 16/12/2026 | | | | | | |
| Jue 17/12/2026 | | | | | | |
| Vie 18/12/2026 | | | | | | |

## 6. Historial de cambios

| Fecha | Cambio |
|---|---|
| 03/12/2026 | Se crea el registro. Se define la tarea «NSARCII» (una carpeta de origen, un destino, copia completa con 60 copias, de lunes a viernes a las 8:50) |
| 03/12/2026 | Configuración revisada con capturas de pantalla: un origen, un destino, copia completa con 60 copias, horario 08:50 de lunes a viernes y registro en texto plano con lista completa. Pendientes: cuenta del destino, descripción de la tarea y primera corrida |
| 03/12/2026 | Revisada la pestaña «Opciones» del destino: sin cuenta de red y con «No crear carpetas vacías» marcada. Se definen ambos cambios (marcar la cuenta de respaldos, desmarcar las carpetas vacías) |
| 03/12/2026 | Primera ejecución manual de «NSARCII» (17:15): completada correctamente, 1,480 archivos (307.95 MB). La copia quedó en `respaldos\NSARCII\NSARCII001\`. Pendientes: descripción de la tarea y decidir si se desmarca «Recrear la ruta completa» |
| 03/12/2026 | Se cambia el horario de 08:50 a 18:10, de lunes a viernes, acordado con la DAF. La copia incluye así el trabajo del mismo día y se hace cuando el sistema ya está cerrado. La prueba del nobreak del 04/12 se mueve a después de los respaldos (hacia las 18:30) |
| 04/12/2026 | Revisión de la NAS a las 11:45: no existe `NSARCII002`, es decir, no se ejecutaron ni la corrida de las 18:10 del 03/12 ni la de las 8:50 del 04/12. Comparación con robocopy en modo de solo lista a las 11:51: 1,479 de 1,480 archivos iguales en tamaño y fecha; 1 archivo de 1.5 KB distinto, por identificar. Pendiente revisar el programador de Iperius |
| 04/12/2026 | El archivo distinto de la comparación es la licencia de NSARCII (mismo tamaño, fecha más reciente en el origen): un cambio normal posterior a la copia. La copia de NSARCII queda validada. En la ventana principal de Iperius, «Ultimo avvio» de NSARCII sigue siendo la corrida manual del 03/12 a las 17:15, por lo que el programador no disparó las corridas programadas. Se revisa el servicio de Iperius |
| 04/12/2026 | Servicio de Iperius (Configuración general, pestaña Servicio): «No instalado», sin cuenta de ejecución y con los botones Instalar, Activar, Desinstalar y Detener deshabilitados; nota «Instalación como servicio no disponible en la versión freeware». PowerShell no encuentra ningún servicio de Iperius. Conclusión provisional: el programa corre sin licencia activa y las tareas programadas dependen de que esté abierto. Pendiente decidir entre activar una licencia o programar los respaldos con el Programador de tareas de Windows |
| 04/12/2026 | Se decide programar los respaldos con el Programador de tareas de Windows. Se escriben `Respaldo-Carpeta.ps1` y `Respaldo-NSARCII.ps1` y se prueban con datos locales de prueba. Se verifica que la cuenta de Windows del servidor no tiene guardada ninguna credencial de la NAS (`cmdkey /list`), por lo que debe guardarse antes de la primera corrida |
| 04/12/2026 | Alternativa documentada por Iperius: iniciar una tarea desde el Programador de tareas de Windows con `Iperius.exe startbackup "NSARCII"` ([tutorial de Iperius](https://www.iperiusbackup.it/33494/running-iperius-backup-from-the-command-line)). Sin confirmar que funcione en este estado de licencia ni sin sesión iniciada; no incluiría la comprobación de bases en uso ni el hash de las .FDB. Pendiente de probar en el servidor |
| 04/12/2026 | Decisión: dejar pendiente el cambio al Programador de tareas. Se monitorea durante una semana (04/12 al 11/12/2026) lo que genere Iperius con su horario de las 18:10, para que sea válido, el programa debe estar abierto en una sesión iniciada y el servidor no debe suspenderse. El 14/12/2026 se evalúa la opción 2 (probar `startbackup` desde el Programador de tareas). Los scripts quedan guardados en `COCODI\scripts` sin instalar |
| 04/12/2026 | Se define la tarea «NSARCII2» como copia de la «NSARCII» con otro origen, destino y nombre, y con horario de las 18:15 (NSARCII queda en las 18:10 y no se modifica durante el monitoreo). Pendiente crearla en Iperius y hacer una primera corrida con el sistema cerrado |
| 04/12/2026 | Primera copia de «NSARCII2» (carpeta `NSARCII2001`, terminada a las 13:07): 1,492 archivos, 823.1 MiB, 13 bases .FDB presentes. Faltan 3 archivos respecto al inventario (1,495): dos `desktop.ini` y `Thumbs.db`, porque la tarea nueva aún tenía desmarcadas «Incluir los archivos ocultos» y «de sistema». Se corrige en Opciones (ocultos, sistema, registro con lista completa y en texto plano marcados; Consola Web desmarcada). Pendiente: comparar el hash de las .FDB y confirmar si el sistema estaba cerrado durante la copia |
| 04/12/2026 | Con «Incluir los archivos de sistema» marcada, la copia `NSARCII2003` (13:19) trae 1,495 archivos y 823.2 MiB, igual que el inventario. La tarea NSARCII2 queda configurada; pendientes el hash de las .FDB y ver las pestañas Notificaciones, Otros procesos y Resumen |
| 04/12/2026 | Comparación de hash de las 13 bases entre el origen y `NSARCII2003`, con el sistema en uso: 11 idénticas (2014 a 2024); 2025 y 2026 con la misma fecha y tamaño pero hash distinto. No es concluyente. Se repite con el sistema cerrado, esta noche, contra `NSARCII2004` |
| 04/12/2026 | Se crea en MariaDB 10.3.16 el usuario de respaldos con los privilegios SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES y RELOAD (la contraseña no se registra aquí; la cuenta root tiene contraseña). Se inicia la copia del histórico `xampp-5.6.32-htdocs` al SSD externo (`E:`). La carpeta `respaldos` de la NAS dispone de 1 TB. Pendientes: archivo de opciones, primera corrida de `Volcado-BD.ps1` y tarea «SIG-BD» |
| 04/12/2026 | El histórico `xampp-5.6.32-htdocs` queda copiado en el SSD externo: la comparación con la NAS (36 archivos, 176.59 GiB) da 0 diferencias en tamaño y fecha; el histórico tiene ya dos copias. El primer intento de `Volcado-BD.ps1` falló por el archivo de opciones de mysqldump (error en la línea 1, probablemente por falta del encabezado `[client]`); el script registró el error y no dejó ningún volcado |
| 04/12/2026 | Decisión: el SSD externo no se cifra con BitLocker por ahora y se guarda fuera del Site; queda como riesgo pendiente, porque contiene datos del SIG IN-TI |
| 04/12/2026 | Con el archivo de opciones corregido, `mysqldump --all-databases` falla: «Table 'mysql.slave_master_info' doesn't exist in engine (1932)», una tabla InnoDB de la base de sistema de MariaDB. `Volcado-BD.ps1` se cambia para respaldar solo las bases de datos de usuario (las detecta con SHOW DATABASES, sin `mysql`, `information_schema`, `performance_schema` ni `sys`) o las indicadas con `-Bases`. La base de sistema `mysql` (usuarios y permisos) no queda en el volcado: hay que anotar en el Anexo D el usuario y las bases que usa el sistema. Se debe revisar si el volcado manual del 01/12/2026 con `--all-databases` quedó completo |
| 04/12/2026 | Primera corrida real de `Volcado-BD.ps1` (17:49): OK, 6 bases (backup, ippi, phpmyadmin, scripts, share y test), 17.3 MiB. Antes, el intento de borrar desde phpMyAdmin las bases `backup`, `scripts` y `share` falló con el error 1010 («Directory not empty», error 41): hay archivos sueltos en la carpeta de datos que MariaDB no reconoce, otro indicio de que `mysql\data` mezcla archivos de versiones distintas. No se borran por ahora; se revisan después de verificar una restauración. Se agrega `Volcado-BD.bat` para que Iperius lo lance |
| 04/12/2026 | Primera corrida de la tarea de Iperius «BD-SIG-IN-TI» (18:04): ejecutó `Volcado-BD.bat` y copió `C:\Respaldos\BD` a la NAS (`SIG_IN-TI\BD\BD-SIG-IN-TI\C\respaldos\BD\`: 3 volcados, 52.4 MiB). El volcado `bd_2026-12-04_1742.sql` (18.7 MB) es el **incompleto** del primer intento fallido y debe borrarse del servidor y de la NAS. En «Otros procesos» faltaba marcar «Esperar la finalización del proceso». `Volcado-BD.ps1` se corrige para borrar el volcado cuando falla o queda incompleto. El volcado manual del 01/12 ya no existe (`E:\Respaldos` está vacío); la carpeta `BD-MariaDB` del histórico contiene exportaciones por base hechas con phpMyAdmin el 03 y 04/12, entre ellas `ippi` (18.9 MiB, 12:22), que no terminan con la línea de mysqldump |

---
*Pendiente de validación técnica y visto bueno de la Subdirección de Desarrollo de Tecnologías de la Información.*

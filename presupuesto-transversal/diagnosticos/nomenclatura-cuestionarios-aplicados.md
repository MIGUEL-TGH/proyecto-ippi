# Nomenclatura de los cuestionarios aplicados (PDF escaneados)

## Dónde se guardan

Los PDF **no se guardan en este repositorio**. Contienen datos personales: edad, género, autoadscripción, lengua y, a veces, contacto. Se quedan en:

```
C:\Users\IPPI 11\Documents\IPPI\2026\diagnosticos-ti\
├── aplicados-C1-estudiantes\                   Cuestionario 1 (0.1.2)
├── aplicados-C2-mayores-de-18\                 Cuestionario 2 (0.2.2)
└── concentracion-cuestionarios-aplicados.xlsx  registro de todos los PDF
```

El papel original queda bajo resguardo y bajo llave en la bodega. A SECIHTI y a cualquier otra institución o persona que lo solicite **solo se entregan resultados agregados**, sin nombres, teléfonos ni ningún otro dato que el equipo de Transparencia considere sensible.

## Patrón del nombre

```
TIPO-CONSECUTIVO-CLAVEINEGI-FECHA.pdf
```

| Parte | Largo | Regla |
|---|---|---|
| `TIPO` | 2 | `C1` = estudiantes; `C2` = personas de 18 años o más |
| `CONSECUTIVO` | 5 | `00001`, `00002`… Cada tipo numera por separado. Un número nunca se reutiliza. |
| `CLAVEINEGI` | 7 | Municipio (3 dígitos) + localidad (4 dígitos), según el catálogo del Censo 2020 de INEGI |
| `FECHA` | 10 | Fecha de la **sección A** del cuestionario, en formato `AAAA-MM-DD` |

Ejemplos:

| Archivo | Cuestionario | Localidad | Municipio |
|---|---|---|---|
| `C1-00001-1240003-2026-11-27.pdf` | 1, estudiantes | San Juan Atzingo | San Gabriel Chilac |
| `C2-00001-2170049-2026-11-27.pdf` | 2, 18 años o más | Quiaptepec | Zoquitlán |

Como cada parte tiene largo fijo, el nombre siempre mide 31 caracteres (incluido `.pdf`). El folio con que se identifica el cuestionario en la base es `C1-00001` o `C2-00001`.

Un PDF es **un cuestionario completo**: todas sus hojas, en orden y por ambos lados.

## Casos especiales

| Situación | Qué se pone |
|---|---|
| La localidad no está en el catálogo o no se lee | Clave del municipio + `0000` (ej. `2170000`), y lo que dice la hoja se anota en `lugar_escrito_en_hoja` del Excel |
| La hoja no trae fecha | `0000-00-00` en el nombre; la celda de fecha se deja vacía |
| Un PDF se descarta o se vuelve a escanear | Su número queda sin usar y el nuevo PDF toma el siguiente consecutivo |

## Cómo se usa el Excel de concentración

En la hoja `registro` solo se capturan tipo, consecutivo, clave INEGI y fecha. El Excel calcula solo el folio, el municipio, la localidad, la microrregión, la macrorregión y el **nombre exacto con que debe guardarse el PDF** (columna `archivo_pdf`). La columna `control` avisa de folios repetidos, claves mal escritas o fechas faltantes.

Las claves se buscan en la hoja `catalogo`, que tiene las 6,568 localidades del Censo 2020 más una clave `0000` por cada uno de los 217 municipios.

Las columnas de clave van con formato Texto para que Excel no borre los ceros a la izquierda (`0010004`, no `10004`).

## Qué no va en el nombre ni en el Excel

- Nombres de personas: estudiante, persona entrevistada ni aplicador.
- El Cuestionario 2 trae el Talón de contacto (teléfono o medio de contacto y tema de interés) impreso como recuadro al final de la página 9, así que **queda dentro de cada PDF** del C2. Lo que se anote ahí se registra solo en la hoja `datos_sensibles` del Excel, igual que el contacto de la pregunta G-06 del Cuestionario 1.

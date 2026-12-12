# reducir-office

Reduce el peso de archivos de Office (`.xlsx`, `.xlsm`, `.docx`) que crecieron por capturas de pantalla o fuentes incrustadas.

## Qué hace

| Tipo | Qué cambia | Qué NO toca |
|---|---|---|
| Excel (`.xlsx`, `.xlsm`) | Cada captura/foto se guarda al **doble de su tamaño visible** en la hoja (nunca se agranda) y en el formato más liviano (PNG optimizado o JPEG calidad 88). | Hojas, fórmulas, macros, posición y tamaño de las imágenes. |
| Word (`.docx`) | Quita la incrustación de **Calibri** y **Calibri Light** (vienen con Office). | Texto, estilos, imágenes (membrete incluido) y las demás fuentes incrustadas. |

Resultados reales (09/12/2026): un Excel de 84.7 MB quedó en 15.9 MB; uno de 146.9 MB, en 9.9 MB; cada `.docx` de 6.4 MB, en 1.4 MB.

## Requisitos

- Windows con **Python 3** (https://www.python.org/downloads/, marcar *Add python.exe to PATH*).
- Librerías: el `.bat` ofrece instalarlas solo (`pillow`, `openpyxl`, `python-docx`). A mano:
  `python -m pip install --user pillow openpyxl python-docx`

## Uso

1. **Arrastrar** archivos o carpetas sobre `reducir-office.bat`, o hacer doble clic y escribir la ruta.
2. Elegir el modo:
   - **1 – Copias (recomendado):** crea `nombre - reducido.xlsx` junto al original y no lo toca. Revisar la copia en Excel/Word.
   - **2 – Reemplazar:** sustituye el original, con las protecciones de abajo.

Desde consola, sin preguntas:

```bat
reducir-office.bat /copias "Y:\Presupuestos"
reducir-office.bat /reemplazar "C:\ruta\archivo.xlsx"
python reducir_office.py "C:\ruta" --factor 1.5      :: más liviano, menos nítido
```

Con una **carpeta** se procesan sus subcarpetas y solo los archivos de 1 MB o más (`--min-mb`, `--sin-subcarpetas`). Un archivo suelto se procesa siempre. Los archivos `... - reducido.*` se ignoran, y el nombre `- reducido` queda reservado para este programa (se vuelve a generar en cada ejecución).

## Qué comprueba antes de dar por buena una reducción

- Todas las partes que no son imágenes quedan **idénticas byte a byte** (solo cambian las referencias internas `png -> jpeg`).
- Ninguna referencia interna queda rota; todos los XML son válidos; cada imagen abre y conserva su proporción.
- Abre con `openpyxl` / `python-docx` con las mismas hojas, imágenes, dimensiones y texto.
- Si algo falla, **no se usa el resultado** y el original queda intacto.
- Si el ahorro es menor al 5 %, no genera copia.

## Protecciones del modo *Reemplazar*

1. No reemplaza si el archivo está **abierto** (archivo de bloqueo `~$` o acceso exclusivo denegado).
2. No reemplaza si el original **cambió** mientras se procesaba (descarta la copia, que ya no tendría esos cambios).
3. Guarda un **respaldo** en `Documentos\respaldo-reducir-office\<fecha-hora>\` (con la misma estructura de carpetas) y confirma que coincide por hash SHA-256.
4. Tras reemplazar, vuelve a comprobar el hash del resultado.

Para volver atrás, copiar el archivo del respaldo a su ubicación original. Esa carpeta no se borra sola: bórrela cuando ya no la necesite.

## Limitaciones

- Solo reduce imágenes colocadas en las hojas de Excel (dibujos). No toca imágenes dentro de celdas, gráficos ni encabezados, ni imágenes de Word o PowerPoint.
- No admite `.xls`, `.xlsb` ni `.doc` (formatos antiguos).
- El JPEG es con pérdida: para capturas a 2x se ve igual a simple vista, pero si necesita una imagen sin ninguna pérdida, use el original.
- Después de reducir, **abra el archivo en Excel/Word** y revise (en especial los `.xlsm`, para confirmar que las macros funcionan). La verificación automática no sustituye abrirlo en la aplicación real.

## Cómo funciona (para aprender)

Un `.xlsx` / `.docx` es un ZIP. Las imágenes están en `xl/media/` (`word/media/`); su tamaño visible está en `xl/drawings/drawingN.xml` (en EMU, 9525 EMU = 1 px a 96 dpi) y la hoja las enlaza por los archivos `.rels`. El programa reescribe solo los archivos de `media/` y actualiza los `.rels` (y `[Content_Types].xml` si aparece el tipo JPEG), sin tocar los `drawing`, así la posición y el tamaño en la hoja no cambian. En Word, las fuentes incrustadas están en `word/fonts/*.odttf` y se enlazan desde `word/fontTable.xml`.

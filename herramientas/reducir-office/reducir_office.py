# -*- coding: utf-8 -*-
"""
reducir_office.py - Reduce el peso de archivos de Office (.xlsx, .xlsm, .docx).

Excel (.xlsx / .xlsm)
    Las capturas y fotos se guardan al doble de su tamaño visible en la hoja
    (nunca se agrandan) y, imagen por imagen, en el formato más liviano
    (PNG optimizado o JPEG calidad 88). No se tocan hojas, fórmulas, macros,
    ni la posición y el tamaño de cada imagen.

Word (.docx)
    Se quita la incrustación de las fuentes Calibri y Calibri Light (vienen con
    Office). No se tocan texto, estilos, imágenes ni las demás fuentes.

Por defecto crea "<nombre> - reducido.<ext>" junto a cada archivo y NO toca el
original. Con --reemplazar sustituye el original, después de comprobar que no
esté abierto ni haya cambiado, y de guardar un respaldo verificado por hash.

Uso:
    python reducir_office.py RUTA [RUTA ...] [--reemplazar] [opciones]
    (RUTA = archivo o carpeta; una carpeta se recorre con sus subcarpetas)
"""
import argparse
import datetime
import hashlib
import io
import os
import posixpath
import re
import shutil
import sys
import traceback
import xml.dom.minidom as minidom
import xml.etree.ElementTree as ET
import zipfile

try:
    from PIL import Image
except ImportError:
    sys.stderr.write('Falta la libreria Pillow. Instalela con:\n'
                     '    python -m pip install --user pillow openpyxl python-docx\n')
    sys.exit(2)
try:
    import openpyxl
except ImportError:
    openpyxl = None
try:
    import docx as python_docx
except ImportError:
    python_docx = None

SUFIJO = ' - reducido'
EXTENSIONES = ('.xlsx', '.xlsm', '.docx')
MIN_AHORRO = 0.05          # si no baja al menos 5 %, no se genera copia
JPEG_DEFAULT = '<Default Extension="jpeg" ContentType="image/jpeg"/>'
NS = {
    'xdr': 'http://schemas.openxmlformats.org/drawingml/2006/spreadsheetDrawing',
    'a': 'http://schemas.openxmlformats.org/drawingml/2006/main',
    'r': 'http://schemas.openxmlformats.org/officeDocument/2006/relationships',
}
RE_DRAWING_RELS = re.compile(r'xl/drawings/_rels/drawing\d+\.xml\.rels$')
MIB = 1024 * 1024


# ----------------------------------------------------------------- utilidades
def sha256(ruta):
    h = hashlib.sha256()
    with open(ruta, 'rb') as f:
        for bloque in iter(lambda: f.read(1 << 20), b''):
            h.update(bloque)
    return h.hexdigest()


def relaciones(z, nombre):
    """{Id: Target} de un archivo .rels."""
    d = {}
    for m in re.finditer(r'<Relationship\b[^>]*>', z.read(nombre).decode('utf8')):
        s = m.group(0)
        d[re.search(r'Id="([^"]+)"', s).group(1)] = re.search(r'Target="([^"]+)"', s).group(1)
    return d


def destinos_inexistentes(z):
    """Targets internos de los .rels que no existen en el zip."""
    nombres = set(z.namelist())
    faltan = []
    for n in nombres:
        if not n.endswith('.rels'):
            continue
        base = posixpath.dirname(posixpath.dirname(n))
        for m in re.finditer(r'<Relationship\b[^>]*>', z.read(n).decode('utf8')):
            rel = m.group(0)
            if 'TargetMode="External"' in rel:
                continue
            t = re.search(r'Target="([^"]+)"', rel).group(1)
            p = t.lstrip('/') if t.startswith('/') else posixpath.normpath(posixpath.join(base, t))
            if p not in nombres:
                faltan.append(f'{n} -> {t}')
    return faltan


def xml_mal_formados(z):
    malos = []
    for n in z.namelist():
        if n.endswith(('.xml', '.rels')):
            try:
                minidom.parseString(z.read(n))
            except Exception:
                malos.append(n)
    return malos


# ------------------------------------------------------------------- Excel
def tamanos_visibles(zin):
    """({medio: (ancho, alto) máximo visible en px a 96 dpi}, {medios que no se deben tocar})."""
    nombres = set(zin.namelist())
    disp, bloqueados = {}, set()
    # medios referenciados por algo que no sea un dibujo de hoja: no se tocan
    for n in nombres:
        if n.endswith('.rels') and not RE_DRAWING_RELS.match(n):
            for t in relaciones(zin, n).values():
                if '/media/' in t:
                    bloqueados.add('xl/media/' + t.split('/')[-1])
    for n in nombres:
        m = re.match(r'xl/drawings/(drawing\d+)\.xml$', n)
        rels_nombre = f'xl/drawings/_rels/{m.group(1)}.xml.rels' if m else None
        if not m or rels_nombre not in nombres:
            continue
        rels = relaciones(zin, rels_nombre)
        for pic in ET.fromstring(zin.read(n)).iter('{%s}pic' % NS['xdr']):
            blip = pic.find('.//a:blip', NS)
            if blip is None:
                continue
            rid = blip.get('{%s}embed' % NS['r'])
            if rid not in rels:
                continue
            medio = 'xl/media/' + rels[rid].split('/')[-1]
            ext = pic.find('.//a:xfrm/a:ext', NS)
            if ext is None:
                bloqueados.add(medio)
                continue
            w, h = int(ext.get('cx')) / 9525, int(ext.get('cy')) / 9525
            pw, ph = disp.get(medio, (0, 0))
            disp[medio] = (max(pw, w), max(ph, h))
    return disp, bloqueados


def procesar_imagen(nombre, datos, disp, factor, calidad, nombres):
    """Devuelve (nombre_nuevo, bytes_nuevos). Nunca devuelve algo más pesado."""
    dw, dh = disp[nombre]
    if dw < 1 or dh < 1:
        return nombre, datos
    im = Image.open(io.BytesIO(datos))
    w, h = im.size
    s = min(1.0, dw * factor / w, dh * factor / h)          # nunca ampliar
    if im.mode == 'P':
        con_alfa = 'transparency' in im.info
    elif im.mode in ('RGBA', 'LA', 'PA'):
        con_alfa = im.convert('RGBA').getchannel('A').getextrema() != (255, 255)
    else:
        con_alfa = False
    im = im.convert('RGBA' if con_alfa else 'RGB')
    if s < 1.0:
        im = im.resize((max(1, round(w * s)), max(1, round(h * s))), Image.LANCZOS)
    buf = io.BytesIO()
    im.save(buf, 'PNG', optimize=True)
    mejor = (nombre, buf.getvalue())
    if not con_alfa:                                         # captura opaca: probar JPEG
        nuevo = nombre[:-4] + '.jpeg'
        if nuevo not in nombres:
            buf = io.BytesIO()
            im.save(buf, 'JPEG', quality=calidad, subsampling=0, optimize=True)
            if len(buf.getvalue()) < len(mejor[1]):
                mejor = (nuevo, buf.getvalue())
    return mejor if len(mejor[1]) < len(datos) else (nombre, datos)


def reducir_excel(src, dst, factor, calidad):
    zin = zipfile.ZipFile(src)
    nombres = set(zin.namelist())
    ct = zin.read('[Content_Types].xml').decode('utf8')
    tiene_jpeg = 'Extension="jpeg"' in ct or "Extension='jpeg'" in ct
    disp, bloqueados = tamanos_visibles(zin)

    renombrados, nuevos = {}, {}
    antes = despues = 0
    for n in zin.namelist():
        if n.startswith('xl/media/') and n.lower().endswith('.png') and n in disp and n not in bloqueados:
            datos = zin.read(n)
            nn, nd = procesar_imagen(n, datos, disp, factor, calidad, nombres)
            antes += len(datos)
            despues += len(nd)
            nuevos[n] = nd
            if nn != n:
                renombrados[n] = nn

    with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as zout:
        for info in zin.infolist():
            n = info.filename
            datos = nuevos[n] if n in nuevos else zin.read(n)
            if n == '[Content_Types].xml' and renombrados and not tiene_jpeg:
                m = re.search(r'<Types[^>]*>', ct)
                if not m:
                    raise RuntimeError('[Content_Types].xml inesperado')
                datos = (ct[:m.end()] + JPEG_DEFAULT + ct[m.end():]).encode('utf8')
            elif n.endswith('.rels') and renombrados:
                txt = datos.decode('utf8')
                for viejo, nuevo in renombrados.items():
                    v, nv = viejo.split('/')[-1], nuevo.split('/')[-1]
                    txt = txt.replace(f'/media/{v}"', f'/media/{nv}"').replace(f"/media/{v}'", f"/media/{nv}'")
                datos = txt.encode('utf8')
            zi = zipfile.ZipInfo(renombrados.get(n, n), date_time=info.date_time)
            zi.compress_type = zipfile.ZIP_DEFLATED
            zi.external_attr = info.external_attr
            zout.writestr(zi, datos)
    return f'{len(nuevos)} imágenes revisadas ({antes / MIB:.1f} -> {despues / MIB:.1f} MB)'


def verificar_excel(orig, red):
    problemas = []
    a, b = zipfile.ZipFile(orig), zipfile.ZipFile(red)
    if b.testzip() is not None:
        problemas.append('zip dañado')
    if len(a.namelist()) != len(b.namelist()):
        problemas.append('distinto número de partes')
    problemas += [f'xml mal formado: {n}' for n in xml_mal_formados(b)]
    bset = set(b.namelist())
    for n in a.namelist():                       # todo lo que no es imagen ni .rels, idéntico
        if n.startswith('xl/media/') or n.endswith('.rels'):
            continue
        if n not in bset:
            problemas.append(f'falta {n}')
        elif a.read(n) != b.read(n):
            if n == '[Content_Types].xml' and \
                    b.read(n).decode('utf8').replace(JPEG_DEFAULT, '', 1) == a.read(n).decode('utf8'):
                continue
            problemas.append(f'parte distinta: {n}')
    for n in a.namelist():                       # .rels: solo cambia png -> jpeg
        if not n.endswith('.rels'):
            continue
        ra, rb = relaciones(a, n), relaciones(b, n)
        if ra.keys() != rb.keys():
            problemas.append(f'ids de relaciones distintos: {n}')
            continue
        for k in ra:
            if ra[k] != rb[k] and not (ra[k].endswith('.png') and rb[k] == ra[k][:-4] + '.jpeg'
                                        and 'xl/media/' + rb[k].split('/')[-1] in bset):
                problemas.append(f'relación inesperada: {n} {k}')
    problemas += [f'referencia rota: {x}' for x in destinos_inexistentes(b)]
    bm = {re.sub(r'\.(png|jpe?g)$', '', n, flags=re.I): n for n in b.namelist() if n.startswith('xl/media/')}
    for n in a.namelist():                       # cada imagen abre y conserva su proporción
        if n.startswith('xl/media/'):
            clave = re.sub(r'\.(png|jpe?g)$', '', n, flags=re.I)
            i0 = Image.open(io.BytesIO(a.read(n)))
            i1 = Image.open(io.BytesIO(b.read(bm[clave])))
            i1.load()
            if abs((i1.size[0] / i1.size[1]) / (i0.size[0] / i0.size[1]) - 1) > 0.008:
                problemas.append(f'proporción alterada: {n}')
    if openpyxl is not None:                     # mismas hojas, imágenes y dimensiones
        kv = orig.lower().endswith('.xlsm')

        def resumen(p):
            wb = openpyxl.load_workbook(p, keep_vba=kv)
            return [(w.title, len(w._images), w.max_row, w.max_column) for w in wb]
        if resumen(orig) != resumen(red):
            problemas.append('hojas/imágenes/dimensiones distintas (openpyxl)')
    return problemas


# -------------------------------------------------------------------- Word
def reducir_word(src, dst, fuentes):
    zin = zipfile.ZipFile(src)
    if 'word/fontTable.xml' not in zin.namelist() or 'word/_rels/fontTable.xml.rels' not in zin.namelist():
        return None
    ft = zin.read('word/fontTable.xml').decode('utf8')
    rels = zin.read('word/_rels/fontTable.xml.rels').decode('utf8')
    ids = set()

    def quitar_embeds(m):
        if m.group(1) not in fuentes:
            return m.group(0)
        for e in re.findall(r'<w:embed\w+\b[^>]*/>', m.group(0)):
            ids.add(re.search(r'r:id="([^"]+)"', e).group(1))
        return re.sub(r'<w:embed\w+\b[^>]*/>', '', m.group(0))

    ft_nuevo = re.sub(r'<w:font w:name="([^"]+)">.*?</w:font>', quitar_embeds, ft, flags=re.S)
    if not ids:
        return None                               # nada que quitar
    archivos = set()

    def quitar_rel(m):
        rid = re.search(r'Id="([^"]+)"', m.group(0)).group(1)
        if rid in ids:
            archivos.add('word/' + re.search(r'Target="([^"]+)"', m.group(0)).group(1))
            return ''
        return m.group(0)

    rels_nuevo = re.sub(r'<Relationship\b[^>]*/>', quitar_rel, rels)
    if len(archivos) != len(ids):
        raise RuntimeError('fuentes incrustadas sin su relación')
    with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as zout:
        for info in zin.infolist():
            n = info.filename
            if n in archivos:
                continue
            datos = zin.read(n)
            if n == 'word/fontTable.xml':
                datos = ft_nuevo.encode('utf8')
            elif n == 'word/_rels/fontTable.xml.rels':
                datos = rels_nuevo.encode('utf8')
            zi = zipfile.ZipInfo(n, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zout.writestr(zi, datos)
    return f'{len(archivos)} fuentes incrustadas quitadas ({", ".join(sorted(fuentes))})'


def verificar_word(orig, red):
    problemas = []
    a, b = zipfile.ZipFile(orig), zipfile.ZipFile(red)
    if b.testzip() is not None:
        problemas.append('zip dañado')
    problemas += [f'xml mal formado: {n}' for n in xml_mal_formados(b)]
    bset = set(b.namelist())
    for n in a.namelist():
        if n in bset:
            if n not in ('word/fontTable.xml', 'word/_rels/fontTable.xml.rels') and a.read(n) != b.read(n):
                problemas.append(f'parte distinta: {n}')
        elif not n.startswith('word/fonts/'):
            problemas.append(f'falta {n}')
    problemas += [f'referencia rota: {x}' for x in destinos_inexistentes(b)]
    if python_docx is not None:
        da, db = python_docx.Document(orig), python_docx.Document(red)
        if [p.text for p in da.paragraphs] != [p.text for p in db.paragraphs] or len(da.tables) != len(db.tables):
            problemas.append('el texto o las tablas cambiaron (python-docx)')
    return problemas


# ------------------------------------------------------- uso / respaldo / reemplazo
def en_uso(ruta):
    """Motivo (str) si el archivo parece abierto o bloqueado; None si está libre."""
    carpeta, nombre = os.path.split(ruta)
    for lock in dict.fromkeys(('~$' + nombre, '~$' + nombre[2:])):
        if os.path.exists(os.path.join(carpeta, lock)):
            return (f'hay un archivo de bloqueo ({lock}): alguien lo tiene abierto '
                    '(si nadie lo usa, es un resto viejo y se puede borrar)')
    try:
        with open(ruta, 'r+b'):
            pass
    except OSError:
        return 'es de solo lectura' if not os.access(ruta, os.W_OK) else 'está en uso por otro programa o usuario'
    return None


def ruta_respaldo(raiz, ruta):
    unidad, resto = os.path.splitdrive(os.path.abspath(ruta))
    unidad = re.sub(r'[:\\/]+', '_', unidad).strip('_') or 'local'
    return os.path.join(raiz, unidad, resto.lstrip('\\/'))


def firma(ruta):
    st = os.stat(ruta)
    return st.st_mtime_ns, st.st_size


def reemplazar_original(src, dst, firma_inicial, raiz_respaldo):
    """Devuelve (reemplazado, mensaje, borrar_copia)."""
    motivo = en_uso(src)
    if motivo:
        return False, f'No reemplazado: {motivo}. Se dejó la copia "{os.path.basename(dst)}".', False
    cambio = ('No reemplazado: el original cambió mientras se procesaba; se descartó la copia reducida '
              '(no incluía esos cambios). Vuelva a ejecutar.')
    if firma(src) != firma_inicial:
        return False, cambio, True
    resp = ruta_respaldo(raiz_respaldo, src)
    os.makedirs(os.path.dirname(resp), exist_ok=True)
    shutil.copy2(src, resp)
    if sha256(resp) != sha256(src):
        return False, 'No reemplazado: el respaldo no coincide con el original.', False
    if firma(src) != firma_inicial:
        return False, cambio, True
    hash_nuevo = sha256(dst)
    os.replace(dst, src)
    if sha256(src) != hash_nuevo:
        return False, f'ATENCIÓN: el resultado no coincide. Restaure desde el respaldo: {resp}', False
    return True, f'Reemplazado. Respaldo del original: {resp}', False


# ------------------------------------------------------------------ principal
def procesar(src, a, raiz_respaldo):
    """Devuelve (estado, antes_bytes, despues_bytes, ok)."""
    carpeta, nombre = os.path.split(src)
    base, ext = os.path.splitext(nombre)
    dst = os.path.join(carpeta, base + SUFIJO + ext)
    tmp = os.path.join(carpeta, '~reducir-' + nombre)
    antes = os.path.getsize(src)
    f0 = firma(src)
    try:
        if ext.lower() in ('.xlsx', '.xlsm'):
            detalle = reducir_excel(src, tmp, a.factor, a.calidad)
            verificar = verificar_excel
        else:
            detalle = reducir_word(src, tmp, set(a.fuentes))
            verificar = verificar_word
            if detalle is None:
                return 'Sin cambios: no tiene fuentes incrustadas que quitar.', antes, antes, True
        despues = os.path.getsize(tmp)
        if despues > antes * (1 - MIN_AHORRO):
            return f'Sin ahorro significativo ({antes / MIB:.1f} -> {despues / MIB:.1f} MB); no se generó copia.', antes, antes, True
        problemas = verificar(src, tmp)
        if problemas:
            return 'NO SE USÓ el resultado, falló la verificación: ' + '; '.join(problemas[:4]), antes, antes, False
        os.replace(tmp, dst)
        estado = f'{detalle}. Verificado.'
        if a.reemplazar:
            ok, msg, borrar = reemplazar_original(src, dst, f0, raiz_respaldo)
            if borrar and os.path.exists(dst):
                os.remove(dst)
            if ok:
                return f'{estado} {msg}', antes, despues, True
            return f'{estado} {msg}', antes, despues, False
        return f'{estado} Copia: {os.path.basename(dst)}', antes, despues, True
    except Exception as e:
        if os.environ.get('REDUCIR_DEBUG'):
            traceback.print_exc()
        return f'ERROR: {type(e).__name__}: {e}', antes, antes, False
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)


def reunir(rutas, min_bytes, recursivo):
    vistos, salida, avisos = set(), [], []

    def agregar(p, explicito):
        nombre = os.path.basename(p)
        stem, ext = os.path.splitext(nombre)
        if nombre.startswith(('~$', '~reducir-')) or stem.endswith(SUFIJO):
            return
        if ext.lower() not in EXTENSIONES:
            if explicito:
                avisos.append(f'Tipo no soportado (solo {", ".join(EXTENSIONES)}): {p}')
            return
        if not explicito and os.path.getsize(p) < min_bytes:
            return
        clave = os.path.normcase(os.path.abspath(p))
        if clave not in vistos:
            vistos.add(clave)
            salida.append(os.path.abspath(p))

    for r in rutas:
        r = r.strip().strip('"')
        if os.path.isdir(r):
            for dp, dn, fn in os.walk(r):
                for f in sorted(fn):
                    agregar(os.path.join(dp, f), False)
                if not recursivo:
                    break
        elif os.path.isfile(r):
            agregar(r, True)
        else:
            avisos.append(f'No existe: {r}')
    return salida, avisos


def main():
    p = argparse.ArgumentParser(description='Reduce el peso de archivos .xlsx, .xlsm y .docx.')
    p.add_argument('rutas', nargs='+', help='archivos o carpetas')
    p.add_argument('--reemplazar', action='store_true',
                   help='reemplaza los originales (con respaldo); sin esto solo crea copias "- reducido"')
    p.add_argument('--respaldo', default=None,
                   help='carpeta de respaldos (por defecto Documentos\\respaldo-reducir-office\\<fecha-hora>)')
    p.add_argument('--factor', type=float, default=2.0,
                   help='píxeles por píxel visible; 2.0 = nítido al hacer zoom, 1.5 = más liviano (def. 2.0)')
    p.add_argument('--calidad', type=int, default=88, help='calidad JPEG 1-95 (def. 88)')
    p.add_argument('--min-mb', type=float, default=1.0,
                   help='en carpetas, ignora archivos menores a estos MB (def. 1)')
    p.add_argument('--sin-subcarpetas', action='store_true', help='no recorrer subcarpetas')
    p.add_argument('--fuentes', nargs='+', default=['Calibri', 'Calibri Light'],
                   help='fuentes incrustadas a quitar de los .docx (def. Calibri "Calibri Light")')
    a = p.parse_args()
    if not (0.5 <= a.factor <= 4) or not (1 <= a.calidad <= 95):
        p.error('--factor debe estar entre 0.5 y 4, y --calidad entre 1 y 95')

    try:
        sys.stdout.reconfigure(encoding='utf-8', errors='replace')
    except Exception:
        pass
    archivos, avisos = reunir(a.rutas, int(a.min_mb * 1_000_000), not a.sin_subcarpetas)
    for av in avisos:
        print('AVISO:', av)
    if not archivos:
        print('No hay archivos que procesar.')
        return 1
    raiz = a.respaldo or os.path.join(os.path.expanduser('~'), 'Documents', 'respaldo-reducir-office',
                                      datetime.datetime.now().strftime('%Y-%m-%d_%H%M'))
    print(f'Modo: {"REEMPLAZAR originales (con respaldo)" if a.reemplazar else "crear copias - reducido (no toca los originales)"}')
    print(f'Archivos: {len(archivos)}\n')
    tot_a = tot_d = errores = 0
    for i, src in enumerate(archivos, 1):
        print(f'[{i}/{len(archivos)}] {src}', flush=True)
        estado, antes, despues, ok = procesar(src, a, raiz)
        print(f'      {antes / MIB:.1f} MB -> {despues / MIB:.1f} MB | {estado}\n', flush=True)
        tot_a += antes
        tot_d += despues
        errores += (not ok)
    print(f'Total: {tot_a / MIB:.1f} MB -> {tot_d / MIB:.1f} MB  |  {len(archivos) - errores} bien, {errores} con aviso o error')
    if a.reemplazar and os.path.isdir(raiz):
        print(f'Respaldos en: {raiz}')
    return 1 if errores else 0


if __name__ == '__main__':
    sys.exit(main())

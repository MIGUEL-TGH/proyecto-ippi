# Convierte un documento Markdown a Word sobre la hoja membretada institucional.
# Uso: python -I md_a_word.py <plantilla.docx> <entrada.md> <salida.docx>
import io, re, sys
import docx
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt, RGBColor

CUERPO, TITULOS = 'Adelle Sans', 'Gilroy'
GUINDA = RGBColor(0x62, 0x11, 0x32)
BLANCO = RGBColor(0xFF, 0xFF, 0xFF)
VERDE = '216358'     # relleno del encabezado de las tablas
# Bitacora de acceso (tabla de filas vacias de 6 columnas): anchos fijos en twips, como quedaron en el Word
ANCHOS_BITACORA = [1134, 1134, 1134, 2835, 1757, 840]

plantilla, entrada, salida = sys.argv[1:4]
doc = docx.Document(plantilla)
body = doc.element.body
for hijo in list(body):
    if hijo.tag != qn('w:sectPr'):
        body.remove(hijo)          # fuera todo el texto del oficio usado como plantilla

ancho = doc.sections[0].page_width - doc.sections[0].left_margin - doc.sections[0].right_margin


def fuente(run, nombre=CUERPO, tam=10, color=None):
    run.font.name = nombre
    rpr = run._element.get_or_add_rPr()
    rf = rpr.find(qn('w:rFonts'))
    for a in ('w:ascii', 'w:hAnsi', 'w:cs', 'w:eastAsia'):
        rf.set(qn(a), nombre)
    run.font.size = Pt(tam)
    if color is not None:
        run.font.color.rgb = color


def texto(p, s, tam=10, negrita=False, nombre=CUERPO, color=None):
    for parte in re.split(r'(\*\*.+?\*\*|\*[^*]+?\*|`[^`]+?`)', s):
        if not parte:
            continue
        b, i = negrita, False
        if parte.startswith('**'):
            parte, b = parte[2:-2], True
        elif parte.startswith('*'):
            parte, i = parte[1:-1], True
        elif parte.startswith('`'):
            parte = parte[1:-1]
        r = p.add_run(parte)
        r.bold, r.italic = b, i
        fuente(r, nombre, tam, color)


def parrafo(antes=0, despues=4, alinear=None, sig=False):
    p = doc.add_paragraph()
    f = p.paragraph_format
    f.space_before, f.space_after, f.line_spacing = Pt(antes), Pt(despues), 1.05
    f.keep_with_next = sig
    if alinear is not None:
        p.alignment = alinear
    return p


def marcar(elemento, etiqueta, **atributos):
    e = OxmlElement(etiqueta)
    for k, v in atributos.items():
        e.set(qn('w:' + k), v)
    elemento.append(e)
    return e


def tabla(filas, firmas=False, vacias=0, espacio=True):
    n = len(filas[0])
    if vacias:
        filas = filas[:1] + [[''] * n for _ in range(vacias)]
    t = doc.add_table(rows=len(filas), cols=n)
    t.alignment = WD_TABLE_ALIGNMENT.CENTER
    t.autofit = False
    bordes = marcar(t._tbl.tblPr, 'w:tblBorders')
    for lado in ('top', 'left', 'bottom', 'right', 'insideH', 'insideV'):
        marcar(bordes, 'w:' + lado, val='single', sz='4', space='0', color='808080')
    # ancho de columna segun el texto mas largo, con un minimo para que ninguna quede ilegible
    pesos = [max(8, min(60, max(len(f[c]) for f in filas))) for c in range(n)]
    if firmas:
        pesos = [9, 30, 26, 10]
    if vacias and n == len(ANCHOS_BITACORA):
        pesos = ANCHOS_BITACORA
    anchos = [int(ancho * p / sum(pesos)) for p in pesos]
    minimos = [Cm(0.19 * max(len(w.strip('*')) for f in filas for w in (f[c].split() or [''])) + 0.45) for c in range(n)]
    for _ in range(4):
        faltan = sum(max(0, m - a) for a, m in zip(anchos, minimos))
        holgura = sum(max(0, a - m) for a, m in zip(anchos, minimos))
        if faltan and holgura:
            anchos = [int(m) if a < m else int(a - faltan * (a - m) / holgura) for a, m in zip(anchos, minimos)]
    tam = 9 if n <= 4 else 8
    for i, fila in enumerate(filas):
        row = t.rows[i]
        trpr = row._tr.get_or_add_trPr()
        marcar(trpr, 'w:cantSplit')
        if i == 0:
            marcar(trpr, 'w:tblHeader')
            if not vacias:
                row.height = Cm(0.5)
        elif firmas:
            row.height = Cm(1.6)
        elif vacias:
            row.height = Cm(0.75)
        for c, valor in enumerate(fila):
            celda = row.cells[c]
            celda.width = anchos[c]
            if i == 0:
                tcpr = celda._tc.get_or_add_tcPr()
                marcar(tcpr, 'w:shd', val='clear', color='auto', fill=VERDE)
                if vacias:
                    marcar(tcpr, 'w:vAlign', val='center')
            p = celda.paragraphs[0]
            p.paragraph_format.space_after = Pt(0)
            p.paragraph_format.keep_with_next = firmas and i < len(filas) - 1
            if i == 0 and vacias:
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
            texto(p, valor, tam=tam, negrita=(i == 0), color=BLANCO if i == 0 else None)
    for col, a in zip(t._tbl.tblGrid.findall(qn('w:gridCol')), anchos):
        col.set(qn('w:w'), str(int(a / 635)))
    if espacio:
        parrafo(despues=2)


lineas = io.open(entrada, encoding='utf-8').read().split('\n')


def siguiente(i):
    # siguiente linea con contenido a partir de la i, sin contar vacias ni bloques comentados
    while i < len(lineas):
        l = lineas[i].strip()
        if l.startswith('<!--'):
            while i < len(lineas) and '-->' not in lineas[i]:
                i += 1
        elif l and l != '---':
            return l
        i += 1
    return ''


i = 0
seccion = ''
while i < len(lineas):
    l = lineas[i].rstrip()
    if l.startswith('<!--'):            # bloque comentado: no pasa al Word
        while i < len(lineas) and '-->' not in lineas[i]:
            i += 1
        i += 1
        continue
    if l == '<br>':                     # renglon en blanco de separacion
        parrafo(despues=2)
        i += 1
        continue
    if not l or l == '---':
        i += 1
        continue
    if l.startswith('|'):
        filas = []
        while i < len(lineas) and lineas[i].startswith('|'):
            celdas = [c.strip() for c in lineas[i].strip().strip('|').split('|')]
            if not all(re.fullmatch(r':?-+:?', c) for c in celdas):
                filas.append(celdas)
            i += 1
        sig = siguiente(i)
        nota_sigue = re.fullmatch(r'\*[^*]+\*', sig) is not None
        tabla(filas, firmas=seccion.startswith('Validación'), vacias=14 if 'Bitácora de acceso' in seccion else 0,
              espacio=not (nota_sigue or sig == '## Anexos'))
        continue
    if l.startswith('# '):
        p = parrafo(despues=8, alinear=WD_ALIGN_PARAGRAPH.CENTER)
        texto(p, l[2:], tam=15, negrita=True, nombre=TITULOS, color=GUINDA)
    elif l.startswith('## '):
        seccion = l[3:]
        p = parrafo(antes=8, despues=5, sig=True)
        if seccion == 'Anexos':
            p.paragraph_format.page_break_before = True
        texto(p, seccion, tam=12, negrita=True, nombre=TITULOS, color=GUINDA)
    elif l.startswith('### '):
        seccion = l[4:]
        p = parrafo(antes=6, despues=3, sig=True)
        if seccion.startswith('Anexo C'):   # la ficha de incidentes va completa en su propia hoja
            p.paragraph_format.page_break_before = True
        texto(p, seccion, tam=10.5, negrita=True, nombre=TITULOS)
    elif re.match(r'^\s*(-|\d+\.)\s+', l):
        m = re.match(r'^(\s*)(-|\d+\.)\s+(.*)$', l)
        nivel = 1 if len(m.group(1)) >= 2 else 0
        marca = ('–' if nivel else '•') if m.group(2) == '-' else m.group(2)
        p = parrafo(despues=2, alinear=WD_ALIGN_PARAGRAPH.JUSTIFY)
        f = p.paragraph_format
        f.left_indent, f.first_line_indent = Cm(0.65 + 0.65 * nivel), Cm(-0.5)
        f.keep_with_next = m.group(3).endswith(':')   # la viñeta que introduce una lista no se queda sola al fondo de la hoja
        f.tab_stops.add_tab_stop(Cm(0.65 + 0.65 * nivel))
        texto(p, marca + '\t' + m.group(3))
    elif l.startswith('**') and ':**' in l:
        texto(parrafo(despues=1), l)
    else:
        solo_titulo = re.fullmatch(r'\*\*[^*]+\*\*', l) is not None
        p = parrafo(sig=solo_titulo or l.endswith(':'), alinear=None if solo_titulo else WD_ALIGN_PARAGRAPH.JUSTIFY)
        texto(p, l)
        if re.fullmatch(r'\*[^*]+\*', l):      # nota en cursiva (por ejemplo, la de las siglas KPI)
            parrafo(despues=2)
    i += 1

# Numero de pagina al final del pie de la plantilla
p = doc.sections[0].header.add_paragraph()
p.alignment = WD_ALIGN_PARAGRAPH.RIGHT


def campo(instr):
    r = p.add_run()
    fuente(r, tam=8)
    marcar(r._element, 'w:fldChar', fldCharType='begin')
    t = marcar(r._element, 'w:instrText')
    t.set(qn('xml:space'), 'preserve')
    t.text = instr
    marcar(r._element, 'w:fldChar', fldCharType='separate')
    marcar(r._element, 'w:t').text = '1'
    marcar(r._element, 'w:fldChar', fldCharType='end')


for pieza in ('Página ', None, ' de ', None):
    if pieza is None:
        campo(' PAGE ' if len(p.runs) < 3 else ' NUMPAGES ')
    else:
        r = p.add_run(pieza)
        fuente(r, tam=8)

doc.core_properties.title = lineas[0].lstrip('# ').strip()
doc.core_properties.author = 'IPPI - SDTI'
doc.core_properties.last_modified_by = 'IPPI - SDTI'
doc.core_properties.subject = ''
doc.core_properties.keywords = ''
doc.core_properties.comments = ''
doc.save(salida)
print('guardado', salida)

"""Shared fetch, PDF text and degree matching for the opportunities harvesters.

Every request goes out with the project's User-Agent, at most one a second,
and lands in a cache under OPP_CACHE (default ~/.cache/caefisica/opportunities)
so a rerun reads the disk instead of the source. Pass refresh=True to fetch a
listing again; a posting's bases PDF never changes once published.

physics() decides whether a degree text accepts a physics-family career. A
word "física" counts unless its neighbours make it something else: terapia
física, educación física, seguridad física, saneamiento físico-legal, archivo
físico, análisis físico-químico. career_physics() is the stricter test for
free text that has no degree section.
"""

import collections
import datetime
import hashlib
import io
import json
import os
import re
import time
import unicodedata
import urllib.request

UA = "caefisica-fisicos/1.0 (https://github.com/caefisica)"
CACHE = os.environ.get("OPP_CACHE", os.path.expanduser("~/.cache/caefisica/opportunities"))
PACE = 1.0
_last = [0.0]


def fetch(url, data=None, headers=None, refresh=False, timeout=60):
    key = hashlib.sha1((url + "\0" + (data or "")).encode()).hexdigest()
    path = os.path.join(CACHE, key[:2], key)
    if not refresh and os.path.exists(path):
        with open(path, "rb") as f:
            return f.read()
    wait = PACE - (time.monotonic() - _last[0])
    if wait > 0:
        time.sleep(wait)
    req = urllib.request.Request(url, data=data.encode() if data is not None else None,
                                 headers={"User-Agent": UA, **(headers or {})})
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            body = r.read()
    finally:
        _last[0] = time.monotonic()
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(body)
    return body


def fetch_json(url, **kw):
    return json.loads(fetch(url, **kw))


def pdf_text(url):
    """The text of a PDF, or "" when the file is not a readable PDF. Needs pypdf."""
    import pypdf

    try:
        body = fetch(url)
    except OSError:
        return ""
    if not body.startswith(b"%PDF"):
        return ""
    try:
        reader = pypdf.PdfReader(io.BytesIO(body))
        return "\n".join(p.extract_text() or "" for p in reader.pages)
    except Exception:  # pypdf raises many kinds on broken files
        return ""


def fold(text):
    text = unicodedata.normalize("NFKD", text or "")
    return re.sub(r"\s+", " ", "".join(c for c in text if not unicodedata.combining(c))).lower()


LETTERS = re.compile(r"[^\W\d_]+")


def _key(word):
    """A word without case, acute accents or diaeresis. The tilde of "año" stays."""
    nfd = unicodedata.normalize("NFD", word.lower())
    return unicodedata.normalize("NFC", nfd.replace("\u0301", "").replace("\u0308", ""))


def lexicon(texts):
    """How mixed-case text writes each word: key -> (spelling, "lower", "title" or "upper")."""
    spellings, cases = {}, {}
    for text in texts:
        if text.isupper():
            continue
        for m in LETTERS.finditer(text):
            word, key = m[0], _key(m[0])
            spellings.setdefault(key, collections.Counter())[word.lower()] += 1
            before = text[:m.start()].rstrip()
            # A sentence's first word is capitalised whatever it is.
            if before and before[-1] not in ".:;•-)\n":
                case = "lower" if word.islower() else "upper" if word.isupper() and len(word) > 1 else "title"
                cases.setdefault(key, collections.Counter())[case] += 1
    out = {}
    for key, found in spellings.items():
        seen = cases.get(key, collections.Counter())
        # Headings capitalise common words, so a name or acronym must clearly dominate.
        case = next((c for c in ("title", "upper") if seen[c] > 20 * (seen.total() - seen[c])), "lower")
        out[key] = (found.most_common(1)[0][0], case)
    return out


# Capitals in a title that no mixed-case text spells out.
ACRONYMS = {"CCAL", "CITE", "CLIMANDES", "EHA", "EHMA", "EMA", "HLM", "TDR", "TIC"}
# Spanish always accents these adjectives, and capitals often drop the accent.
ACCENTED = ((r"olog(?=ic[oa]s?$)", "ológ"), (r"ograf(?=ic[oa]s?$)", "ográf"), (r"ometric(?=[oa]s?$)", "ométric"))


# Peruvian regions, towns, rivers and station names. Few mixed-case texts spell them, so
# the lexicon would lowercase them. Words that are also common nouns stay out.
PLACES = {_key(name): name for name in """
    acomayo acostambo alamor amazonas amojao áncash andahuaylas angamos apurímac arequipa ayacucho ayaviri ica
    bagazan bellavista cahua cajamarca callanca callantama canchaque capaso caplina carampoma
    carhuacayan chachapoyas chaquicocha chazuta chiguata chillón chinchao chinchavito chipillico
    chirani chucuanca churubamba coina contamana corellama cotahuasi crisnejas cumba cumbaza
    curpahuasi cusco desaguadero guzmango huallaga huallape hualcuy huamantanga huancane huancata
    huancavelica huanta huánuco huaraz huaros huasimo huatiapa ichuña illpa inambari itaya jicamarca
    julcan junín kovire laive lambayeque lampa laraqueri libertad limbani llaucano locumba loreto
    lucanas lurín macara mallares mantaro marañón marcapomacocha moquegua monzón nanay ñacara paccho
    paimas palca palpa pampata pariacoto pasco patahuasi paucarbamba paucartambo perené piura pisac
    puno putina quillabamba querecotillo ramis rímac sallique sama san santa santo sapillica
    shamboyacu sinsicap socosani sondorillo sumbay susapaya tabaconas tacna talapalca tamanco
    tambogrande tambopata tarata ticapampa timicurillo tongod tumbes ucayali umalzo uzuña vichaycocha
    yacango yantac
""".split()}
# Spelled without the accent the title may lack.
PLACES["martin"] = "martín"


def repair(title):
    """A title without the damage some sources do to its characters."""
    # A mis-encoded Ó arrives as "¿¿", a dash as a lone "¿".
    title = title.replace("¿¿", "Ó" if title.replace("¿", "").isupper() else "ó").replace(" ¿ ", " – ")
    return re.sub("(?<=[áéíóúÁÉÍÓÚ])́", "", unicodedata.normalize("NFC", title))


def recase(title, words):
    """An all-capitals title in sentence case; any other title as written.

    `words` is a lexicon(): it restores the accents capitals often drop and keeps
    names and acronyms. Short codes in parentheses and station names keep capitals.
    """
    if not title.isupper():
        return title

    def word(m):
        raw = m[0]
        before = title[:m.start()]
        after = title[m.end():m.end() + 1]
        if (before.endswith("(") and after == ")" and len(raw) <= 4) or (raw == "N" and after == "°"):
            return raw
        if raw in ACRONYMS:
            return raw
        # "D. LEG. N° 728", the labour decree.
        if raw == "LEG" or (raw == "D" and re.match(r"\. ?LEG\b", title[m.end():])):
            return raw.capitalize()
        if _key(raw) in PLACES:
            return PLACES[_key(raw)].capitalize()
        spelling, case = words.get(_key(raw), (raw.lower(), "lower"))
        # A spelling with fewer accents than the title has is somebody's typo.
        if raw.lower() != _key(raw):
            spelling = raw.lower()
        for pattern, accented in ACCENTED:
            spelling = re.sub(pattern, accented, spelling)
        # "ESTACION SAN LORENZO": what follows is the station's name.
        if len(raw) > 2 and raw != "DEL" and re.search(r"\bESTACI[OÓ]N (?:(?!DE\b)[^\W\d_]+ )*$", before):
            return spelling.capitalize()
        if case == "upper":
            return spelling.upper()
        if case == "title":
            return spelling.capitalize()
        return spelling

    out = LETTERS.sub(word, title)
    return out[:1].upper() + out[1:]


def fold_same(flat):
    """fold() of whitespace-collapsed text, one character per character, so offsets carry back."""
    out = []
    for c in flat:
        base = "".join(d for d in unicodedata.normalize("NFKD", c) if not unicodedata.combining(d)) or c
        out.append(base.lower()[0])
    return "".join(out)


WORD = re.compile(r"\b((?:astro|geo|bio)?fisic[oa]s?)\b")
BEFORE = re.compile(
    r"(terapia|terapeut|tecnolog|medicina|medico|educacion|cultura|actividad|seguridad|saneamiento|"
    r"inventario|acondicionamiento|esfuerzo|archivo|document|formato|medio|espacio|avance|estado|"
    r"condicion|aptitud|rehabilit|entrenamiento|preparacion|salud|bienestar|integridad|fisioterap|"
    r"ejecucion|meta|infraestructura|soporte|expediente|copia|via|forma|persona|deporte|recurso|"
    r"agente|riesgo|carga|ambiente|entorno|acceso|control|verificacion|mesa|planilla|disfuncion|funcionalidad|ubicacion|equipo|geoquimic|instrumentacion)[a-z]* (de |del |en |y |o )?"
    r"(la |el |los |las )?$")
AFTER = re.compile(r"^(-| )?(legal|quimic|de bien|y (rehabilit|deport|mental|virtual|digital|electronic|logic)|"
                   r"o (virtual|digital)|y/o (virtual|digital))")


def _label(t, m):
    """The career a physics-family word match in folded text t names, or None."""
    before, after = t[max(0, m.start() - 40):m.start()], t[m.end():m.end() + 20]
    word = m.group(1)
    if word in ("fisica", "fisico", "fisicos", "fisicas") and re.match(r" medic", after):
        return "Física médica"
    if BEFORE.search(before) or AFTER.search(after):
        return None
    if word.startswith("geo"):
        return "Geofísica"
    if word.startswith("astro"):
        return "Astrofísica"
    if word.startswith("bio"):
        return "Biofísica"
    if re.search(r"ingenier[oa]a? $|ingenieria (en )?$|\bing\. ?$", before):
        return "Ingeniería física"
    return "Física"


CUE = re.compile(r"\b(carrera|bachiller|egresad|titulad|licenciad|profesional|estudiante|ciclo|formacion|grado|"
                 r"docente|profesor|ensenanza|especialidad|ingenier|ing\.)")
TEACH = re.compile(r"docente|profesor|ensenanza")
SUBJECT = re.compile(r"\b(asignaturas?|cursos?|materias?|nivelacion)\b")
SENTENCE = re.compile(r"(?<!\bing)[.;!?] ")


def _career(t, m, reach=60):
    """_label() when a degree cue precedes the match in its sentence, else None.

    A subject word after the cue ("estudiantes en las asignaturas de química,
    física") names what the job tutors, not a degree, unless the cue is a
    teaching post: a docente of physics courses is a physics hire.
    """
    before = SENTENCE.split(t[max(0, m.start() - reach):m.start()])[-1]
    cues = list(CUE.finditer(before))
    if not cues:
        return None
    last = cues[-1]
    if not TEACH.match(last.group(1)) and SUBJECT.search(before, last.end()):
        return None
    return _label(t, m)


def physics(text):
    """The physics-family careers a degree text accepts, as labels; empty when none."""
    t = fold(text)
    return sorted({lab for m in WORD.finditer(t) if (lab := _label(t, m))})


def career_physics(text):
    """physics() for free text with no degree section, such as a job ad.

    Outside a degree passage most "física" words are archivo físico, modelo
    lógico y físico or condición física, so a word counts only when a degree
    cue (carrera, bachiller, docente, ingeniero...) comes before it in the
    same sentence.
    """
    t = fold(text)
    return sorted({lab for m in WORD.finditer(t) if (lab := _career(t, m))})


ANCHOR = re.compile(r"formacion academica|requisitos academicos|especialidad(es)?( y nivel de estudios?)?:?|"
                    r"grado academico|nivel educativo|carreras? profesional(es)?|profesion:")


def degree_text(text, size=500):
    """The degree passages of a bases PDF: size characters after each anchor heading.

    The rest of a bases document is boilerplate that names "salud física" or
    "archivo físico"; reading only these passages keeps it out of physics().
    A document with no anchor is returned whole.
    """
    flat = re.sub(r"\s+", " ", text or "")
    folded = fold_same(flat)
    spans = [(m.start(), m.start() + size) for m in ANCHOR.finditer(folded)]
    if not spans:
        return flat
    merged = [list(spans[0])]
    for a, b in spans[1:]:
        if a <= merged[-1][1]:
            merged[-1][1] = b
        else:
            merged.append([a, b])
    return " … ".join(flat[a:b] for a, b in merged)


CONTACT = re.compile(r"[\w.+-]+@[\w-]+(\.[\w-]+)+|(\+51[ -]?)?\b9\d{2}[ -]?\d{3}[ -]?\d{3}\b|"
                     r"(\+51[ -]?|\(0?1\)[ -]?)\d{3}[ -]?\d{4}\b|\b\d{3}-\d{4}\b(?!-)")


def excerpt(text, size=400, career=False):
    """The degree passage around the first physics-family word, trimmed to size.

    With career=True the word is the first one career_physics() accepts.
    Emails and phone numbers are cut first: bases and job ads name staff
    contacts, and the archive stores none.
    """
    flat = re.sub(r"\s+", " ", CONTACT.sub("", text or "")).strip()
    folded = fold_same(flat)
    accept = _career if career else _label
    for m in WORD.finditer(folded):
        if accept(folded, m):
            start = max(0, m.start() - size // 2)
            return flat[start:start + size].strip()
    return flat[:size]


SKILLS = {
    "Python": r"\bpython\b|\bphyton\b",
    "R": r"\bR\b(?= ?(studio|,|y |o |\)|/))|\brstudio\b",
    "MATLAB": r"\bmatlab\b",
    "Fortran": r"\bfortran\b",
    "C/C++": r"\bc\+\+|\blenguaje c\b",
    "Julia": r"\bjulia\b",
    "SQL": r"\bsql\b",
    "Linux": r"\blinux\b|\bunix\b",
    "LaTeX": r"\blatex\b",
    "Excel": r"\bexcel\b|hojas? de calculo",
    "Power BI": r"\bpower ?bi\b",
    "SIG": r"\bsig\b|\bgis\b|arcgis|qgis|sistemas? de informacion geografica",
    "Teledetección": r"teledeteccion|percepcion remota|sensores remotos|imagenes satelitales",
    "Aprendizaje automático": r"machine learning|aprendizaje automatico|inteligencia artificial|deep learning",
    "Estadística": r"\bestadistic",
    "Modelamiento numérico": r"modelamiento numerico|modelacion numerica|modelos numericos|simulacion numerica",
    "Meteorología": r"meteorolog",
    "Climatología": r"climatolog|cambio climatico",
    "Hidrología": r"hidrolog",
    "Oceanografía": r"oceanograf",
    "Sismología": r"sismolog|sismic",
    "Vulcanología": r"vulcanolog",
    "Glaciología": r"glaciolog|glaciar",
    "Geomagnetismo": r"geomagnet",
    "Física espacial": r"ionosfer|clima espacial|fisica espacial|astronomi",
    "Protección radiológica": r"proteccion radiologica|seguridad radiologica|radioproteccion",
    "Dosimetría": r"dosimetr",
    "Radioterapia": r"radioterapia|braquiterapia",
    "Física nuclear": r"nuclear|reactor",
    "Metrología": r"metrolog|calibracion",
    "Electrónica": r"ingenieria electronica|electronica (analogica|digital|de potencia)|instrumentacion|"
                   r"circuitos electronicos|microcontrolador|\bfpga\b|arduino",
    "Óptica": r"\boptic[ao]|\blaser",
    "Actuaría": r"actuari",
    "Riesgos": r"riesgo de mercado|riesgo de credito|riesgos financieros|gestion de riesgos|riesgo de liquidez",
    "Docencia": r"experiencia (en |como )?docen|docencia universitaria|dictado de clases|docente universitario",
    "Inglés": r"\bingles\b",
}
SKILL_RE = {k: re.compile(v) for k, v in SKILLS.items()}


def skills(text):
    t = fold(text)
    t_case = re.sub(r"\s+", " ", text or "")
    found = []
    for name, rx in SKILL_RE.items():
        hay = t_case if name == "R" else t
        if rx.search(hay):
            found.append(name)
    return found


PAY = re.compile(r"(remuneracion|subvencion|contraprestacion|retribucion|honorario).{0,80}?"
                 r"s/\.? ?(\d{1,2}[,. ]?\d{3}(?:[.,]\d{2})?)")


def pay(text):
    """The monthly pay in soles a bases text names first, or None."""
    m = PAY.search(fold(text))
    if not m:
        return None
    digits = re.sub(r"[.,]\d{2}$", "", m[2]).replace(",", "").replace(".", "").replace(" ", "")
    return float(digits) if 500 <= int(digits) <= 50000 else None


# Public-sector selections run these stages in this order (SERVIR rules), so a
# stage's place in the bases text says nothing about its place in the process.
STAGES = [
    ("Evaluación curricular", r"evaluacion (curricular|de (la )?hoja de vida)"),
    ("Evaluación de conocimientos",
     r"evaluacion (de conocimientos|tecnica|escrita)|(examen|prueba) (de conocimientos|escrit[ao]|tecnic[ao])"),
    ("Evaluación psicológica", r"evaluacion (psicologica|psicotecnica)|prueba psicotecnica"),
    ("Entrevista personal", r"entrevista"),
]
STAGE_RE = [(name, re.compile(rx)) for name, rx in STAGES]
DATE = re.compile(r"\b(\d{1,2})[/.-](\d{1,2})[/.-](20\d\d)\b")


def _schedule(text):
    """The folded text from the "cronograma" heading on, where the bases list the stages and their dates."""
    t = fold(text)
    i = t.find("cronograma")
    return t[i:i + 6000] if i >= 0 else ""


def stages(text):
    """The selection stages the schedule names, in process order, each with the weight the score table gives it."""
    t, sched = fold(text), _schedule(text)
    out = []
    for name, rx in STAGE_RE:
        w = re.search(f"(?:{rx.pattern})[^%]{{0,40}}?\\b(\\d{{1,3}}) ?%", t)
        if rx.search(sched) or w:
            weight = int(w[w.lastindex]) if w else 0
            out.append({"name": name, "weight": weight if 0 < weight <= 100 else None})
    return out


def days(text):
    """Days from the first to the last date of the schedule: publication to final result. None outside 3..150."""
    found = []
    for m in DATE.finditer(_schedule(text)):
        try:
            found.append(datetime.date(int(m[3]), int(m[2]), int(m[1])))
        except ValueError:
            pass
    if len(found) < 2:
        return None
    n = (max(found) - min(found)).days
    return n if 3 <= n <= 150 else None


ITEM_MARK = r"(?:[a-zA-Z]\)|\d{1,2}[.)]|[•●▪■◦\-–])"
# A list item that is a rule about the process, a letterhead or a page footer, not a duty or a skill.
ITEM_NOISE = re.compile(r"acredit|declaraci[oó]n jurada|no requiere|sustent|ficha de postulaci|otras funciones"
                        r"|postulante|siguiente etapa|etapas? del proceso|anexo|decenio|año de la |año del |___|¿"
                        r"|no aplica|candidat|tiene por objeto|requeridos para el puesto|cursos y/o|[(,]$|\s[yoe]$",
                        re.I)
DUTIES_HEAD = (r"(?:principales\s+)?funciones\s+(?:del\s+puesto|a\s+desarrollar|del\s+practicante|espec[ií]ficas)"
               r"|actividades\s+a\s+(?:desarrollar|realizar)")
DUTIES_STOP = (r"condiciones\s+(?:esenciales|del\s+contrato)|requisitos|perfil\s+del\s+puesto|lugar\s+de\s+prestaci"
               r"|funciones\s+asignadas|otras\s+funciones")
KNOW_HEAD = r"conocimientos\s+(?:t[eé]cnicos|para\s+el\s+puesto(?:\s+y/o\s+cargo)?|requeridos)"
KNOW_STOP = (r"cursos|programas?\s+de\s+especializaci|experiencia|competencias|habilidades|ofim[aá]tica|idiomas"
             r"|requisitos|nivel\s+de\s+dominio|no\s+requieren")


def _items(text, head, stop, most=6):
    """The list under the first heading that has one: the duties or the knowledge a post asks for."""
    for m in re.finditer(head, text or "", re.I):
        rest = text[m.end():m.end() + 3000]
        end = re.search(stop, rest, re.I)
        block = rest[:end.start()] if end else rest[:1500]
        parts = re.split(rf"\n\s*(?={ITEM_MARK}\s|[\"“])|[•●▪■]|(?<=\.)\s+(?=Conocimiento)", "\n" + block)
        out = []
        for p in parts:
            p = re.sub(rf"^\s*{ITEM_MARK}\s+", "", p)
            p = " ".join(p.split()).strip(" .;:,-")
            if 12 <= len(p) <= 260 and p[0].isalpha() and not ITEM_NOISE.search(p):
                out.append(p[0].upper() + p[1:])
        if out:
            return out[:most]
    return []


def process(text):
    """What a bases text says about the post beyond its degree: duties, knowledge, stages and schedule length."""
    return {
        "duties": _items(text, DUTIES_HEAD, DUTIES_STOP),
        "knowledge": _items(text, KNOW_HEAD, KNOW_STOP),
        "stages": stages(text),
        "days": days(text),
    }


def vacancies(text):
    """The count a title gives as "DOCE (12) PRACTICANTES" or "UN (01) ANALISTA"; None without one."""
    m = re.search(r"\((\d{1,3})\)", text or "")
    return int(m[1]) if m else None


def iso(date):
    """dd/mm/yyyy or dd-mm-yyyy to yyyy-mm-dd; anything else to ""."""
    m = re.match(r"\s*(\d{1,2})[/-](\d{1,2})[/-](\d{4})", date or "")
    return f"{m[3]}-{int(m[2]):02d}-{int(m[1]):02d}" if m else ""


MONTHS = {m: i + 1 for i, m in enumerate(
    "enero febrero marzo abril mayo junio julio agosto setiembre octubre noviembre diciembre".split())}
MONTHS["septiembre"] = 9


def iso_es(text):
    """"19 de junio de 2025" to 2025-06-19; anything else to ""."""
    m = re.search(r"(\d{1,2}) de ([a-z]+) de? ?(\d{4})", fold(text))
    if not m or m[2] not in MONTHS:
        return ""
    return f"{m[3]}-{MONTHS[m[2]]:02d}-{int(m[1]):02d}"


WITHDRAWN = "retirado"


def write(path, records, drop=()):
    """Write records to path, keeping every record the file already held.

    A posting the source no longer lists still records who hired and what
    they asked for, so it stays, marked WITHDRAWN: it takes no applicants.
    Only ids in drop leave the file, such as an ad that no longer passes the
    physics test.
    """
    new = {r["id"] for r in records}
    old = json.load(open(path, encoding="utf-8")) if os.path.exists(path) else []
    gone = [r | {"state": WITHDRAWN} for r in old if r["id"] not in new and r["id"] not in drop]
    records = sorted([*records, *gone], key=lambda r: (r.get("published") or "", r["id"]), reverse=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(records, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"{path}: {len(records)} postings, {sum(1 for r in records if r['physics'])} accept physics")

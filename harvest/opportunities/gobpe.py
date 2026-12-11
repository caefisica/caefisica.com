"""Write gobpe-<slug>.json: the job postings a gob.pe institution publishes.

Usage: uvx --with pypdf python -I gobpe.py SLUG EMPLOYER   (e.g. ipen IPEN)

Institutions without their own job portal publish each process on gob.pe as an
"informes y publicaciones" page: a title such as "Convocatoria CPMTC N°
011-2025-IPEN - Analista de Laboratorio de Física de Reactores", a date
("19 de junio de 2025") and a set of PDFs on cdn.www.gob.pe. The institution's
publication search is read for a few terms, page by page, until a page brings
no new publication.

One page can bundle several positions. Each position is one record: a PDF
named "perfil" when the page has any, otherwise each PDF named "bases" or
"tdr". The rest (aviso, cronograma, resultados, anexos) carry no degree. A
page with neither gives one record read from all its PDFs.
"""

import html
import os
import re
import sys
import unicodedata
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

SITE = "https://www.gob.pe"
TERMS = ["concurso público", "convocatoria", "prácticas", "CAS"]
JOB = re.compile(r"concurso|convocatoria|practica|\bcas\b|cpm|seleccion|proceso")
NOT_JOB = re.compile(r"^resultado|^comunicado|^fe de erratas|^acta|tupa|normativ|dispositivos|"
                     r"oiea|iaea|conferencia|taller|reunion|curso|simposio|webinar")
PDF = re.compile(r"https://cdn\.www\.gob\.pe/uploads/document/file/\d+/(\d+-)?([^\"?/]+?\.pdf)", re.I)
PROFILE = re.compile(r"perfil")
BASES = re.compile(r"bases|tdr|terminos-de-referencia|requisitos")
SKIP = re.compile(r"resultado|cronograma|aviso|comunicado|erratas|acta|formato|declaracion|ficha|preview")
KIND = [
    (r"pre-?profesional|preprofesional", "Prácticas preprofesionales"),
    (r"practica|practicante|cppp|cpp\b", "Prácticas profesionales"),
    (r"\bcas\b|1057", "CAS"),
    (r"728|cpm|plazo", "Plazo fijo (728)"),
    (r"276", "Carrera (276)"),
]


def search(slug):
    """Each publication page id, path and title the institution's search returns."""
    found = {}
    for term in TERMS:
        for sheet in range(1, 60):
            q = urllib.parse.urlencode({"filter[terms]": term, "filter[per_page]": 100, "sheet": sheet})
            page = common.fetch(f"{SITE}/institucion/{slug}/informes-publicaciones?{q}", refresh=True).decode()
            new = 0
            for path, pid, title in re.findall(
                    rf'<a [^>]*card__mock[^>]*href="(/institucion/{slug}/informes-publicaciones/(\d+)-[^"]+)">'
                    r"(.*?)</a>", page):
                title = " ".join(html.unescape(title).split())
                if pid not in found:
                    found[pid] = (path, title)
                    new += 1
            if not new:
                break
    return {pid: v for pid, v in found.items()
            if JOB.search(common.fold(v[1])) and not NOT_JOB.search(common.fold(v[1]))}


def pdfs(page):
    seen, out = set(), []
    for m in PDF.finditer(page):
        name = m[2].lower()
        if name not in seen and not name.startswith("preview_"):
            seen.add(name)
            out.append((m[0], name))
    return out


def positions(files):
    profiles = [f for f in files if PROFILE.search(f[1])]
    if profiles:
        return [[f] for f in profiles]
    bases = [f for f in files if BASES.search(f[1]) and not SKIP.search(f[1])]
    if bases:
        return [[f] for f in bases]
    rest = [f for f in files if not SKIP.search(f[1])]
    return [rest] if rest else []


def label(name):
    """A position's name from its PDF file name, or "" when the file name holds
    only codes, so the publication's title names the record.

    gob.pe may percent-encode the name; uploaders add an ordinal, "tdr",
    revision marks ("r r", "[r]", "actualizado") or a copy number "(2)".
    """
    stem = unicodedata.normalize("NFC", urllib.parse.unquote(name))
    stem = re.sub(r"\.pdf$", "", stem, flags=re.I)
    stem = re.sub(r"^(anexo-[a-z0-9]+-)?(perfil(-del?)?(-puesto)?|bases|tdr)-?", "", stem)
    stem = re.sub(r"\[r\]|\(\d\)|[-_]", " ", stem)
    stem = " ".join(re.sub(r"\bactualizado\b", " ", stem).split())
    stem = re.sub(r"^(cap )?\d{1,3}[. ] *", "", stem)
    stem = re.sub(r"^(bases?|tdr)\b *", "", stem)
    stem = re.sub(r"( \d)*( r)+( \d| r)*$", "", stem)
    words = set(re.findall(r"[^\W\d_]{5,}", stem)) - {"convocatoria", "anexo"}
    return stem.capitalize() if words else ""


def kind(text):
    t = common.fold(text)
    return next((k for rx, k in KIND if re.search(rx, t)), "Otro")


def records(slug, employer, pid, path, title):
    page = common.fetch(SITE + path).decode()
    published = common.iso_es(re.sub(r"<[^>]+>", " ", page[page.find("<h1"):][:3000]))
    out = []
    for group in positions(pdfs(page)):
        text = "\n".join(common.pdf_text(url) for url, _ in group)
        degrees = common.degree_text(text)
        fields = common.physics(degrees)
        name = label(group[0][1]) if len(group) == 1 else ""
        out.append({
            "id": f"gobpe-{slug}-{pid}-{len(out)}",
            "source": f"gobpe-{slug}",
            "employer": employer,
            "kind": kind(title + " " + name),
            "number": title,
            "title": name or title,
            "published": published,
            "closes": "",
            "place": "",
            "unit": "",
            "degrees": common.excerpt(degrees) if fields else "",
            "physics": bool(fields),
            "fields": fields,
            "skills": common.skills(text) if fields else [],
            "stipend": common.pay(text),
            "vacancies": common.vacancies(text[:3000]),
            "state": "",
            "url": group[0][0] if len(group) == 1 else SITE + path,
            **(common.process(text) if fields else {}),
        })
    return out


def main():
    slug, employer = sys.argv[1], sys.argv[2]
    found = search(slug)
    print(f"{slug}: {len(found)} publications", flush=True)
    out = []
    for pid, (path, title) in found.items():
        out += records(slug, employer, pid, path, title)
    common.write(os.path.join(os.path.dirname(os.path.abspath(__file__)), f"gobpe-{slug}.json"), out)


if __name__ == "__main__":
    main()

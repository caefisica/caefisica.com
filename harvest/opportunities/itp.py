"""Write itp.json: every posting of the Instituto Tecnológico de la Producción since 2015.

Usage: uvx --with pypdf python -I itp.py

The ITP portal serves the current years on /postulacion/?anio=YEAR and the earlier
ones on two archive pages, one for CAS and one for prácticas. Every page uses
one table: number, title, then a cell with the bases and profile PDFs. The
listing gives no date, so the published date is the first date in the bases
that falls in the posting's year (the cronograma opens with the approval), or
the year alone.
"""

import html
import os
import re
import sys
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

SITE = "https://convocatorias.itp.gob.pe"
PAGES = [
    ("/postulacion/?anio=2025", "CAS"),
    ("/postulacion/?anio=2026", "CAS"),
    ("/postulacion/Home/ConcluidasCasITP", "CAS"),
    ("/postulacion/Home/ConcluidasPracticasITP", "Prácticas"),
    ("/postulacion/Home/PortalPostulacionesPracticantes", "Prácticas"),
]
CELL = re.compile(r"<td[^>]*>(.*?)</td>", re.S)
FILE = re.compile(r'href="(/postulacion/HistItp/Descargar\w+\?pFileName=([^"]+))"')


def rows(path):
    page = common.fetch(SITE + path, refresh=True).decode("utf-8", "replace")
    for row in page.split("<tr")[1:]:
        cells = CELL.findall(row)
        if len(cells) < 3:
            continue
        files = FILE.findall(cells[2])
        if files:
            yield " ".join(html.unescape(re.sub(r"<[^>]+>", " ", cells[0])).split()), \
                " ".join(html.unescape(re.sub(r"<[^>]+>", " ", cells[1])).split()), files


def kind(group, title):
    if group == "CAS":
        return "CAS"
    t = common.fold(title)
    if "preprofesional" in t or "pre profesional" in t or "pre-profesional" in t:
        return "Prácticas preprofesionales"
    return "Prácticas profesionales" if "profesional" in t else "Prácticas"


def first_date(text, year):
    for m in re.finditer(r"\b(\d{1,2})[/.-](\d{1,2})[/.-](20\d\d)\b", text):
        if m[3] == year and 1 <= int(m[2]) <= 12 and 1 <= int(m[1]) <= 31:
            return f"{m[3]}-{int(m[2]):02d}-{int(m[1]):02d}"
    return year


def record(group, number, title, files):
    name = urllib.parse.unquote(files[0][1])
    year = (re.search(r"/(20\d\d)/", name) or re.search(r"(20\d\d)", name))[1]
    profile = [f for f in files if "PERFIL" in f[1].upper()]
    urls = [SITE + f[0] for f in profile + [f for f in files if f not in profile]]
    text = "\n".join(common.pdf_text(u) for u in urls)
    degrees = common.degree_text(text)
    fields = common.physics(degrees)
    return {
        "id": "itp-" + re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-"),
        "source": "itp",
        "employer": "ITP",
        "kind": kind(group, title),
        "number": f"{group} {number}-{year}",
        "title": title,
        "published": first_date(text, year),
        "closes": "",
        "place": "",
        "unit": "",
        "degrees": common.excerpt(degrees) if fields else "",
        "physics": bool(fields),
        "fields": fields,
        "skills": common.skills(text) if fields else [],
        "stipend": common.pay(text),
        "vacancies": common.vacancies(title),
        "state": "",
        "url": urls[0],
        **(common.process(text) if fields else {}),
    }


def main():
    out = {}
    for path, group in PAGES:
        for number, title, files in rows(path):
            r = record(group, number, title, files)
            out[r["id"]] = r
        print(path, len(out), flush=True)
    common.write(os.path.join(os.path.dirname(os.path.abspath(__file__)), "itp.json"), list(out.values()))


if __name__ == "__main__":
    main()

"""Write senamhi.json: every posting SENAMHI lists, 2015 to this year.

Usage: uvx --with pypdf python -I senamhi.py

The convocatorias page posts a year and a type to one PHP listing and gets
back a table: code, title, place, published and closing dates, and a link to
the bases PDF. A title names the position, not the degree, so the degree is
read from the bases PDF, from its "requisitos académicos" passages only
(common.degree_text). The listing goes back to 2015; one bases PDF per posting
makes a full run take about forty minutes, and a rerun reads the cache.
"""

import datetime
import html
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

BASE = "https://www.senamhi.gob.pe/"
LIST = BASE + "include/_convocatorias_lista_varias_bases.php"
FORM = {"Content-Type": "application/x-www-form-urlencoded"}
TYPES = {
    "cas": "CAS",
    "pra": "Prácticas",
    "728": "Plazo fijo (728)",
    "276": "Carrera (276)",
    "snp": "Servicios no personales",
}
FIRST = 2015
CELL = re.compile(r"<td[^>]*>(.*?)(?=<td|</tr|<tr|$)", re.S)
BASES = re.compile(r'href="(include/convocatorias_ver\.php\?ide_convo=(\d+))"')


def clean(cell):
    return " ".join(html.unescape(re.sub(r"<[^>]+>", " ", cell)).split())


def kind(code, title):
    if code != "pra":
        return TYPES[code]
    t = common.fold(title)
    return "Prácticas preprofesionales" if "preprofesional" in t or "pre profesional" in t or "pre-profesional" in t \
        else "Prácticas profesionales"


def rows(year, code):
    page = common.fetch(LIST, data=f"a={year}&e={code}", headers=FORM, refresh=True).decode("utf-8", "replace")
    body = page[page.find("<tbody"):]
    for chunk in re.split(r"<tr>", body)[1:]:
        cells = [clean(c) for c in CELL.findall(chunk)]
        link = BASES.search(chunk)
        if len(cells) >= 5 and link:
            yield cells, link


def record(year, code, cells, link):
    number, title, place, published, closes = cells[:5]
    url = BASE + link[1]
    text = common.pdf_text(url)
    degrees = common.degree_text(text)
    fields = common.physics(degrees)
    return {
        "id": "senamhi-" + link[2],
        "source": "senamhi",
        "employer": "SENAMHI",
        "kind": kind(code, title),
        "number": f"{TYPES[code]} {number}",
        "title": title,
        "published": common.iso(published) or f"{year}-01-01",
        "closes": common.iso(closes),
        "place": place.title().replace("Dr ", "Dirección zonal ").replace("Sede Central", "Sede central (Lima)"),
        "unit": "",
        "degrees": common.excerpt(degrees) if fields else "",
        "physics": bool(fields),
        "fields": fields,
        "skills": common.skills(text) if fields else [],
        "stipend": common.pay(text),
        "vacancies": common.vacancies(title),
        "state": "",
        "url": url,
        **(common.process(text) if fields else {}),
    }


def main():
    out = []
    for year in range(FIRST, datetime.date.today().year + 1):
        for code in TYPES:
            out += [record(year, code, cells, link) for cells, link in rows(year, code)]
        print(year, len(out), flush=True)
    common.write(os.path.join(os.path.dirname(os.path.abspath(__file__)), "senamhi.json"), out)


if __name__ == "__main__":
    main()

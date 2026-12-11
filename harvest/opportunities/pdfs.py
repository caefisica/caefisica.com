"""Write pdfs.json: postings found one PDF at a time, outside any harvested portal.

Usage: uvx --with pypdf python -I pdfs.py

Universities publish a call as one bases PDF that lists every position. Each
entry names the PDF, a pattern that starts each position and a pattern whose
groups name it. A search that finds another such call adds an entry here.
"""

import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

ENTRIES = [
    {
        "id": "unsa-practicas-001-2026",
        "url": "https://www.unsa.edu.pe/wp-content/uploads/2026/04/BASES-P.pdf",
        "employer": "UNSA",
        "kind": "Prácticas profesionales",
        "number": "Concurso público de prácticas profesionales N.º 001-2026-UNSA/URH",
        "place": "Arequipa",
        "split": r"C[ÓO]DIGO\s+DEPENDENCIA",
        "size": 2500,
        "title": r"CANTIDAD (\d{3}) .+? \d{1,2} MODALIDAD .*?CARRERAS? PROFESIONAL(?:ES)? DE (.+?) (?:CURSO|CONOCIMIENTO|FUNCIONES)",
    },
    {
        "id": "unjfsc-practicas-001-2026",
        "url": "https://unjfsc.edu.pe/download/convocatoria-para-practicas-pre-profesionales-y-profesionales-"
               "proceso-n001-2026-pract-unjfsc/?wpdmdl=24499",
        "employer": "UNJFSC",
        "kind": "Prácticas",
        "number": "Proceso N.º 001-2026-PRACT-UNJFSC",
        "place": "Huacho",
        "split": r"\n\d{1,3} \d{6} (?=(?:PRE)?PROFESIONAL)",
        "size": 300,
        "title": r"^((?:PRE)?PROFESIONAL) (.+?) (?:Máximo|Estudiante|Egresado|Ciclo|Del|De \d|S/)",
    },
]
ROW_PAY = re.compile(r"S/\.? ?(\d{1,2},?\d{3})(?:\.\d\d)?")
DATE = re.compile(r"\b(\d{1,2})[/.-](\d{1,2})[/.-](20\d\d)\b|\b(\d{1,2}) de ([a-z]+) (?:de )?(20\d\d)\b")


def published(text):
    """The earliest date of the call's year, the year most dates name; a stray licence date is older."""
    dates = []
    for m in DATE.finditer(common.fold(text)):
        if m[1]:
            dates.append(f"{m[3]}-{int(m[2]):02d}-{int(m[1]):02d}")
        elif m[5] in common.MONTHS:
            dates.append(f"{m[6]}-{common.MONTHS[m[5]]:02d}-{int(m[4]):02d}")
    if not dates:
        return ""
    years = [d[:4] for d in dates]
    year = max(set(years), key=years.count)
    return min(d for d in dates if d.startswith(year))


def process(text, part):
    # One PDF lists several posts: the duties belong to the post's part, the
    # schedule and stages to the whole call.
    whole, own = common.process(text), common.process(part)
    return {**whole, "duties": own["duties"], "knowledge": own["knowledge"]}


def records(e):
    text = common.pdf_text(e["url"])
    parts = re.split(e["split"], text)[1:]
    date = published(text)
    out = []
    for n, part in enumerate(parts, 1):
        body = " ".join(part.split())[:e["size"]]
        m = re.search(e["title"], body)
        title = " · ".join(g[0] + g[1:].lower() if g.isupper() else g for g in m.groups()) if m else f"Plaza {n}"
        own = ROW_PAY.search(body)
        degrees = common.degree_text(body)
        fields = common.physics(degrees)
        out.append({
            "id": f"{e['id']}-{n}",
            "source": "pdfs",
            "employer": e["employer"],
            "kind": e["kind"],
            "number": e["number"],
            "title": title,
            "published": date,
            "closes": "",
            "place": e["place"],
            "unit": "",
            "degrees": common.excerpt(degrees) if fields else "",
            "physics": bool(fields),
            "fields": fields,
            "skills": common.skills(body) if fields else [],
            "stipend": float(own[1].replace(",", "")) if own else common.pay(text),
            "vacancies": None,
            "state": "",
            "url": e["url"],
            **(process(text, part) if fields else {}),
        })
    return out


def main():
    out = [r for e in ENTRIES for r in records(e)]
    common.write(os.path.join(os.path.dirname(os.path.abspath(__file__)), "pdfs.json"), out)


if __name__ == "__main__":
    main()

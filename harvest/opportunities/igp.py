"""Write igp.json: every posting of the Instituto Geofísico del Perú since 2021.

Usage: uvx --with pypdf python -I igp.py

The convocatorias page reads one API that returns all postings at once, each
with its degree text (formacionAcademica), stipend, seat and bases PDF. The
physics test reads the degree text only: a description names the hiring
office, and "Dirección de Instrumentación Geofísica" is not a degree. The
bases PDF of a posting that accepts physics is read for the skills it asks.
The API's publicador and postulantes fields name staff and applicants and are
never read.
"""

import os
import sys
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

API = "https://www.igp.gob.pe/api/convocatorias/v1/convocatorias"
DOCS = "https://www.igp.gob.pe/convocatorias"
KINDS = {
    "CAS": "CAS",
    "728": "Plazo fijo (728)",
    "Profesionales": "Prácticas profesionales",
    "Preprofesionales": "Prácticas preprofesionales",
    "Tesistas": "Tesista",
    "Voluntariado": "Voluntariado",
    "JefeInstitucional": "Jefatura institucional",
}


def record(x):
    degrees = (x.get("formacionAcademica") or "").strip()
    fields = common.physics(degrees)
    path = x.get("pdfViewer") or ""
    url = DOCS + urllib.parse.quote(path) if path.endswith(".pdf") else DOCS + "/"
    title = " ".join((x.get("descripcion") or x.get("nombre") or "").split())
    text = common.pdf_text(url) if fields and path else ""
    return {
        "id": "igp-" + x["_id"],
        "source": "igp",
        "employer": "IGP",
        "kind": KINDS.get(x.get("tipoContrato"), x.get("tipoContrato") or ""),
        "number": x.get("nombre") or "",
        "title": title,
        "published": common.iso(x.get("fechaInicioConvocatoria")) or common.iso(x.get("fechaRegistro")),
        "closes": common.iso(x.get("fechaFinConvocatoria")),
        "place": x.get("sede") or "",
        "unit": x.get("dependencia") or "",
        "degrees": common.excerpt(degrees),
        "physics": bool(fields),
        "fields": fields,
        "skills": common.skills(degrees + "\n" + text),
        "stipend": float(x["subvencion"]) if str(x.get("subvencion") or "").replace(".", "").isdigit() else None,
        "vacancies": common.vacancies(title),
        "state": x.get("estadoConvocatoria") or "",
        "url": url,
        **(common.process(text) if fields else {}),
    }


def main():
    items = common.fetch_json(API, refresh=True)["convocatoria"]
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "igp.json")
    common.write(out, [record(x) for x in items])


if __name__ == "__main__":
    main()

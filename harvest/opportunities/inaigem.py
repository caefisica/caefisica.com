"""Write inaigem.json: every CAS and prácticas call on the INAIGEM portal (2024 on).

Usage: uvx --with pypdf python -I inaigem.py

The portal convocatorias.inaigem.gob.pe is an Angular app over a JSON API.
/convocatoria/tipo/{group}/{from}/{to} lists a group: 1 is CAS, 2 is
prácticas, 3 and 4 are goods and services purchases, which are not jobs.
/detalleconvocatoria/{id}/detalles lists a call's documents, and
/api/files/view/{urldocumento} serves each one. The records name the staff
member who published them (correo, username); those fields are never read.
"""

import datetime
import os
import re
import sys
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

API = "https://api-convocatorias.inaigem.gob.pe/inaigem-api-convocatorias"
GROUPS = (1, 2)
STATE = {1: "En proceso", 2: "En evaluación", 3: "Finalizado", 4: "Suspendido"}


def calls(group):
    return common.fetch_json(f"{API}/convocatoria/tipo/{group}/0/1000", refresh=True)["content"]


def bases(call_id):
    docs = common.fetch_json(f"{API}/detalleconvocatoria/{call_id}/detalles", refresh=True)
    named = [d for d in docs if "bases" in common.fold(d.get("nombredocumento"))]
    return [f"{API}/api/files/view/{urllib.parse.quote(d['urldocumento'])}"
            for d in named or docs[:1] if d.get("urldocumento")]


def kind(tipo):
    t = common.fold(tipo)
    if "pre-profesional" in t or "preprofesional" in t:
        return "Prácticas preprofesionales"
    return "Prácticas profesionales" if "practica" in t else "CAS"


def record(c):
    urls = bases(c["id"])
    text = "\n".join(common.pdf_text(u) for u in urls)
    degrees = common.degree_text(text)
    fields = common.physics(degrees)
    title = " ".join((c.get("cargo") or c["nombre"]).split())
    number = re.sub(r"^CONVOCATORIA (DE )?", "", " ".join(c["nombre"].split()), flags=re.I)
    return {
        "id": f"inaigem-{c['id']}",
        "source": "inaigem",
        "employer": "INAIGEM",
        "kind": kind(c["tipoconvocatoria"]["tipo"]),
        "number": number,
        "title": title,
        "published": datetime.datetime.fromtimestamp(c["createdAt"] / 1000, datetime.UTC).date().isoformat(),
        "closes": "",
        "place": "Huaraz",
        "unit": "",
        "degrees": common.excerpt(degrees) if fields else "",
        "physics": bool(fields),
        "fields": fields,
        "skills": common.skills(text) if fields else [],
        "stipend": common.pay(text),
        "vacancies": None,
        "state": STATE.get(c.get("estado"), ""),
        "url": urls[0] if urls else "https://convocatorias.inaigem.gob.pe/",
        **(common.process(text) if fields else {}),
    }


def main():
    out = [record(c) for g in GROUPS for c in calls(g)]
    common.write(os.path.join(os.path.dirname(os.path.abspath(__file__)), "inaigem.json"), out)


if __name__ == "__main__":
    main()

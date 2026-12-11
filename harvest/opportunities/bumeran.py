"""Write bumeran.json: the Bumeran Perú job ads that accept a physics degree.

Usage: python3 -I bumeran.py

Bumeran's API answers only a request that looks like its own page: the
x-site-id and Referer headers and an x-pre-session-token, a fresh uuid4 per
run that is never stored. Without the Referer the edge answers 403.

The ad sitemap lists every live ad, about 36,000. The slugs that name a role
a physicist could take (practicante, datos, riesgos, laboratorio, docente...)
are read through the ad detail API, which still serves an expired ad, and the
search API adds the ads whose title names physics. Bumeran ads are kept only
when the description accepts physics by common.career_physics(): the keyword
sample makes any other count meaningless. The sitemap shows only the live
window, so each run merges into the previous bumeran.json and the archive grows
run by run. The ads already kept are read again from the cache, so a stricter
rule drops them too.
"""

import html
import json
import os
import re
import sys
import urllib.error
import uuid

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common  # noqa: E402

SITE = "https://www.bumeran.com.pe"
SITEMAP = SITE + "/sitemap_avisos_bum.xml"
DETAIL = SITE + "/api/candidates/fichaAvisoNormalizada/{}"
SEARCH = SITE + "/api/avisos/searchV2?pageSize=100&page={}&sort=RECIENTES"
QUERIES = ["fisica", "fisico", "geofisica", "fisica medica", "actuarial", "astronomia"]
ROLE = re.compile(r"practicante|pasante|trainee|actuari|riesgo|datos|data|cientific|scien|modelo|modelamiento|"
                  r"investig|laborator|docente|profesor|fisic|geofis|meteorolog|clima|radiolog|dosimetr|nuclear|"
                  r"optic|metrolog|calibracion|estadist|quant|machine|instrumentacion|sismic|geolog|energia|solar")
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "bumeran.json")


def headers():
    return {"x-site-id": "BMPE", "x-pre-session-token": str(uuid.uuid4()),
            "Referer": SITE + "/empleos.html", "content-type": "application/json", "accept": "application/json"}


def sitemap_ids():
    xml = common.fetch(SITEMAP, refresh=True).decode()
    return [int(m[2]) for m in re.finditer(r"/empleos/([a-z0-9-]+?)-(\d+)\.html", xml) if ROLE.search(m[1])]


def search_ids(head):
    ids = []
    for q in QUERIES:
        body = json.dumps({"filtros": [], "query": q, "internacional": False})
        for page in range(50):
            res = json.loads(common.fetch(SEARCH.format(page), data=body, headers=head, refresh=True))
            ids += [a["id"] for a in res.get("content", [])]
            if (page + 1) * res.get("size", 100) >= res.get("total", 0):
                break
    return ids


def text(markup):
    return " ".join(html.unescape(re.sub(r"<[^>]+>", " ", markup or "")).split())


def record(ad):
    body = text(ad.get("descripcion"))
    fields = common.career_physics(body)
    if not fields:
        return None
    pay = (ad.get("requisitos") or {}).get("salario") or {}
    kind = (ad.get("tipoContratacion") or {}).get("nombre") or ""
    level = (ad.get("nivelLaboral") or {}).get("nombre") or ""
    return {
        "id": f"bumeran-{ad['id']}",
        "source": "bumeran",
        "employer": "Confidencial" if (ad.get("empresa") or {}).get("confidencial")
        else " ".join(((ad.get("empresa") or {}).get("denominacion") or "").split()),
        "kind": "Prácticas" if kind == "Pasantía" or "Pasante" in level else "Privado",
        "number": "",
        "title": ad.get("titulo") or "",
        "published": common.iso(ad.get("fechaPublicacion")),
        "closes": common.iso(ad.get("fechaFinalizacion")),
        "place": (ad.get("localizacion") or {}).get("detalle") or "",
        "unit": ((ad.get("area") or {}).get("nombre") or ""),
        "degrees": common.excerpt(body, career=True),
        "physics": True,
        "fields": fields,
        "skills": common.skills(body),
        "stipend": pay.get("salarioMinimo"),
        "vacancies": ad.get("cantidadVacantes"),
        "state": ad.get("estado") or "",
        "url": SITE + (ad.get("seoFriendlyUrl") or f"/empleos/{ad['id']}.html"),
    }


def main():
    head = headers()
    old = {r["id"]: r for r in json.load(open(OUT))} if os.path.exists(OUT) else {}
    kept = {int(k.removeprefix("bumeran-")) for k in old}
    ids = sorted(set(sitemap_ids()) | set(search_ids(head)) | kept, reverse=True)
    print(f"{len(ids)} ads to read", flush=True)
    drop = set()
    for n, i in enumerate(ids, 1):
        key = f"bumeran-{i}"
        try:
            ad = json.loads(common.fetch(DETAIL.format(i), headers=head, refresh=i in kept)).get("aviso")
        except urllib.error.HTTPError as e:
            if e.code != 404:
                print(f"{i}: {e}", file=sys.stderr)
                continue
            ad = None
        except (OSError, ValueError) as e:
            print(f"{i}: {e}", file=sys.stderr)
            continue
        if not ad:
            if key in old:
                old[key]["state"] = common.WITHDRAWN
        elif r := record(ad):
            old[key] = r
        elif old.pop(key, None):
            drop.add(key)
        if n % 250 == 0:
            print(n, len(old), flush=True)
    common.write(OUT, list(old.values()), drop)


if __name__ == "__main__":
    main()

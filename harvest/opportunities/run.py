"""Harvest every source, then write data/opportunities.json.

Usage: uvx --with pypdf python -I harvest/opportunities/run.py   (bun run harvest)

Each source runs on its own, so one portal that is down or has changed keeps its
previous archive and does not stop the others. harvested.tsv records the last
day each source ran to the end; the site's scheduled check fails when one is
older than a few days. The exit status is 1 when any source failed, after the
build, so the postings that did arrive still reach the site.

SENAMHI, ITP and INAIGEM refuse addresses outside Peru, so the harvest runs on
a machine in Peru (docs/en/oportunidades.md).
"""

import datetime
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
STAMPS = os.path.join(HERE, "harvested.tsv")
OUT = os.path.join(HERE, "..", "..", "data", "opportunities.json")
# A cold run reads every bases PDF once: SENAMHI alone takes about forty minutes.
LIMIT = 3 * 3600

SOURCES = {
    "igp": ["igp.py"],
    "senamhi": ["senamhi.py"],
    "itp": ["itp.py"],
    "inaigem": ["inaigem.py"],
    "bumeran": ["bumeran.py"],
    "pdfs": ["pdfs.py"],
    **{f"gobpe-{slug}": ["gobpe.py", slug, slug.upper()]
       for slug in ("ipen", "inacal", "imarpe", "ingemmet", "inen", "osinergmin")},
}


def stamps():
    if not os.path.exists(STAMPS):
        return {}
    with open(STAMPS, encoding="utf-8") as f:
        return dict(line.split("\t") for line in f.read().splitlines() if line)


def harvest(name, argv):
    print(f"== {name}", flush=True)
    try:
        subprocess.run([sys.executable, "-I", os.path.join(HERE, argv[0]), *argv[1:]], check=True, timeout=LIMIT)
        return True
    except (subprocess.CalledProcessError, subprocess.TimeoutExpired) as e:
        print(f"{name}: {e}", file=sys.stderr, flush=True)
        return False


def main():
    names = sys.argv[1:] or list(SOURCES)
    today = datetime.date.today().isoformat()
    done = stamps()
    failed = []
    for name in names:
        if harvest(name, SOURCES[name]):
            done[name] = today
        else:
            failed.append(name)
    with open(STAMPS, "w", encoding="utf-8") as f:
        f.writelines(f"{k}\t{done[k]}\n" for k in sorted(done))
    subprocess.run([sys.executable, "-I", os.path.join(HERE, "build.py"), os.path.normpath(OUT)], check=True)
    if failed:
        print("failed: " + " ".join(failed), file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()

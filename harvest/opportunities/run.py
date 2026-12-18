"""Harvest every source, then write data/opportunities.json.

Usage: uvx --with pypdf python -I harvest/opportunities/run.py [SOURCE...]
(bun run harvest)

Each source runs on its own, so one portal that is down or has changed keeps its
previous archive and does not stop the others. harvested.tsv records the last
day each source ran to the end; the site's scheduled check fails when one is
older than a few days. The exit status is 1 when any source failed, after the
build, so the postings that did arrive still reach the site.

SENAMHI, ITP and INAIGEM refuse addresses outside Peru, cloud ones in São Paulo
included. Bumeran answers 403 to GitHub's runners. When OPP_PROXY names an HTTP
proxy in Peru, those four go through it and the rest connect directly.
"""

import concurrent.futures
import datetime
import os
import subprocess
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
STAMPS = os.path.join(HERE, "harvested.tsv")
OUT = os.path.join(HERE, "..", "..", "data", "opportunities.json")
# Every source still running at the deadline is killed. GitHub ends a job at six
# hours, and the build, the checks and the cache save need the rest. A cold run
# that misses the deadline resumes from the cached pages the next day.
DEADLINE = time.monotonic() + 5 * 3600
PROXIED = {"senamhi", "itp", "inaigem", "bumeran"}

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


def environment(name):
    env = dict(os.environ)
    proxy = os.environ.get("OPP_PROXY")
    if proxy and name in PROXIED:
        env["HTTP_PROXY"] = env["HTTPS_PROXY"] = proxy
    return env


def harvest(name):
    argv = SOURCES[name]
    cmd = [sys.executable, "-I", "-u", os.path.join(HERE, argv[0]), *argv[1:]]
    with subprocess.Popen(cmd, env=environment(name), stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True) as p:
        # The output loop blocks until the source exits, so the limit is a timer.
        timer = threading.Timer(max(0, DEADLINE - time.monotonic()), p.kill)
        timer.start()
        for line in p.stdout:
            print(f"{name}: {line}", end="", flush=True)
        p.wait()
        expired = timer.finished.is_set()
        timer.cancel()
    if expired:
        print(f"{name}: killed at the deadline", flush=True)
        return False
    if p.returncode:
        print(f"{name}: exit status {p.returncode}", flush=True)
    return p.returncode == 0


def portal(name):
    return "gobpe" if name.startswith("gobpe-") else name


def harvest_portal(names):
    """Sources on one portal run in turn, so the portal sees one request a second."""
    return {name: harvest(name) for name in names}


def main():
    names = sys.argv[1:] or list(SOURCES)
    portals = {}
    for name in names:
        portals.setdefault(portal(name), []).append(name)
    with concurrent.futures.ThreadPoolExecutor(len(portals)) as pool:
        results = {}
        for done in pool.map(harvest_portal, portals.values()):
            results.update(done)
    today = datetime.date.today().isoformat()
    stamped = stamps() | {name: today for name, ok in results.items() if ok}
    with open(STAMPS, "w", encoding="utf-8") as f:
        f.writelines(f"{k}\t{stamped[k]}\n" for k in sorted(stamped))
    subprocess.run([sys.executable, "-I", os.path.join(HERE, "build.py"), os.path.normpath(OUT)], check=True)
    failed = sorted(name for name, ok in results.items() if not ok)
    if failed:
        print("failed: " + " ".join(failed), file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()

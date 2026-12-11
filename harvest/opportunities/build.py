"""Merge the source files into the site's data/opportunities.json.

Usage: python3 -I build.py OUT   (e.g. ~/git/caefisica.com/data/opportunities.json)

Every <source>.json next to this script is read. A posting that accepts physics
keeps its degree excerpt, fields and skills; any other posting keeps only what
the calendar and the employer counts need, so the file stays small.
"""

import glob
import html
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from common import lexicon, recase, repair  # noqa: E402

SLIM = ("id", "source", "employer", "kind", "number", "title", "published", "closes", "place", "stipend",
        "vacancies", "state", "url")


# Sources that recase their titles leave job grades as "Ii" or "v".
GRADE = re.compile(r"(?<![\w.'-])(?:i{1,3}|iv|vi{0,3}|ix)(?![\w'-])", re.I)


def texts(row):
    for v in row.values():
        for x in v if isinstance(v, list) else [v]:
            if isinstance(x, str) and not x.startswith("http"):
                yield x


def records():
    rows = []
    for path in sorted(glob.glob(os.path.join(HERE, "*.json"))):
        with open(path, encoding="utf-8") as f:
            rows += json.load(f)
    words = lexicon(t for r in rows for t in texts(r))
    out = {}
    for r in rows:
        if r.get("title"):
            # Some sources escape their text twice.
            title = recase(repair(html.unescape(r["title"]).strip(" ,")), words)
            r["title"] = GRADE.sub(lambda m: m[0].upper(), title)
        out[r["id"]] = r if r["physics"] else {k: r[k] for k in SLIM if r.get(k) not in (None, "")}
    return sorted(out.values(), key=lambda r: (r.get("published") or "", r["id"]), reverse=True)


def main():
    rows = records()
    with open(sys.argv[1], "w", encoding="utf-8") as f:
        # One field per line keeps each day's pull request diff to the changed calls.
        json.dump(rows, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print(f"{sys.argv[1]}: {len(rows)} postings, {sum(1 for r in rows if r.get('physics'))} accept physics")


if __name__ == "__main__":
    main()

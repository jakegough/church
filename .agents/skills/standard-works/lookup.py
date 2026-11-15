#!/usr/bin/env python3
"""Print verses from ../scriptures-json (the `reference/` editions) as markdown.

Usage: python lookup.py "Daniel 1:8-17" ["Alma 32:21" ...]
       python lookup.py "D&C 88:118" "Moses 1:39" "1 Nephi 3"   (whole chapter)
Set SCRIPTURES_JSON to override the repo location (default: <repo>/../scriptures-json).
"""
import json, os, re, sys

ROOT = os.environ.get("SCRIPTURES_JSON") or os.path.normpath(
    os.path.join(os.path.dirname(__file__), "..", "..", "..", "..", "scriptures-json"))
FILES = ["old-testament", "new-testament", "book-of-mormon", "doctrine-and-covenants", "pearl-of-great-price"]
ALIASES = {"d&c": "Doctrine and Covenants", "dc": "Doctrine and Covenants", "jsh": "Joseph Smith—History",
           "js-h": "Joseph Smith—History", "jsm": "Joseph Smith—Matthew", "js-m": "Joseph Smith—Matthew",
           "aof": "Articles of Faith", "song of solomon": "Solomon's Song"}
_cache = {}
sys.stdout.reconfigure(encoding="utf-8")  # Windows consoles default to cp1252

def load(name):
    if name not in _cache:
        with open(os.path.join(ROOT, "reference", f"{name}-reference.json"), encoding="utf-8") as f:
            _cache[name] = json.load(f)
    return _cache[name]

def fix(s):  # defensive: U+FFFD would mean a bad decode; the data itself uses real em dashes
    return s.replace("�", "—")

def norm(s):  # tolerate dashes / mojibake in Joseph Smith book names
    return re.sub(r"[^a-z0-9&' ]", " ", s.lower()).replace("  ", " ").strip()

def find_book(name):
    name = ALIASES.get(name.lower(), name)
    for f in FILES:
        data = load(f)
        if f == "doctrine-and-covenants":
            if norm(name) in ("doctrine and covenants", "d&c"):
                return f, "D&C", data
            continue
        for k in data:
            if k not in ("last_modified", "version") and norm(k) == norm(name):
                return f, k, data[k]
    sys.exit(f"Unknown book: {name!r}")

def parse_ranges(spec):
    out = []
    for part in spec.split(","):
        a, _, b = part.strip().partition("-")
        out.append((int(a), int(b or a)))
    return out

def show(ref):
    m = re.match(r"^(.+?)\s+(\d+)(?::([\d,\-\s]+))?$", ref.strip())
    if not m:
        sys.exit(f"Can't parse reference: {ref!r}")
    book, chap, verses = m.groups()
    _, label, data = find_book(book)
    ch = data.get(chap)
    if ch is None:
        sys.exit(f"{label} has no chapter {chap}")
    nums = sorted((int(k) for k in ch if k.isdigit()))
    ranges = parse_ranges(verses) if verses else [(nums[0], nums[-1])]
    print(f"### {fix(label)} {chap}" + (f":{verses.strip()}" if verses else "") + "\n")
    for lo, hi in ranges:
        for n in range(lo, hi + 1):
            if str(n) in ch:
                print(f"**{n}** {fix(ch[str(n)])}\n")
            else:
                print(f"**{n}** [no such verse]\n")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    for r in sys.argv[1:]:
        show(r)

#!/usr/bin/env python3
"""Search and read Uiverse.io UI elements from the open-source Galaxy archive.

uiverse.io blocks automated requests, so this script works on a local shallow
clone of https://github.com/uiverse-io/galaxy (MIT, ~3,800 elements, ~25 MB).
Standard library only.

Usage:
  python uiverse.py sync                         clone or update the local archive
  python uiverse.py categories                   list categories and element counts
  python uiverse.py search <words...> [options]  rank elements by tags, author and name
      --category NAME   restrict to one category (e.g. buttons, cards, loaders)
      --stack css|tailwind
      --limit N         number of results (default 15)
  python uiverse.py show <id>                    print an element's code and attribution

The cache lives in $UIVERSE_CACHE, or ~/.cache/ui-ux-nova/uiverse-galaxy by default.
Element ids look like "Buttons/author_slug-12" (category, then file name without .html).
"""

import argparse
import io
import os
import re
import shutil
import subprocess
import sys
import urllib.request
import zipfile

REPO = "https://github.com/uiverse-io/galaxy.git"
ZIP_URL = "https://codeload.github.com/uiverse-io/galaxy/zip/refs/heads/main"
CACHE = os.environ.get("UIVERSE_CACHE") or os.path.join(
    os.path.expanduser("~"), ".cache", "ui-ux-nova", "uiverse-galaxy"
)
CREDIT = re.compile(r"From Uiverse\.io by\s+(\S+)(.*?)(?:-->|\*/)", re.S)
TAGS = re.compile(r"Tags:\s*(.*)", re.S)


def sync():
    if os.path.isdir(os.path.join(CACHE, ".git")) and shutil.which("git"):
        subprocess.run(["git", "-C", CACHE, "pull", "--ff-only", "--quiet"], check=True)
        print(f"Updated: {CACHE}")
        return
    os.makedirs(os.path.dirname(CACHE), exist_ok=True)
    if shutil.which("git"):
        subprocess.run(["git", "clone", "--depth", "1", "--quiet", REPO, CACHE], check=True)
    else:
        with urllib.request.urlopen(ZIP_URL, timeout=120) as response:
            archive = zipfile.ZipFile(io.BytesIO(response.read()))
        tmp = CACHE + ".tmp"
        shutil.rmtree(tmp, ignore_errors=True)
        archive.extractall(tmp)
        shutil.rmtree(CACHE, ignore_errors=True)
        os.replace(os.path.join(tmp, os.listdir(tmp)[0]), CACHE)
        shutil.rmtree(tmp, ignore_errors=True)
    print(f"Archive ready: {CACHE}")


def require_cache():
    if not os.path.isdir(CACHE):
        sys.exit(f"No local archive at {CACHE}. Run: python {sys.argv[0]} sync")


def categories():
    return sorted(
        d for d in os.listdir(CACHE)
        if os.path.isdir(os.path.join(CACHE, d)) and not d.startswith(".")
    )


def parse(category, filename):
    path = os.path.join(CACHE, category, filename)
    with open(path, encoding="utf-8", errors="replace") as f:
        code = f.read()
    author, tags = filename.split("_", 1)[0], []
    match = CREDIT.search(code)
    if match:
        author = match.group(1)
        tag_match = TAGS.search(match.group(2))
        if tag_match:
            tags = [t.strip().lower() for t in tag_match.group(1).split(",") if t.strip()]
    stem = filename[:-5]
    slug = stem[len(author) + 1:] if stem.startswith(author + "_") else stem.split("_", 1)[-1]
    return {
        "id": f"{category}/{stem}",
        "category": category,
        "author": author,
        "slug": slug,
        "tags": tags,
        "stack": "css" if "<style" in code else "tailwind",
        "url": f"https://uiverse.io/{author}/{slug}",
        "code": code,
    }


def elements(category=None):
    for cat in categories():
        if category and cat.lower() != category.lower():
            continue
        for filename in sorted(os.listdir(os.path.join(CACHE, cat))):
            if filename.endswith(".html"):
                yield parse(cat, filename)


def score(element, words):
    total = 0
    haystack_tags = " ".join(element["tags"])
    for word in words:
        if word in element["tags"]:
            total += 5
        elif word in haystack_tags:
            total += 3
        if word in element["category"].lower():
            total += 2
        if word in element["author"].lower() or word in element["slug"]:
            total += 1
    return total


def search(args):
    words = [w.lower() for w in args.words]
    known = {c.lower() for c in categories()}
    if args.category and args.category.lower() not in known:
        sys.exit(f"Unknown category '{args.category}'. Choose from: {', '.join(categories())}")
    results = []
    for element in elements(args.category):
        if args.stack and element["stack"] != args.stack:
            continue
        s = score(element, words)
        if s > 0 or not words:
            results.append((s, element))
    results.sort(key=lambda r: (-r[0], r[1]["id"]))
    if not results:
        print("No match. Try broader words, another category, or `categories`.")
        return
    for s, e in results[: args.limit]:
        print(f"{e['id']}  [{e['stack']}]  score {s}")
        print(f"    tags: {', '.join(e['tags']) or '-'}")
        print(f"    preview: {e['url']}")
    print(f"\n{len(results)} match(es); showing {min(len(results), args.limit)}.")


def show(element_id):
    category, _, stem = element_id.replace("\\", "/").partition("/")
    match = next((c for c in categories() if c.lower() == category.lower()), None)
    path = os.path.join(CACHE, match or category, stem + ".html")
    if not match or not os.path.isfile(path):
        sys.exit(f"Element not found: {element_id}")
    e = parse(match, stem + ".html")
    print(f"<!-- Adapted from Uiverse.io by {e['author']} ({e['url']}), MIT License -->")
    print(f"<!-- stack: {e['stack']} | tags: {', '.join(e['tags']) or '-'} -->\n")
    print(e["code"])


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("sync")
    sub.add_parser("categories")
    p = sub.add_parser("search")
    p.add_argument("words", nargs="*")
    p.add_argument("--category")
    p.add_argument("--stack", choices=["css", "tailwind"])
    p.add_argument("--limit", type=int, default=15)
    p = sub.add_parser("show")
    p.add_argument("id")
    args = parser.parse_args()

    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    if args.command == "sync":
        sync()
        return
    require_cache()
    if args.command == "categories":
        for cat in categories():
            count = sum(1 for f in os.listdir(os.path.join(CACHE, cat)) if f.endswith(".html"))
            print(f"{cat:<16} {count}")
    elif args.command == "search":
        search(args)
    else:
        show(args.id)


if __name__ == "__main__":
    main()

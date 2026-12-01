#!/usr/bin/env python3
"""Check the package against itself.

    python3 tools/selfcheck.py

  1. every file has the checksum recorded in MANIFEST.sha256, and no file is missing or extra;
  2. bugs/<id>/bug.json equals the record of the bug in bugs.json, and buggy/ and fixed/ hold exactly
     the recorded files;
  3. for every bug, the baseline with bug.patch is the recorded buggy file, and that with fix.patch is
     the fixed file (the patches are regenerated and compared, no `patch` program needed);
  4. buggy_lines/buggy_code are the lines of the buggy file the fix changes, fixed_lines/fixed_code the
     lines that replace them in the baseline file, and the fixed file is the baseline file.

Exit status 0 when everything holds. Needs Python 3.8 or later, no other package.
"""
import difflib
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def read(p):
    return Path(p).read_text(encoding="utf-8", errors="surrogateescape")


def udiff(old, new, rel):
    return "".join(difflib.unified_diff(old.splitlines(keepends=True), new.splitlines(keepends=True),
                                        f"a/{rel}", f"b/{rel}", n=3))


def lines_of(old, new):
    """Lines of `new` that differ from `old` (a pure deletion marks the line after it), and lines of
    `new` that replace or add (deletions not marked)."""
    marked, added = [], []
    sm = difflib.SequenceMatcher(None, old.splitlines(), new.splitlines(), autojunk=False)
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag in ("replace", "insert"):
            marked += list(range(j1 + 1, j2 + 1))
            added += list(range(j1 + 1, j2 + 1))
        elif tag == "delete":
            marked.append(j1 + 1)
    return marked, added


def files_under(d):
    return sorted(p.relative_to(d).as_posix() for p in Path(d).rglob("*") if p.is_file()) if Path(d).is_dir() else []


def main():
    bad = []
    listed = {}
    for line in read(ROOT / "MANIFEST.sha256").splitlines():
        h, f = line.split("  ", 1)
        listed[f] = h
    have = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*")
            if p.is_file() and p.name != "MANIFEST.sha256" and ".git" not in p.relative_to(ROOT).parts
            and "__pycache__" not in p.relative_to(ROOT).parts}
    for f in sorted(set(listed) - have):
        bad.append(f"missing: {f}")
    for f in sorted(have - set(listed)):
        bad.append(f"not in the manifest: {f}")
    for f in sorted(have & set(listed)):
        if sha(ROOT / f) != listed[f]:
            bad.append(f"checksum differs: {f}")
    print(f"manifest: {len(listed)} files")

    bugs = json.loads(read(ROOT / "bugs.json"))
    for b in bugs:
        d, base = ROOT / "bugs" / b["id"], ROOT / "designs" / b["core"]
        if json.loads(read(d / "bug.json")) != b:
            bad.append(f"{b['id']}: bug.json differs from bugs.json")
        if files_under(d / "buggy") != sorted(f["path"] for f in b["files"]):
            bad.append(f"{b['id']}: buggy/ holds {files_under(d / 'buggy')}")
        if files_under(d / "fixed") != [b["file"]]:
            bad.append(f"{b['id']}: fixed/ holds {files_under(d / 'fixed')}")
        patch = ""
        for f in b["files"]:
            old, new = read(base / f["path"]), read(d / "buggy" / f["path"])
            if sha(base / f["path"]) != f["sha256_baseline"] or sha(d / "buggy" / f["path"]) != f["sha256_buggy"]:
                bad.append(f"{b['id']}: checksum of {f['path']}")
            if old == new:
                bad.append(f"{b['id']}: {f['path']} is the baseline file")
            patch += udiff(old, new, f["path"])
        if patch != read(d / "bug.patch"):
            bad.append(f"{b['id']}: bug.patch is not baseline -> buggy")
        buggy, fixed = read(d / "buggy" / b["file"]), read(d / "fixed" / b["file"])
        if fixed != read(base / b["file"]):
            bad.append(f"{b['id']}: the fixed file is not the baseline file")
        if udiff(buggy, fixed, b["file"]) != read(d / "fix.patch"):
            bad.append(f"{b['id']}: fix.patch is not buggy -> fixed")
        bl, _ = lines_of(fixed, buggy)
        _, fl = lines_of(buggy, fixed)
        if bl != b["buggy_lines"] or fl != b["fixed_lines"]:
            bad.append(f"{b['id']}: buggy_lines/fixed_lines do not match the files")
        tb, tf = buggy.splitlines(), fixed.splitlines()
        if [tb[i - 1].rstrip() for i in b["buggy_lines"]] != b["buggy_code"]:
            bad.append(f"{b['id']}: buggy_code does not match the buggy file")
        if [tf[i - 1].rstrip() for i in b["fixed_lines"]] != b["fixed_code"]:
            bad.append(f"{b['id']}: fixed_code does not match the baseline file")
        print(f"{b['id']:12s} {b['file']}: line(s) {b['buggy_lines']}")

    for x in bad:
        print("FAIL", x)
    print("selfcheck:", "FAILED" if bad else "OK")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())

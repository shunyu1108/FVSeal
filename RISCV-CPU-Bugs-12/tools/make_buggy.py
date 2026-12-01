#!/usr/bin/env python3
"""Write the design tree of one bug.

    python3 tools/make_buggy.py <bug id> <output directory>           the tree with the bug
    python3 tools/make_buggy.py <bug id> <output directory> --fixed   the same tree fixed
    python3 tools/make_buggy.py --list

The tree is the baseline of the core (designs/<core>, without UPSTREAM.md) with the files of
bugs/<id>/buggy copied over it; with --fixed, the file of bugs/<id>/fixed is then copied over that
(for rv12_bh2 and rv12_bh3 the fixed tree therefore still has the two inert slt_diff lines in
riscv_alu.sv). The tree also gets NOTICE-MODIFIED.txt, and every file the same modification time, so
the time of a file does not point at the bug. The output directory must be new (or empty) and outside
this package. Needs Python 3.8 or later, no other package.
"""
import hashlib
import json
import os
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
STAMP = 1796083200          # 2026-12-01 00:00:00 UTC, the same for every file (and the date of the package)
NOTICE = """This tree is a copy of an open-source RISC-V core written by tools/make_buggy.py of the package
"Twelve planted bugs in four open-source RISC-V cores". It may contain a file modified on purpose by the
authors of that package (a planted bug; see LICENSES.md of that package) and must then not be used as a
processor. Keep this notice when passing the tree on.
"""


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def fail(msg, code=2):
    print(msg, file=sys.stderr)
    return code


def main(argv):
    bugs = {b["id"]: b for b in json.loads((ROOT / "bugs.json").read_text(encoding="utf-8"))}
    if len(argv) == 2 and argv[1] == "--list":
        for b in bugs.values():
            print(f"{b['id']:12s} {b['design']:26s} {b['title']}")
        return 0
    args = [a for a in argv[1:] if not a.startswith("-")]
    fixed = "--fixed" in argv[1:]
    unknown = [a for a in argv[1:] if a.startswith("-") and a != "--fixed"]
    if unknown or len(args) != 2 or args[0] not in bugs:
        return fail(__doc__ + "\nbug ids: " + " ".join(bugs))
    bug, out = bugs[args[0]], Path(args[1])
    target = out.resolve()
    if target == ROOT or ROOT in target.parents:
        return fail(f"{out} is inside the package -- give a directory outside it")
    if out.exists() and not out.is_dir():
        return fail(f"{out} is a file -- give a new directory")
    if out.is_dir() and any(out.iterdir()):
        return fail(f"{out} is not empty -- give a new directory")
    try:
        shutil.copytree(ROOT / "designs" / bug["core"], out, dirs_exist_ok=True,
                        ignore=shutil.ignore_patterns("UPSTREAM.md"))
        src = ROOT / "bugs" / bug["id"] / "buggy"
        for f in bug["files"]:
            shutil.copyfile(src / f["path"], out / f["path"])
            if sha(out / f["path"]) != f["sha256_buggy"]:
                return fail(f"{f['path']}: not the recorded buggy file", 1)
        if fixed:
            fx = ROOT / "bugs" / bug["id"] / "fixed"
            shutil.copyfile(fx / bug["file"], out / bug["file"])
        (out / "NOTICE-MODIFIED.txt").write_text(NOTICE, encoding="utf-8")
        for d, _dirs, files in os.walk(out):
            for f in files:
                os.utime(os.path.join(d, f), (STAMP, STAMP))
    except OSError as e:
        return fail(f"cannot write {out}: {e}", 1)
    print(f"{bug['id']} ({'fixed' if fixed else 'buggy'}): {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

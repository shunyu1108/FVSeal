#!/usr/bin/env python3
"""Audit of the dual-defect cases (meta.json "ground_truth": "BOTH", case181 and up).

A dual case carries one RTL defect AND one assertion defect.  The per-assertion status
dumps of four JasperGold runs per case are recorded in cases/<id>/logs/ and every claim
in meta.json is re-derived from them:

  buggy            both defects present
  fixed            neither (the golden environment)
  half_rtl_fixed   RTL defect repaired, assertion defect still present
  half_sva_fixed   assertion defect repaired, RTL defect still present

  1  the golden run proves everything the environment checks, every target precondition reachable
  2  both defects show: the buggy run has a counterexample, and it is exactly the union of what each
     defect breaks alone (so the defects neither hide each other nor create a third failure)
  3  neither half is already a fix: each half run still fails (or, for an assertion defect that only
     makes its assertion vacuous, a precondition cover goes unreachable)
  4  the recorded COI relation is true:
       same       the RTL defect lies in the cone of an assertion the SVA defect rewrote
                  (structural, from meta coi_evidence), and for coi_kind shared_failure the
                  two defects break at least one common assertion
       different  the RTL defect lies outside the cone of every rewritten assertion and the two
                  defects break disjoint sets of assertions
  5  the golden patch edits both sides (audit2's classifier) and reverses buggy/ into fixed/
  6  half_* directories are what their name says (differ from buggy/ and fixed/ in exactly the
     expected defect)
"""
import difflib
import glob
import json
import os
import subprocess
import sys

FB = os.environ.get("FVTRIAGE_BENCH", os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, f"{FB}/common")
from audit2 import assertion_mask          # noqa: E402


def load(c, v):
    p = f"{FB}/cases/{c}/logs/{c}_{v}.status"
    return [l.rstrip("\n").split("|") for l in open(p)] if os.path.exists(p) else None


leaf = lambda n: n.split(".")[-1]


def failing(rows):
    return {leaf(r[1]) for r in rows if r[0] == "assert" and r[2] not in ("proven", "unprocessed")}


def unreachable(rows):
    return {leaf(r[1].rsplit(":", 1)[0]) for r in rows if r[0] == "cover" and r[2] != "covered"}


def read(p):
    return open(p, errors="replace").read().splitlines()


def main():
    bad, note = [], []
    ids = sorted((os.path.basename(x) for x in glob.glob(f"{FB}/cases/case*")), key=lambda z: int(z[4:]))
    n = 0
    for c in ids:
        m = json.load(open(f"{FB}/cases/{c}/meta.json"))
        if m.get("ground_truth") != "BOTH":
            continue
        n += 1
        d = f"{FB}/cases/{c}"
        rows = {v: load(c, v) for v in ("buggy", "fixed", "half_rtl_fixed", "half_sva_fixed")}
        miss = [v for v, r in rows.items() if r is None]
        if miss:
            bad.append(f"{c}: missing status dump(s) {miss}")
            continue
        # (the raw JasperGold logs are not redistributed; the status dumps are the evidence)
        F = {v: failing(r) for v, r in rows.items()}
        U = {v: unreachable(r) for v, r in rows.items()}
        # 1 golden clean
        excl = {r[1] for r in rows["fixed"] if r[0] == "excluded"}
        unproven = [leaf(r[1]) for r in rows["fixed"] if r[0] == "assert" and r[2] != "proven"
                    and not (r[2] == "unprocessed" and any(r[1].endswith(e) or e.endswith(r[1]) for e in excl))]
        if unproven:
            bad.append(f"{c}: golden run does not prove {unproven[:3]}")
        # 2 union
        r_alone, s_alone = F["half_sva_fixed"], F["half_rtl_fixed"]
        if F["buggy"] != (r_alone | s_alone):
            bad.append(f"{c}: buggy fails {sorted(F['buggy'])} but the defects alone break "
                       f"{sorted(r_alone | s_alone)}")
        if not F["buggy"]:
            bad.append(f"{c}: the buggy run has no counterexample")
        if sorted(F["buggy"]) != sorted(m["target_assertion"]):
            bad.append(f"{c}: target_assertion {m['target_assertion']} != failing set {sorted(F['buggy'])}")
        # 3 neither half is a fix
        if not r_alone:
            bad.append(f"{c}: the RTL defect alone breaks nothing")
        vac_s = U["half_rtl_fixed"] - U["fixed"]
        if not s_alone and not vac_s:
            bad.append(f"{c}: the assertion defect alone breaks nothing and makes nothing vacuous")
        if s_alone and vac_s:
            note.append(f"{c}: assertion defect both fails and makes {sorted(vac_s)} vacuous")
        # 4 COI relation
        ev = m["coi_evidence"]
        shared = r_alone & s_alone
        if m["coi_relation"] == "same":
            if ev["structural_relation"] != "same":
                bad.append(f"{c}: coi_relation same but the RTL defect is outside the cone of the rewritten assertion(s)")
            if m["coi_kind"] == "shared_failure" and not shared:
                bad.append(f"{c}: coi_kind shared_failure but the defects break no common assertion")
            if m["coi_kind"] == "cone_overlap" and shared:
                bad.append(f"{c}: coi_kind cone_overlap but both defects break {sorted(shared)}")
        elif m["coi_relation"] == "different":
            if ev["structural_relation"] != "different":
                bad.append(f"{c}: coi_relation different but the RTL defect is in the cone of {ev['rtl_defect_in_cone_of']}")
            if shared:
                bad.append(f"{c}: coi_relation different but both defects break {sorted(shared)}")
        else:
            bad.append(f"{c}: unknown coi_relation {m['coi_relation']!r}")
        if sorted(shared) != sorted(ev["behavioural_shared_failing"]):
            bad.append(f"{c}: behavioural_shared_failing does not match the runs")
        # 5 golden patch + sides
        gp = f"{d}/golden_fix.patch"
        if not os.path.exists(gp) or os.path.getsize(gp) == 0:
            bad.append(f"{c}: no golden_fix.patch")
        else:
            r = subprocess.run(["patch", "-p1", "--dry-run", "-i", gp], cwd=f"{d}/buggy", capture_output=True, text=True)
            if r.returncode != 0:
                bad.append(f"{c}: golden_fix.patch does not apply to buggy/")
        ta = trtl = False
        for f in sorted(os.listdir(f"{d}/buggy")):
            a, b = read(f"{d}/fixed/{f}"), read(f"{d}/buggy/{f}")
            ma, mb = assertion_mask(a, f), assertion_mask(b, f)
            for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
                if tag == "equal":
                    continue
                for l, isa in [(a[k], ma[k]) for k in range(i1, i2)] + [(b[k], mb[k]) for k in range(j1, j2)]:
                    if not l.strip() or l.strip().startswith("//"):
                        continue
                    if isa:
                        ta = True
                    else:
                        trtl = True
        if not (ta and trtl):
            bad.append(f"{c}: golden fix touches only {'assertion text' if ta else 'RTL'}")
        # 6 half directories
        for half, want in (("half_rtl_fixed", "SVA_BUG"), ("half_sva_fixed", "DUT_BUG")):
            tot = set()
            for f in sorted(os.listdir(f"{d}/buggy")):
                a, b = read(f"{d}/{half}/{f}"), read(f"{d}/fixed/{f}")
                ma, mb = assertion_mask(a, f), assertion_mask(b, f)
                for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
                    if tag == "equal":
                        continue
                    for l, isa in [(a[k], ma[k]) for k in range(i1, i2)] + [(b[k], mb[k]) for k in range(j1, j2)]:
                        if l.strip() and not l.strip().startswith("//"):
                            tot.add("SVA_BUG" if isa else "DUT_BUG")
            if tot != {want}:
                bad.append(f"{c}: {half} differs from the golden on {sorted(tot)}, expected only {want}")
        # defects recorded
        sides = [x["side"] for x in m["defects"]]
        if sorted(sides) != ["DUT_BUG", "SVA_BUG"]:
            bad.append(f"{c}: defects list is {sides}")
    print(f"dual cases audited: {n}")
    print(f"=== FAILURES ({len(bad)}) ===")
    for x in bad:
        print(" ", x)
    print(f"=== NOTES ({len(note)}) ===")
    for x in note:
        print(" ", x)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())

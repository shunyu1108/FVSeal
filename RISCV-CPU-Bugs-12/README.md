# Twelve planted bugs in four open-source RISC-V cores

Twelve RTL bugs, three in each of four open-source RISC-V processor cores of very different size:
RV12 (RV32I, in-order pipeline), biRISCV (RV32IM, dual issue), CVA6 (RV64, in-order issue, out-of-order
write-back) and XuanTie C910 (RV64GC, out-of-order, superscalar).

Every bug is one small slip in one place of the datapath or of the control: a wrong bit range, a sign
taken from the wrong bit, a condition left out. Every bug breaks the RISC-V ISA for some operand values
of one or a few instructions (for `biriscv_bh3` only when a REMU follows a REM, or a REM a REMU, with the
same operands) and leaves everything else working. Each bug is a separate design with exactly one bug;
the three bugs of a core are not layered on each other (the planted trees of `rv12_bh2` and `rv12_bh3`
also contain the two inert lines that `rv12_bh1` adds, see Notes).

## The bugs

| id | core | unit | instructions | bug | file |
|---|---|---|---|---|---|
| `rv12_bh1` | RV12 | ALU (execute stage) | SLT | SLT computed as the sign of rs1 - rs2 | `rtl/verilog/core/ex/riscv_alu.sv` |
| `rv12_bh2` | RV12 | branch unit (execute stage) | BGE | BGE ignores bit 0 of both operands | `rtl/verilog/core/ex/riscv_bu.sv` |
| `rv12_bh3` | RV12 | load/store unit (execute stage) | SB | SB places the byte with address bit 0 ignored | `rtl/verilog/core/ex/riscv_lsu.sv` |
| `biriscv_bh1` | biRISCV | ALU, right shifter | SRL, SRLI | 8-bit stage of the right shifter takes bit 31 instead of the fill bit | `core/biriscv_alu.v` |
| `biriscv_bh2` | biRISCV | multiplier | MULHSU | MULHSU sign-extends rs2 | `core/biriscv_multiplier.v` |
| `biriscv_bh3` | biRISCV | divider, repeated-operation result cache | REM, REMU | Divider result cache does not compare the REM/REMU flags | `core/biriscv_divider.v` |
| `cva6_bh1` | CVA6 | ALU, shifter | SRAW, SRAIW | 32-bit arithmetic shift takes its sign from bit 63 | `core/alu.sv` |
| `cva6_bh2` | CVA6 | branch unit | JALR | JALR target loses the carry out of bit 0 | `core/branch_unit.sv` |
| `cva6_bh3` | CVA6 | ALU, branch comparison | BEQ, BNE | Equality flag looks at the low 32 bits only | `core/alu.sv` |
| `c910_bh1` | XuanTie C910 (OpenC910) | branch/jump unit | BLTU, BGEU | Unsigned branch comparison ignores bit 63 | `gen_rtl/iu/rtl/ct_iu_bju.v` |
| `c910_bh2` | XuanTie C910 (OpenC910) | load/store unit, store address generation | SB, SH, SW, SD (also FSH, FSW, FSD) | Upper 32 bits of the store offset copy bit 10 instead of bit 11 | `gen_rtl/lsu/rtl/ct_lsu_st_ag.v` |
| `c910_bh3` | XuanTie C910 (OpenC910) | multiplier, result selection | MULW (also the vendor instructions MULAW, MULSW, MULAH, MULSH) | Upper 32 bits of the MULW result copy product bit 30 instead of bit 31 | `gen_rtl/iu/rtl/ct_iu_mult.v` |

The ids are `<core>_bh<n>`, n = 1 to 3 within each core.

`BUGS.md` describes every bug: the file and line, the code as planted and as fixed, exactly when the bug
shows, and an example. `bugs.json` has the same as data; besides the texts it gives, per bug, the top
module (`top`), the lines of the planted code (`buggy_lines`, `buggy_code`), the lines of the planted file
that the fix deletes (`fix_removes_lines`), the fixed code in the baseline file (`fixed_lines`,
`fixed_code`), the changed files with their checksums (`files`, `role` "bug" or "inert") and the inert
changes (`inert_changes`).

## Layout

```
README.md          this file
LICENSE            Apache License 2.0 (documentation, bug records, tools)
LICENSES.md        the licences of the designs and of the bugs
designs/<core>/    the baseline RTL of the core -- without any of the bugs -- with its licence and
                   UPSTREAM.md (origin, version, local changes)
bugs/<id>/         bug.patch   baseline -> buggy
                   fix.patch   buggy -> fixed
                   buggy/      the changed file(s) as planted
                   fixed/      the file of the bug, fixed (the baseline file)
                   bug.json    the record of the bug
bugs.json          the twelve records in one file
BUGS.md            the bugs in words
tools/             make_buggy.py, selfcheck.py
MANIFEST.sha256    checksum of every file
```

## Use

From the directory of this package:

```
python3 tools/selfcheck.py                                    # checks the package against itself
python3 tools/make_buggy.py --list
python3 tools/make_buggy.py c910_bh2 ../work/c910_bh2         # the design with the bug
python3 tools/make_buggy.py c910_bh2 ../work/c910_bh2_fixed --fixed
```

Write the trees outside the package (`make_buggy.py` refuses a directory inside it). Python 3.8 or later
is enough; nothing else is needed. The patches also apply with `patch -p1` inside a copy of
`designs/<core>`, but such a copy keeps `UPSTREAM.md`, and `patch` gives the changed file a new
modification time, so the tree points at the bug; use `make_buggy.py` for a tree to hand to a tool.

Top modules: `riscv_top_ahb3lite` (RV12), `riscv_top` (biRISCV), `cva6` (CVA6), `ct_top` (C910). For CVA6,
`core/Flist.cva6` lists the sources with `CVA6_REPO_DIR` = the tree, `HPDCACHE_DIR` =
`<tree>/core/cache_subsystem/hpdcache` and `TARGET_CFG` = `cva6`; leave out its seven
`core/cvfpu/src/fpu_div_sqrt_mvp` lines (see `designs/cva6/UPSTREAM.md`).

## Using the set as a benchmark

A tool under test can be given the tree that `make_buggy.py` writes. That tree holds the RTL, its licence
and a file `NOTICE-MODIFIED.txt` (the same in buggy and fixed trees; it says that the tree may contain a
file changed on purpose, without naming it; keep it when passing the tree on). `UPSTREAM.md` is left out, and all files get the same modification
time. `BUGS.md`, `bugs.json`, `bugs/` and `designs/` are the answers: a diff against the baseline shows the
bug.

No comment was added to any buggy file. Some traces of a bug can still be seen in the code without
running anything:

- `rv12_bh1`: the buggy line reads a helper wire named `slt_diff`, added with the bug. The same unused
  wire is also in `rv12_bh2` and `rv12_bh3`.
- `cva6_bh2`: for JALR the planted statement recomputes the whole target and overwrites the sum computed
  just above it; the original comment above it describes only the one-line bit-0 clear it replaced.
- `biriscv_bh2`: the MULHSU and MULH cases of operand B become identical.
- `biriscv_bh3`: the registers `last_rem_q` and `last_remu_q` are still written but no longer read.

## Notes

- RV12, `rv12_bh2` and `rv12_bh3`: the planted trees -- and the trees `make_buggy.py` writes for them, with
  or without `--fixed` -- also contain, in `riscv_alu.sv`, the two `slt_diff` lines that `rv12_bh1` adds, a
  wire nothing reads. They do not change behaviour. `bug.patch` contains them; `fix.patch` does not touch
  them.
- RV12: the baseline is not a verbatim upstream snapshot. Its configuration (no M extension, 16 KB caches),
  some structural changes (one memory stage, the branch predictor always instantiated) and a number of
  syntax-level changes are local; see `designs/rv12/UPSTREAM.md`.
- CVA6: the baseline is commit `dffa4285` of upstream with six SystemVerilog package files (`*_pkg.sv`)
  written so that the core compiles stand-alone with one configuration (single issue; compressed
  instructions and floating point off) and one line changed; see `designs/cva6/UPSTREAM.md`. `cva6_bh2`
  behaves as described in this configuration.
- C910: `c910_bh2` also affects the floating-point stores. `c910_bh3` also affects four XuanTie vendor
  multiply-accumulate instructions that share the result path of MULW.
- The designs may have defects and corner cases of their own; these are not part of this set. Only the
  twelve bugs listed here were planted.

## Licences

The four designs keep their own licences; see `LICENSES.md`. RV12 is licensed for non-commercial use only.

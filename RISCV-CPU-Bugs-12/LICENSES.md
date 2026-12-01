# Licences

## The designs (third-party work)

| directory | design | origin | licence | licence text |
|---|---|---|---|---|
| `designs/rv12` | RV12, Roa Logic BV | https://github.com/RoaLogic/RV12 | Roa Logic Non-Commercial License 1.0 -- non-commercial use only; the RTL files of `submodules/` (except `submodules/memory/rtl/verilog/rl_queue.sv`) carry Roa Logic's permissive notice instead | `designs/rv12/LICENSE.md`, `designs/rv12/submodules/memory/LICENSE.txt`, the file headers |
| `designs/biriscv` | biRISCV (biRISC-V), Ultra-Embedded.com | https://github.com/ultraembedded/biriscv | Apache License 2.0 | `designs/biriscv/LICENSE` |
| `designs/cva6` | CVA6, OpenHW Group / ETH Zurich / University of Bologna / Thales / CEA and others | https://github.com/openhwgroup/cva6 | per file (SPDX line or header): mostly Solderpad Hardware License 0.51; files by Thales, CEA and others under Apache-2.0 WITH SHL-2.0 or WITH SHL-2.1; `core/cvfpu/vendor/openc910`, `opene906` and a few lowRISC files under Apache 2.0; `vendor/riscv/riscv-config` under BSD-3-Clause | `designs/cva6/LICENSE` (SHL-0.51), `designs/cva6/LICENSE.SHL-2.0`, `designs/cva6/core/cache_subsystem/hpdcache/LICENSE` (SHL-2.1), `designs/cva6/core/cvfpu/LICENSE.apache` and the other licence files inside the tree |
| `designs/c910` | OpenC910, T-Head Semiconductor Co., Ltd. | https://github.com/XUANTIE-RV/openc910 | Apache License 2.0 | `designs/c910/LICENSE` |

The copyright notices of the upstream source files are kept. Each `designs/<core>/UPSTREAM.md` says where the
tree comes from and lists every local difference from upstream. The six CVA6 package files listed there as written
locally carry, in their headers, the copyright notice and the licence of the upstream file they replace or
reproduce (for the new `cva6_config_pkg.sv`, those of `config_pkg.sv` and of the upstream configuration
packages; for `build_config_pkg.sv`, whose upstream file has no header, the licence of the repository,
SHL-0.51). The one changed line of `designs/cva6/core/cache_subsystem/cva6_hpdcache_subsystem.sv` is marked
in the file.

`designs/cva6/vendor/pulp-platform/common_cells/src/lzc.sv` is copied unchanged from upstream CVA6 and still
carries an old pre-release ETH Zurich header. ETH Zurich publishes a later version of this module, renamed
`cc_lzc`, under the Solderpad Hardware License 0.51 (pulp-platform/common_cells, `src/cc_lzc.sv`); upstream
distributes the common_cells library under that licence
(`designs/cva6/vendor/pulp-platform/common_cells/LICENSE`).

## The bugs

`bugs/<id>/buggy/` and `fixed/` hold copies, some of them modified, of files of the design the bug belongs
to, and `bug.patch` and `fix.patch` contain lines of them. They are distributed under the licence of that
design file:

- `rv12_bh1`, `rv12_bh2`, `rv12_bh3`: Roa Logic Non-Commercial License 1.0;
- `biriscv_bh1`, `biriscv_bh2`, `biriscv_bh3`: Apache License 2.0;
- `cva6_bh1`, `cva6_bh2`, `cva6_bh3`: Solderpad Hardware License 0.51;
- `c910_bh1`, `c910_bh2`, `c910_bh3`: Apache License 2.0.

Notice of changes (Apache License 2.0 and Solderpad Hardware License, section 4(b)): every file under
`bugs/<id>/buggy/` was changed by the authors of this package, as shown in `bugs/<id>/bug.patch` -- the
planted bug described in `BUGS.md` (in `rv12_bh2` and `rv12_bh3` also the inert `slt_diff` lines). The
buggy files are wrong on purpose and must not be used as a processor. A tree written by
`tools/make_buggy.py` without `--fixed` contains such a changed file; every tree it writes, with or without
`--fixed`, carries the same `NOTICE-MODIFIED.txt`; keep it when passing the tree on.

## Everything else

The documentation, the bug records (`BUGS.md`, `bugs.json`, `bug.json`) and the scripts under `tools/`
were written for this package and are released under the Apache License 2.0 (`LICENSE` in this
directory), except the lines of design source they quote (`buggy_code`, `fixed_code` and the code blocks
of `BUGS.md`), which stay under the licence of their design.

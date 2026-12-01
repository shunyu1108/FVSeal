# biRISCV -- where this tree comes from

- Origin: https://github.com/ultraembedded/biriscv
- Version: the contents of the upstream directory src/ (core, dcache, icache, tcm, top) at commit 6af9c4be5a0807d368eaad5e49af52322e31d073 (2021-09-18); all 39 files are byte-identical to it (file headers: V0.8.1 in core/, V0.6.0 in dcache/, icache/, tcm/ and top/).
- Licence: Apache License 2.0 (LICENSE).
- Configuration: default parameters (32-bit, dual issue, multiplier and divider present); top module `riscv_top` (RV32IM).
- Local changes (differences from upstream):
  - none

This directory is the baseline: the version the bugs of this core are planted into. The fix of each bug gives back this version's file of the bug.

# FVSeal

Benchmarks released with the paper *FVSeal: A Specification- and Evidence-Driven Agentic Loop for Assertion
Generation, Defect Triage, and Repair*.

| folder | contents |
|---|---|
| [`FVTriageBench/`](FVTriageBench/README.md) | 250 formal-verification debugging cases built from 40 OpenTitan and pulp-platform designs: 90 RTL defects, 90 SVA defects, and 70 hybrid cases with one RTL defect and one SVA defect in the same design. Each case is a failing JasperGold proof, shipped with its golden fix and answer key. |
| [`RISCV-CPU-Bugs-12/`](RISCV-CPU-Bugs-12/README.md) | 12 single-line RTL bugs planted in four open-source RISC-V cores (RV12, biRISC-V, CVA6 and OpenC910), three per core, with the baseline designs, the bug and fix patches, and a record of each bug. |

Each folder has its own README that describes its format, how to use it, and the checks it passes.

## License

* Everything original to this repository (environments, scripts, bug records, metadata and documentation) is
  licensed under the Apache License 2.0 ([`LICENSE`](LICENSE)).
* FVTriageBench contains files derived from OpenTitan (Apache-2.0) and from pulp-platform common_cells and axi
  (Solderpad-0.51); see [`FVTriageBench/NOTICE`](FVTriageBench/NOTICE).
* The four RISC-V designs keep their own licences; see
  [`RISCV-CPU-Bugs-12/LICENSES.md`](RISCV-CPU-Bugs-12/LICENSES.md). **RV12 is licensed for non-commercial use only.**

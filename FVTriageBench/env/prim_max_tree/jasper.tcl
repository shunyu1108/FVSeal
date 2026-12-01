# fvtriage_bench environment: prim_max_tree verified standalone.
# Official FPV cfg 'prim_max_tree' elaborates the module directly (dut: prim_max_tree).
source $env(FB)/common/fvtriage_bench_lib.tcl
fvtriage_bench_start
analyze -sv09 +define+FPV_ON \
  +incdir+$env(FB)/common/rtl \
  [support prim_util_pkg.sv] \
  [dut     prim_max_tree.sv]
elaborate -top prim_max_tree -disable_auto_bbox -optimize_implication_assert
fvtriage_bench_clock_reset
fvtriage_bench_prove
fvtriage_bench_dump
exit

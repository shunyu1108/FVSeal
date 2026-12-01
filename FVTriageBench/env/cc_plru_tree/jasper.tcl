# fvtriage_bench environment: cc_plru_tree (pulp-platform).
#
# pulp's assertion macros are not lowRISC's and both define PRIM_ASSERT_SV, so
# this environment reads only common/rtl_pulp -- never the OpenTitan tree.
source $env(FB)/common/fvtriage_bench_lib.tcl
fvtriage_bench_start
analyze -sv09 \
  +incdir+$env(FB)/common/rtl_pulp_inc \
  -y $env(FB)/common/rtl_pulp +libext+.sv \
  [dut assert_rpt_pkg.sv] \
  [dut cc_pkg.sv] \
  [dut cc_plru_tree.sv]
elaborate -top cc_plru_tree -disable_auto_bbox -optimize_implication_assert \
  -param ENTRIES 8
fvtriage_bench_clock_reset
fvtriage_bench_prove
fvtriage_bench_dump
exit

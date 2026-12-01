# fvtriage_bench environment: cc_counter (pulp-platform).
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
  [dut cc_counter_properties.sv] \
  [dut cc_delta_counter.sv] \
  [dut cc_counter.sv]
elaborate -top cc_counter -disable_auto_bbox -optimize_implication_assert \
  -param Width 4 -param StickyOverflow 1
fvtriage_bench_clock_reset
fvtriage_bench_prove
fvtriage_bench_dump
exit

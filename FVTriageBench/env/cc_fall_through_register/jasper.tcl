# fvtriage_bench environment: cc_fall_through_register (pulp-platform).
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
  [dut cc_fall_through_register_properties.sv] \
  [dut cc_fall_through_register.sv]
elaborate -top cc_fall_through_register -disable_auto_bbox -optimize_implication_assert
fvtriage_bench_clock_reset
fvtriage_bench_prove
fvtriage_bench_dump
exit

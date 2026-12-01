# fvtriage_bench environment: aes_sel_buf_chk verified standalone.
source $env(FB)/common/fvtriage_bench_lib.tcl
fvtriage_bench_start
analyze -sv09 +define+FPV_ON \
  -y $env(FB)/common/rtl +libext+.sv \
  +incdir+$env(FB)/common/rtl \
  [support prim_util_pkg.sv] \
  [support top_pkg.sv] \
  [support prim_mubi_pkg.sv] \
  [support prim_secded_pkg.sv] \
  [support lc_ctrl_state_pkg.sv] \
  [support lc_ctrl_reg_pkg.sv] \
  [support lc_ctrl_pkg.sv] \
  [support aes_reg_pkg.sv] \
  [support aes_pkg.sv] \
  [support prim_buf.sv] \
  [support prim_sec_anchor_buf.sv] \
  [dut     aes_sel_buf_chk.sv]
# Num=2 selects the mux2 checker, whose enum mux2_sel_e is Mux2SelWidth=3 bits
# wide (sparse encodings 3'b011 / 3'b100).  With the module's DEFAULT Width=1 the
# 1-bit sel_o casts to 3'b000/3'b001 -- neither is a legal encoding, so err_o is
# stuck at 1, the !err_o precondition is UNREACHABLE and AesMux2SelValid proves
# VACUOUSLY.  Width must match the enum.
elaborate -top aes_sel_buf_chk -disable_auto_bbox -optimize_implication_assert \
  -param Num 2 -param Width 3
fvtriage_bench_clock_reset
fvtriage_bench_prove
fvtriage_bench_dump
exit

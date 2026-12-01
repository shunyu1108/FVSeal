# The twelve bugs

For every bug: the file and line, the code as planted and as fixed, when the bug shows, and an
example. Line numbers are those of the buggy (planted) file; `bugs.json` also gives `fixed_lines`,
the line numbers of the fixed code in the baseline file.

## rv12_bh1 -- RV12: SLT computed as the sign of rs1 - rs2

- Unit: ALU (execute stage)
- Instructions affected: SLT
- File: `rtl/verilog/core/ex/riscv_alu.sv`, lines 121, 122, 159

The register form of SLT returns the sign bit of the difference rs1 - rs2 (a helper wire `slt_diff`, added with the bug) instead of comparing the operands as signed numbers.

As planted:

```systemverilog
  logic [XLEN-1:0] slt_diff;
  assign slt_diff = opA_i - opB_i;
        {1'b?,SLT   }: alu_r_o <= slt_diff[XLEN-1] ? 'h1 : 'h0;
```

Fixed:

```systemverilog
        {1'b?,SLT   }: alu_r_o <= {~opA_i[XLEN-1],opA_i[XLEN-2:0]} < {~opB_i[XLEN-1],opB_i[XLEN-2:0]} ? 'h1 : 'h0;
```

The fix also removes lines 121, 122 of the planted file.

When it shows: rs1 and rs2 have different signs and rs1 - rs2 overflows. SLTI is not affected.

Example: rs1 = 0x7fffffff, rs2 = 0x80000000: the result is 1, must be 0. rs1 = 0x80000000, rs2 = 0x00000001: the result is 0, must be 1.

## rv12_bh2 -- RV12: BGE ignores bit 0 of both operands

- Unit: branch unit (execute stage)
- Instructions affected: BGE
- File: `rtl/verilog/core/ex/riscv_bu.sv`, line 253

The signed greater-or-equal comparison of BGE is made on bits [XLEN-1:1] only.

As planted:

```systemverilog
                          btaken        = $signed(opA_i[XLEN-1:1]) >= $signed(opB_i[XLEN-1:1]);
```

Fixed:

```systemverilog
                          btaken        = $signed(opA_i) >= $signed(opB_i);
```

When it shows: rs1 < rs2 and the two differ in bit 0 alone (rs1[XLEN-1:1] = rs2[XLEN-1:1], rs1[0] = 0, rs2[0] = 1): the branch is taken, must not be. With a branch offset of 4 the next pc is the same, so nothing is architecturally visible (the branch unit still reports the branch as taken to the branch predictor and flushes the pipeline where the fixed design does not, or the other way round). With any other offset that is a multiple of 4 the core continues at pc + offset instead of pc + 4; with an offset whose bit 1 is set (compressed instructions are off) the wrongly taken branch raises an instruction-address-misaligned exception instead of falling through.

Example: rs1 = 4, rs2 = 5: BGE is taken, must fall through.

The planted tree also differs from the baseline in `rtl/verilog/core/ex/riscv_alu.sv` by the two lines that rv12_bh1 adds (`logic [XLEN-1:0] slt_diff;` and `assign slt_diff = opA_i - opB_i;`), a wire nothing reads. They have no effect on behaviour. `bug.patch` contains them; `fix.patch` does not touch them.

## rv12_bh3 -- RV12: SB places the byte with address bit 0 ignored

- Unit: load/store unit (execute stage)
- Instructions affected: SB
- File: `rtl/verilog/core/ex/riscv_lsu.sv`, line 288

The store data of SB (in the XLEN = 32 generate branch of riscv_lsu.sv) is shifted by 8 * {adr[1], 1'b0} instead of 8 * adr[1:0].

As planted:

```systemverilog
        SB     : d = opB_i[ 7:0] << (8* {adr[1],1'b0});
```

Fixed:

```systemverilog
        SB     : d = opB_i[ 7:0] << (8* adr[1:0]);
```

When it shows: SB to an odd address (bit 0 of rs1 + imm is 1) with rs2[7:0] not zero. On the write-data bus the byte sits one lane too low (in the lane of the even address below) and the lane of the addressed byte carries 0x00. Address, size and byte enables are unchanged, so the addressed byte is written with 0x00 instead of rs2[7:0]; the byte at the even address below is not written.

Example: SB with rs2[7:0] = 0xab to an address with adr[1:0] = 01: the write data is 0x000000ab, must be 0x0000ab00; the addressed byte is written with 0x00, must be 0xab. With adr[1:0] = 11 the write data is 0x00ab0000, must be 0xab000000.

The planted tree also differs from the baseline in `rtl/verilog/core/ex/riscv_alu.sv` by the two lines that rv12_bh1 adds (`logic [XLEN-1:0] slt_diff;` and `assign slt_diff = opA_i - opB_i;`), a wire nothing reads. They have no effect on behaviour. `bug.patch` contains them; `fix.patch` does not touch them.

## biriscv_bh1 -- biRISCV: 8-bit stage of the right shifter takes bit 31 instead of the fill bit

- Unit: ALU, right shifter
- Instructions affected: SRL, SRLI
- File: `core/biriscv_alu.v`, line 133

In the 8-bit stage of the right shifter the lowest of the eight filled-in bits is the previous stage's bit 31 instead of the fill bit.

As planted:

```systemverilog
                shift_right_8_r = {shift_right_fill_r[31:25], shift_right_4_r[31], shift_right_4_r[31:8]};
```

Fixed:

```systemverilog
                shift_right_8_r = {shift_right_fill_r[31:24], shift_right_4_r[31:8]};
```

When it shows: a logical right shift whose amount has bit 3 set and bits 2:0 clear (8 or 24) with rs1[31] = 1. Arithmetic shifts are not affected (the fill bit is the sign).

Example: SRL 0x80000000 by 8: the result is 0x01800000, must be 0x00800000.

## biriscv_bh2 -- biRISCV: MULHSU sign-extends rs2

- Unit: multiplier
- Instructions affected: MULHSU
- File: `core/biriscv_multiplier.v`, line 92

Operand B of MULHSU (signed x unsigned) is sign-extended instead of zero-extended.

As planted:

```systemverilog
        operand_b_r = {opcode_rb_operand_i[31], opcode_rb_operand_i[31:0]};
```

Fixed:

```systemverilog
        operand_b_r = {1'b0, opcode_rb_operand_i[31:0]};
```

When it shows: MULHSU with rs2[31] = 1 and rs1 not zero: the result is the correct upper product minus rs1 (modulo 2^32), i.e. what MULH returns.

Example: MULHSU 1, 0x80000000: the result is 0xffffffff, must be 0.

## biriscv_bh3 -- biRISCV: Divider result cache does not compare the REM/REMU flags

- Unit: divider, repeated-operation result cache
- Instructions affected: REM, REMU
- File: `core/biriscv_divider.v`, line 116

The divider returns its previous result at once when the same operation is asked again with the same operands. The check compares the operands and the DIV/DIVU flags; the REM/REMU flags are missing, so a REMU after a REM (or a REM after a REMU) of the same operand values gets the other one's remainder.

As planted:

```systemverilog
        last_divu_q == inst_divu_w)
```

Fixed:

```systemverilog
        last_divu_q == inst_divu_w &&
        last_rem_q  == inst_rem_w &&
        last_remu_q == inst_remu_w)
```

When it shows: a REMU (REM) starts while the divider's result cache holds a REM (REMU) with the same two operand values, and the signed and the unsigned remainder of these values differ. The cache holds the last division or remainder the divider actually computed. A later division or remainder instruction whose operands and DIV/DIVU flags match it is answered from the cache, without being computed and without changing it; any other one (DIV/DIVU, or REM/REMU with other operands) is computed and replaces it. So in REM, REMU, REM with the same operands only the REMU is wrong, and in REMU, REM, REMU only the REM. The remainders differ only if at least one operand is negative as a signed number, but that is not enough: nothing is wrong when rs2 = 0, when rs1 = rs2, when rs1 >= 0 > rs2 and rs1 < |rs2| (e.g. 1, -2), or when rs1 < 0 < rs2 and rs2 is a power of two dividing rs1 (e.g. -4, 2). The cache is also filled by a REM (REMU) the divider starts but that does not execute, such as one issued in the cycle an interrupt is taken.

Example: REM -7, 2 = -1, then REMU 0xfffffff9, 2: the result is 0xffffffff, must be 1.

## cva6_bh1 -- CVA6: 32-bit arithmetic shift takes its sign from bit 63

- Unit: ALU, shifter
- Instructions affected: SRAW, SRAIW
- File: `core/alu.sv`, line 173

The word shifter's sign bit is rs1[63] instead of rs1[31].

As planted:

```systemverilog
  assign shift_op_a_32        = {shift_arithmetic & shift_op_a[CVA6Cfg.XLEN-1], shift_op_a32};
```

Fixed:

```systemverilog
  assign shift_op_a_32        = {shift_arithmetic & shift_op_a[31], shift_op_a32};
```

When it shows: SRAW/SRAIW with a non-zero shift amount when rs1[31] differs from rs1[63] (possible only when rs1 is not a sign-extended 32-bit value): the upper 32 + shamt bits of the result are copies of rs1[63] instead of rs1[31].

Example: SRAIW 0x0000000080000000 by 4: the result is 0x0000000008000000, must be 0xfffffffff8000000.

## cva6_bh2 -- CVA6: JALR target loses the carry out of bit 0

- Unit: branch unit
- Instructions affected: JALR
- File: `core/branch_unit.sv`, lines 75, 76

The JALR target is computed as {base[VLEN-1:1] + imm[VLEN-1:1], 1'b0} instead of clearing bit 0 of the full sum base + imm.

As planted:

```systemverilog
    if (fu_data_i.operation == ariane_pkg::JALR)
      target_address = {jump_base[CVA6Cfg.VLEN-1:1] + fu_data_i.imm[CVA6Cfg.VLEN-1:1], 1'b0};
```

Fixed:

```systemverilog
    if (fu_data_i.operation == ariane_pkg::JALR) target_address[0] = 1'b0;
```

When it shows: JALR with rs1[0] = 1 and imm[0] = 1: the computed target is 2 bytes short, which always inverts bit 1 of the target. With compressed instructions off (this configuration) the branch unit raises the instruction-address-misaligned exception from target bit 1, so the exception is inverted too: a JALR whose correct target is 4-byte aligned traps instead of jumping, and a JALR whose correct target has bit 1 set jumps to the target - 2 instead of trapping.

Example: rs1 = 0x80000001, imm = 3: the target is 0x80000002 and the JALR raises an instruction-address-misaligned exception; it must jump to 0x80000004. rs1 = 0x80000001, imm = 1: the JALR jumps to 0x80000000; the correct target 0x80000002 is misaligned and must raise the exception.

## cva6_bh3 -- CVA6: Equality flag looks at the low 32 bits only

- Unit: ALU, branch comparison
- Instructions affected: BEQ, BNE
- File: `core/alu.sv`, line 119

The zero flag of the adder, which decides BEQ/BNE, is taken over adder_result[31:0] instead of the whole result.

As planted:

```systemverilog
  assign adder_z_flag       = ~|adder_result[31:0];
```

Fixed:

```systemverilog
  assign adder_z_flag       = ~|adder_result;
```

When it shows: BEQ/BNE with rs1 and rs2 equal in bits [31:0] and different above.

Example: rs1 = 0x0000000100000000, rs2 = 0: BEQ is taken, must not be.

## c910_bh1 -- XuanTie C910 (OpenC910): Unsigned branch comparison ignores bit 63

- Unit: branch/jump unit
- Instructions affected: BLTU, BGEU
- File: `gen_rtl/iu/rtl/ct_iu_bju.v`, line 646

branch_bltu_taken compares bits [62:0] of the operands. BGEU is the inverse of the same signal.

As planted:

```systemverilog
assign branch_bltu_taken = (ex1_pipe2_src0[62:0] < ex1_pipe2_src1[62:0]);
```

Fixed:

```systemverilog
assign branch_bltu_taken = (ex1_pipe2_src0[63:0] < ex1_pipe2_src1[63:0]);
```

When it shows: rs1 and rs2 differ in bit 63 and their low 63 bits compare the other way round: rs1[63] = 1, rs2[63] = 0 and rs1[62:0] < rs2[62:0] (BLTU wrongly taken, BGEU wrongly not taken), or rs1[63] = 0, rs2[63] = 1 and rs1[62:0] >= rs2[62:0] (BLTU wrongly not taken, BGEU wrongly taken). Nothing is visible when the branch offset is 4 (the taken target and the fall-through address are both pc + 4); with any other offset the core continues at the wrong one of pc + offset and pc + 4.

Example: rs1 = 0x8000000000000000, rs2 = 1: BLTU is taken, must not be.

## c910_bh2 -- XuanTie C910 (OpenC910): Upper 32 bits of the store offset copy bit 10 instead of bit 11

- Unit: load/store unit, store address generation
- Instructions affected: SB, SH, SW, SD (also FSH, FSW, FSD)
- File: `gen_rtl/lsu/rtl/ct_lsu_st_ag.v`, line 740

Bits [63:32] of the sign-extended 12-bit store offset are copies of offset bit 10 instead of bit 11; bits [31:12] are right. The floating-point stores use the same address path.

As planted:

```systemverilog
    st_ag_offset[63:32]  <=  {32{idu_lsu_rf_pipe4_offset[10]}};
```

Fixed:

```systemverilog
    st_ag_offset[63:32]  <=  {32{idu_lsu_rf_pipe4_offset[11]}};
```

When it shows: a store with an immediate offset whose 12-bit offset has bits 11 and 10 different (1024..2047 or -2048..-1025): the offset, and with it the virtual address, is off by 2^32 -- the store goes to (or faults at) the address 2^32 below (offsets 1024..2047) or 2^32 above (offsets -2048..-1025) the right one; address bits [31:0] are right. A misaligned store that is split at a 16-byte boundary computes its second part from a correctly extended offset, so only its first part moves.

Example: offset = 0x400 (1024): the offset is extended to 0xffffffff00000400, must be 0x400.

## c910_bh3 -- XuanTie C910 (OpenC910): Upper 32 bits of the MULW result copy product bit 30 instead of bit 31

- Unit: multiplier, result selection
- Instructions affected: MULW (also the vendor instructions MULAW, MULSW, MULAH, MULSH)
- File: `gen_rtl/iu/rtl/ct_iu_mult.v`, line 656

The upper 32 bits of the MULW result are 32 copies of bit 30 of the 32-bit product instead of bit 31; bits [31:0] are right. The XuanTie vendor multiply-accumulate instructions MULAW, MULSW, MULAH and MULSH use the same result selection.

As planted:

```systemverilog
    2'b10  : mult_rbus_ex4_data[63:0] = {{32{mult_ex4_result[30]}},
                                             mult_ex4_result[31:0]};
```

Fixed:

```systemverilog
    2'b10  : mult_rbus_ex4_data[63:0] = {{32{mult_ex4_result[31]}},
                                             mult_ex4_result[31:0]};
```

When it shows: MULW whose 32-bit product has bits 31 and 30 different; for MULAW, MULSW, MULAH and MULSH, when bits 31 and 30 of the 32-bit multiply-accumulate result differ.

Example: MULW 0x40000000, 2: the result is 0x0000000080000000, must be 0xffffffff80000000.

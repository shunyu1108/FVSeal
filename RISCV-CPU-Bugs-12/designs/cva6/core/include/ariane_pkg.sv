// ariane_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// Reproduces declarations of the upstream file of the same name:
// Copyright 2018 ETH Zurich and University of Bologna.
// Copyright and related rights are licensed under the Solderpad Hardware License, Version 0.51
// (http://solderpad.org/licenses/SHL-0.51).
// SPDX-License-Identifier: SHL-0.51
package ariane_pkg;
    import riscv::*;
    import config_pkg::*;

    localparam int unsigned NR_COMMIT_PORTS       = 2;
    localparam int unsigned SCOREBOARD_DEPTH      = 4;
    localparam int unsigned REG_ADDR_SIZE         = 5;
    localparam int unsigned FETCH_FIFO_DEPTH      = 4;
    localparam int unsigned FETCH_ADDR_FIFO_DEPTH = 4;
    localparam int unsigned MHPMCounterNum        = 6;
    localparam bit          INVALIDATE_ON_FLUSH   = 1'b1;
    localparam int unsigned MachineIrq    = 0;
    localparam int unsigned SupervisorIrq = 1;
    localparam int unsigned DEPTH_SPEC   = 4;
    localparam int unsigned DEPTH_COMMIT = 4;
    localparam logic [31:0] OPENHWGROUP_MVENDORID = 32'h0602;
    localparam logic [31:0] ARIANE_MARCHID        = 32'd3;
    localparam logic [31:0] ARIANE_MIMPID         = 32'h0;
    localparam int unsigned FLU_WB    = 0;
    localparam int unsigned STORE_WB  = 1;
    localparam int unsigned LOAD_WB   = 2;
    localparam int unsigned FPU_WB    = 3;
    localparam int unsigned X_WB      = 4;
    localparam int unsigned ACC_WB    = 5;
    localparam int unsigned NumWb     = 6;

    localparam int unsigned LAT_COMP_FP32    = 'd2;
    localparam int unsigned LAT_COMP_FP64    = 'd3;
    localparam int unsigned LAT_COMP_FP16    = 'd1;
    localparam int unsigned LAT_COMP_FP8     = 'd1;
    localparam int unsigned LAT_COMP_FP16ALT = 'd1;
    localparam int unsigned LAT_DIVSQRT      = 'd2;
    localparam int unsigned LAT_NONCOMP      = 'd1;
    localparam int unsigned LAT_CONV         = 'd2;

    localparam mstatus_rv_t SMODE_STATUS_WRITE_MASK_STRUCT = '{
        sd: 1'b0, wpri4b: 23'b0, mpv: 1'b0, gva: 1'b0, wpri4a: 2'b0,
        sxl: 2'b0, uxl: 2'b11, wpri3: 9'b0,
        tsr: 1'b0, tw: 1'b0, tvm: 1'b0, mxr: 1'b1, sum: 1'b1, mprv: 1'b0,
        xs: xs_t'(2'b0), fs: xs_t'(2'b11), mpp: priv_lvl_t'(2'b0), vs: xs_t'(2'b11), spp: 1'b1, mpie: 1'b0,
        ube: 1'b1, spie: 1'b1, wpri1: 1'b0, wpri2: 1'b0, mie: 1'b0, wpri0: 1'b0,
        sie: 1'b1, uie: 1'b0
    };
    localparam logic [63:0] SMODE_STATUS_WRITE_MASK = 64'(SMODE_STATUS_WRITE_MASK_STRUCT);

    localparam hstatus_rv_t HSTATUS_WRITE_MASK_STRUCT = '{
        wpri5: 30'b0, vsxl: 2'b11, wpri4: 9'b0, vtsr: 1'b1, vtw: 1'b1,
        vtvm: 1'b1, wpri3: 2'b0, vgein: 6'b111111, wpri2: 2'b0, hu: 1'b1,
        spvp: 1'b1, spv: 1'b1, gva: 1'b0, vsbe: 1'b1, wpri1: 5'b0
    };
    localparam logic [63:0] HSTATUS_WRITE_MASK = 64'(HSTATUS_WRITE_MASK_STRUCT);

    localparam bit ZERO_TVAL = 1'b0;

    localparam logic [2:0] CauseBreakpoint = 3'd1;
    localparam logic [2:0] CauseTrigger    = 3'd2;
    localparam logic [2:0] CauseRequest    = 3'd3;
    localparam logic [2:0] CauseSingleStep = 3'd4;

    typedef enum logic [5:0] {
        AMO_NONE  = 6'd0,
        AMO_LR    = 6'd1,
        AMO_SC    = 6'd2,
        AMO_SWAP  = 6'd3,
        AMO_ADD   = 6'd4,
        AMO_AND   = 6'd5,
        AMO_OR    = 6'd6,
        AMO_XOR   = 6'd7,
        AMO_MAX   = 6'd8,
        AMO_MIN   = 6'd9,
        AMO_MAXU  = 6'd10,
        AMO_MINU  = 6'd11,
        AMO_CAS1  = 6'd12,
        AMO_CAS2  = 6'd13
    } amo_t;

    typedef enum logic [3:0] {
        NONE      = 4'd0,
        LOAD      = 4'd1,
        STORE     = 4'd2,
        ALU       = 4'd3,
        CTRL_FLOW = 4'd4,
        MULT      = 4'd5,
        CSR       = 4'd6,
        FPU       = 4'd7,
        FPU_VEC   = 4'd8,
        ACCEL     = 4'd9,
        CVXIF     = 4'd10,
        AES       = 4'd12
    } fu_t;

    typedef enum logic [7:0] {
        FU_OP_NONE,
        LB, LH, LW, LD, LBU, LHU, LWU,
        SB, SH, SW, SD,
        FLW, FLD, FLH, FLB, FSW, FSD, FSH, FSB,
        HLV_B, HLV_BU, HLV_H, HLV_HU, HLV_W, HLV_WU, HLV_D,
        HSV_B, HSV_H, HSV_W, HSV_D,
        HLVX_HU, HLVX_WU,
        ADD, SUB, ADDW, SUBW,
        XOR, OR, AND,
        XORL, ORL, ANDL,
        ANDN, ORN, XNOR,
        SLL, SRL, SRA, SLLW, SRLW, SRAW,
        SLTS, SLTU,
        LTS, GES,
        EQ, NE, LT, GE, LTU, GEU,
        SH1ADD, SH2ADD, SH3ADD,
        SH1ADDUW, SH2ADDUW, SH3ADDUW,
        ADDUW,
        CTZ, CTZW, CLZ, CLZW, CPOP, CPOPW,
        MAX, MAXU, MIN, MINU,
        SEXTB, SEXTH, ZEXTH,
        ROL, ROLW, ROR, RORW, RORI, RORIW,
        BCLR, BCLRI, BEXT, BEXTI, BSET, BSETI, BINV, BINVI,
        ORCB, REV8, BREV8, ZIP, UNZIP, XPERM4, XPERM8,
        MUL, MULH, MULHU, MULHSU, MULW,
        DIV, DIVU, DIVW, DIVUW,
        REM, REMU, REMW, REMUW,
        CLMUL, CLMULH, CLMULR,
        FADD, FSUB, FMUL, FDIV, FMIN_MAX, FSQRT, FMADD, FMSUB, FNMSUB, FNMADD,
        FCVT_F2I, FCVT_I2F, FCVT_F2F, FSGNJ, FMV_F2X, FMV_X2F,
        FCMP, FCLASS,
        VLE, VSE,
        CSR_WRITE, CSR_READ, CSR_SET, CSR_CLEAR,
        ECALL, EBREAK, MRET, SRET, DRET, WFI,
        SFENCE_VMA, HFENCE_VVMA, HFENCE_GVMA,
        FENCE, FENCE_I,
        ATOMIC_OP,
        AMO_LRW, AMO_LRD,
        AMO_SCW, AMO_SCD,
        AMO_SWAPW, AMO_SWAPD,
        AMO_ADDW, AMO_ADDD,
        AMO_ANDW, AMO_ANDD,
        AMO_ORW, AMO_ORD,
        AMO_XORW, AMO_XORD,
        AMO_MAXW, AMO_MAXD,
        AMO_MAXWU, AMO_MAXDU,
        AMO_MINW, AMO_MIND,
        AMO_MINWU, AMO_MINDU,
        JALR_FU,
        AES64KS1I, AES64IM, AES64KS2,
        AES64ENCSM, AES64ENCS, AES64DSM, AES64DS,
        AES32ENCSM, AES32ENCS, AES32DSM, AES32DS,
        SHA256SIG0, SHA256SIG1, SHA256SUM0, SHA256SUM1,
        SHA512SIG0, SHA512SIG1, SHA512SUM0, SHA512SUM1,
        SHA512SIG0H, SHA512SIG1H, SHA512SIG0L, SHA512SIG1L,
        SHA512SUM0R, SHA512SUM1R,
        SM4ED, SM4KS, SM3P0, SM3P1,
        AES64ES, AES64ESM,
        AES32ESI, AES32ESMI, AES32DSI, AES32DSMI,
        SLLIUW,
        CZERO_EQZ, CZERO_NEZ,
        PACK, PACK_H, PACK_W,
        VFMIN, VFMAX, VFSGNJ, VFSGNJN, VFSGNJX,
        VFEQ, VFNE, VFLT, VFGE, VFLE, VFGT,
        VFCPKAB_S, VFCPKCD_S, VFCPKAB_D, VFCPKCD_D,
        OFFLOAD
    } fu_op;

    localparam fu_op JALR = JALR_FU;

    typedef enum logic [2:0] {
        NoCF   = 3'd0,
        Branch = 3'd1,
        Jump   = 3'd2,
        JumpR  = 3'd3,
        Return = 3'd4
    } cf_t;

    typedef enum logic [2:0] {
        FE_NONE                  = 3'd0,
        FE_INSTR_ACCESS_FAULT    = 3'd1,
        FE_INSTR_PAGE_FAULT      = 3'd2,
        FE_INSTR_GUEST_PAGE_FAULT= 3'd3
    } frontend_exception_t;

    typedef struct packed {
        logic       valid;
        logic [1:0] saturation_counter;
    } bht_t;

    typedef struct packed {
        logic        valid;
        logic [1:0]  trans_id;
        logic        rs1_from_rd;
        logic        rs2_from_rd;
    } alu_bypass_t;

    typedef struct packed {
        logic         req;
        amo_t         amo_op;
        logic [1:0]   size;
        logic [63:0]  operand_a;
        logic [63:0]  operand_b;
    } amo_req_t;

    typedef struct packed {
        logic         ack;
        logic [63:0]  result;
    } amo_resp_t;

    typedef enum logic [1:0] {
        SINGLE_REQ     = 2'd0,
        CACHE_LINE_REQ = 2'd1
    } ad_req_type_t;

    typedef struct packed {
        logic [63:0] vaddr;
        logic [63:0] paddr;
        logic [63:0] data;
        logic [7:0]  be;
        logic [1:0]  size;
        logic        we;
        amo_t        amo;
        logic        is_amo;
        logic        valid;
    } ad_req_t;

    typedef struct packed {
        logic [63:0] cause;
        logic [63:0] tval;
        logic        valid;
    } exception_t;

    typedef struct packed {
        logic [63:0] pc;
        logic [31:0] instruction;
        logic        valid;
        exception_t  exception;
    } fetch_entry_t;

    typedef struct packed {
        logic [63:0] pc;
        logic [31:0] instruction;
        logic        valid;
        logic [4:0]  rs1;
        logic [4:0]  rs2;
        logic [4:0]  rd;
        logic [63:0] result;
        logic        use_zimm;
        logic [11:0] zimm;
        fu_op        op;
        riscv::rvftype_t rvftype;
    } scoreboard_entry_t;

    typedef struct packed {
        logic        valid;
        logic [63:0] pc;
        logic        taken;
    } bht_prediction_t;

    typedef struct packed {
        logic        valid;
        logic [63:0] target_address;
    } btb_prediction_t;

    typedef struct packed {
        logic        valid;
        logic [63:0] pc;
        logic [63:0] target_address;
    } btb_update_t;

    typedef struct packed {
        logic        valid;
        logic [63:0] pc;
        logic        taken;
    } bht_update_t;

    function automatic logic is_rs1_fpr(input fu_op op);
        return (op inside {FADD, FSUB, FMUL, FDIV, FMIN_MAX, FSQRT,
                           FMADD, FMSUB, FNMSUB, FNMADD,
                           FCVT_F2I, FCVT_F2F, FSGNJ, FMV_F2X, FCMP, FCLASS});
    endfunction

    function automatic logic is_rs2_fpr(input fu_op op);
        return (op inside {FADD, FSUB, FMUL, FDIV, FMIN_MAX,
                           FMADD, FMSUB, FNMSUB, FNMADD,
                           FSGNJ, FCMP, FSW, FSD, FSH, FSB});
    endfunction

    function automatic logic is_imm_fpr(input fu_op op);
        return (op inside {FMADD, FMSUB, FNMSUB, FNMADD});
    endfunction

    function automatic logic is_rd_fpr(input fu_op op);
        return (op inside {FADD, FSUB, FMUL, FDIV, FMIN_MAX, FSQRT,
                           FMADD, FMSUB, FNMSUB, FNMADD,
                           FCVT_I2F, FCVT_F2F, FSGNJ, FMV_X2F,
                           FLW, FLD, FLH, FLB});
    endfunction

    function automatic logic fd_changes_rd_state(input fu_op op);
        return is_rd_fpr(op);
    endfunction

    function automatic logic op_is_branch(input fu_op op);
        return (op inside {EQ, NE, LTS, GES, LTU, GEU});
    endfunction

    function automatic logic is_amo(input fu_op op);
        return (op == ATOMIC_OP);
    endfunction

    function automatic logic [63:0] smode_status_read_mask(input bit dummy);
        return 64'h0;
    endfunction

    function automatic logic [63:0] hs_deleg_interrupts(input bit dummy);
        return 64'h0;
    endfunction

    function automatic logic [63:0] vs_deleg_interrupts(input bit dummy);
        return 64'h0;
    endfunction

    function automatic int unsigned avoid_neg(input int n);
        return (n < 0) ? 0 : unsigned'(n);
    endfunction

    function automatic logic [63:0] sext32to64(input logic [31:0] operand);
        return {{32{operand[31]}}, operand};
    endfunction

    function automatic logic [1:0] extract_transfer_size(input fu_op op);
        unique case (op)
            LD, SD, FLD, FSD, HLV_D, HLV_WU, HSV_D, HLVX_WU: return 2'b11;
            LW, LWU, SW, FLW, FSW, HLV_W, HLV_HU, HSV_W, HLVX_HU: return 2'b10;
            LH, LHU, SH, FLH, FSH, HLV_H, HLV_BU, HSV_H: return 2'b01;
            LB, LBU, SB, FLB, FSB, HLV_B, HSV_B: return 2'b00;
            default: return 2'b11;
        endcase
    endfunction

    function automatic logic [7:0] be_gen(input logic [2:0] addr, input logic [1:0] size);
        unique case (size)
            2'b11: return 8'b1111_1111;
            2'b10: begin
                unique case (addr)
                    3'b000: return 8'b0000_1111;
                    3'b001: return 8'b0001_1110;
                    3'b010: return 8'b0011_1100;
                    3'b011: return 8'b0111_1000;
                    3'b100: return 8'b1111_0000;
                    default: return 8'b0000_0000;
                endcase
            end
            2'b01: begin
                unique case (addr)
                    3'b000: return 8'b0000_0011;
                    3'b001: return 8'b0000_0110;
                    3'b010: return 8'b0000_1100;
                    3'b011: return 8'b0001_1000;
                    3'b100: return 8'b0011_0000;
                    3'b101: return 8'b0110_0000;
                    3'b110: return 8'b1100_0000;
                    default: return 8'b0000_0000;
                endcase
            end
            2'b00: begin
                unique case (addr)
                    3'b000: return 8'b0000_0001;
                    3'b001: return 8'b0000_0010;
                    3'b010: return 8'b0000_0100;
                    3'b011: return 8'b0000_1000;
                    3'b100: return 8'b0001_0000;
                    3'b101: return 8'b0010_0000;
                    3'b110: return 8'b0100_0000;
                    3'b111: return 8'b1000_0000;
                    default: return 8'b0000_0000;
                endcase
            end
            default: return 8'b0000_0000;
        endcase
    endfunction

    function automatic logic [3:0] be_gen_32(input logic [1:0] addr, input logic [1:0] size);
        unique case (size)
            2'b10: return 4'b1111;
            2'b01: begin
                unique case (addr[1])
                    1'b0: return 4'b0011;
                    1'b1: return 4'b1100;
                endcase
            end
            2'b00: begin
                unique case (addr)
                    2'b00: return 4'b0001;
                    2'b01: return 4'b0010;
                    2'b10: return 4'b0100;
                    2'b11: return 4'b1000;
                endcase
            end
            default: return 4'b0000;
        endcase
    endfunction

endpackage

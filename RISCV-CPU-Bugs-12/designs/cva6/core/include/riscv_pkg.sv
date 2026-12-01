// riscv_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// The opcode and exception encodings are the standard RISC-V ones.
// Reproduces declarations of the upstream file of the same name:
// Copyright 2018 ETH Zurich and University of Bologna.
// Copyright and related rights are licensed under the Solderpad Hardware License, Version 0.51
// (http://solderpad.org/licenses/SHL-0.51).
// SPDX-License-Identifier: SHL-0.51
package riscv;

    localparam int unsigned INSTR_ADDR_MISALIGNED  = 0;
    localparam int unsigned INSTR_ACCESS_FAULT     = 1;
    localparam int unsigned ILLEGAL_INSTR          = 2;
    localparam int unsigned BREAKPOINT             = 3;
    localparam int unsigned LD_ADDR_MISALIGNED     = 4;
    localparam int unsigned LD_ACCESS_FAULT        = 5;
    localparam int unsigned ST_ADDR_MISALIGNED     = 6;
    localparam int unsigned ST_ACCESS_FAULT        = 7;
    localparam int unsigned ENV_CALL_UMODE         = 8;
    localparam int unsigned ENV_CALL_SMODE         = 9;
    localparam int unsigned ENV_CALL_VSMODE        = 10;
    localparam int unsigned ENV_CALL_MMODE         = 11;
    localparam int unsigned INSTR_PAGE_FAULT       = 12;
    localparam int unsigned LD_PAGE_FAULT          = 13;
    localparam int unsigned ST_PAGE_FAULT          = 15;
    localparam int unsigned INSTR_GUEST_PAGE_FAULT = 20;
    localparam int unsigned LD_GUEST_PAGE_FAULT    = 21;
    localparam int unsigned VIRTUAL_INSTRUCTION    = 22;
    localparam int unsigned ST_GUEST_PAGE_FAULT    = 23;
    localparam int unsigned DEBUG_REQUEST          = 24;
    localparam int unsigned LOAD_PAGE_FAULT        = 13;
    localparam int unsigned STORE_PAGE_FAULT       = 15;
    localparam int unsigned LOAD_GUEST_PAGE_FAULT  = 21;
    localparam int unsigned STORE_GUEST_PAGE_FAULT = 23;

    localparam int unsigned XLEN = 64;
    localparam int unsigned VLEN = 64;
    localparam logic [1:0] XLEN_64 = 2'd2;
    typedef logic [63:0] xlen_t;

    typedef enum logic [1:0] {
        PRV_U = 2'b00,
        PRV_S = 2'b01,
        PRV_M = 2'b11
    } priv_lvl_t;
    localparam priv_lvl_t PRIV_LVL_M = PRV_M;
    localparam priv_lvl_t PRIV_LVL_S = PRV_S;
    localparam priv_lvl_t PRIV_LVL_U = PRV_U;
    localparam priv_lvl_t PRIV_LVL_HS = priv_lvl_t'(2'b10);

    typedef enum logic [1:0] {
        Off     = 2'b00,
        Initial = 2'b01,
        Clean   = 2'b10,
        Dirty   = 2'b11
    } xs_t;

    localparam int unsigned IRQ_S_SOFT   = 1;
    localparam int unsigned IRQ_VS_SOFT  = 2;
    localparam int unsigned IRQ_M_SOFT   = 3;
    localparam int unsigned IRQ_S_TIMER  = 5;
    localparam int unsigned IRQ_VS_TIMER = 6;
    localparam int unsigned IRQ_M_TIMER  = 7;
    localparam int unsigned IRQ_S_EXT    = 9;
    localparam int unsigned IRQ_VS_EXT   = 10;
    localparam int unsigned IRQ_M_EXT    = 11;
    localparam int unsigned IRQ_HS_EXT   = 12;

    localparam logic [63:0] MIP_SSIP  = 64'(1) << IRQ_S_SOFT;
    localparam logic [63:0] MIP_VSSIP = 64'(1) << IRQ_VS_SOFT;
    localparam logic [63:0] MIP_MSIP  = 64'(1) << IRQ_M_SOFT;
    localparam logic [63:0] MIP_STIP  = 64'(1) << IRQ_S_TIMER;
    localparam logic [63:0] MIP_VSTIP = 64'(1) << IRQ_VS_TIMER;
    localparam logic [63:0] MIP_MTIP  = 64'(1) << IRQ_M_TIMER;
    localparam logic [63:0] MIP_SEIP  = 64'(1) << IRQ_S_EXT;
    localparam logic [63:0] MIP_VSEIP = 64'(1) << IRQ_VS_EXT;
    localparam logic [63:0] MIP_MEIP  = 64'(1) << IRQ_M_EXT;
    localparam logic [63:0] MIP_SGEIP = 64'(1) << IRQ_HS_EXT;

    typedef enum logic [3:0] {
        U_SW_INTERRUPT    = 0,
        S_SW_INTERRUPT    = 1,
        M_SW_INTERRUPT    = 3,
        U_TIMER_INTERRUPT = 4,
        S_TIMER_INTERRUPT = 5,
        M_TIMER_INTERRUPT = 7,
        U_EXT_INTERRUPT   = 8,
        S_EXT_INTERRUPT   = 9,
        M_EXT_INTERRUPT   = 11
    } irq_t;

    localparam logic [6:0] OpcodeLoad     = 7'b0000011;
    localparam logic [6:0] OpcodeLoadFp   = 7'b0000111;
    localparam logic [6:0] OpcodeMiscMem  = 7'b0001111;
    localparam logic [6:0] OpcodeOpImm    = 7'b0010011;
    localparam logic [6:0] OpcodeAuipc    = 7'b0010111;
    localparam logic [6:0] OpcodeOpImm32  = 7'b0011011;
    localparam logic [6:0] OpcodeStore    = 7'b0100011;
    localparam logic [6:0] OpcodeStoreFp  = 7'b0100111;
    localparam logic [6:0] OpcodeAmo      = 7'b0101111;
    localparam logic [6:0] OpcodeOp       = 7'b0110011;
    localparam logic [6:0] OpcodeLui      = 7'b0110111;
    localparam logic [6:0] OpcodeOp32     = 7'b0111011;
    localparam logic [6:0] OpcodeMadd     = 7'b1000011;
    localparam logic [6:0] OpcodeMsub     = 7'b1000111;
    localparam logic [6:0] OpcodeNmsub    = 7'b1001011;
    localparam logic [6:0] OpcodeNmadd    = 7'b1001111;
    localparam logic [6:0] OpcodeOpFp     = 7'b1010011;
    localparam logic [6:0] OpcodeBranch   = 7'b1100011;
    localparam logic [6:0] OpcodeJalr     = 7'b1100111;
    localparam logic [6:0] OpcodeJal      = 7'b1101111;
    localparam logic [6:0] OpcodeSystem   = 7'b1110011;

    localparam logic [1:0] OpcodeC0 = 2'b00;
    localparam logic [1:0] OpcodeC1 = 2'b01;
    localparam logic [1:0] OpcodeC2 = 2'b10;
    localparam logic [2:0] OpcodeC0Addi4spn = 3'b000;
    localparam logic [2:0] OpcodeC0Fld      = 3'b001;
    localparam logic [2:0] OpcodeC0Lw       = 3'b010;
    localparam logic [2:0] OpcodeC0Ld       = 3'b011;
    localparam logic [2:0] OpcodeC0Zcb      = 3'b100;
    localparam logic [2:0] OpcodeC0Fsd      = 3'b101;
    localparam logic [2:0] OpcodeC0Sw       = 3'b110;
    localparam logic [2:0] OpcodeC0Sd       = 3'b111;
    localparam logic [2:0] OpcodeC1Addi             = 3'b000;
    localparam logic [2:0] OpcodeC1Jal              = 3'b001;
    localparam logic [2:0] OpcodeC1Addiw            = 3'b001;
    localparam logic [2:0] OpcodeC1Li               = 3'b010;
    localparam logic [2:0] OpcodeC1LuiAddi16sp      = 3'b011;
    localparam logic [2:0] OpcodeC1MiscAlu          = 3'b100;
    localparam logic [2:0] OpcodeC1J                = 3'b101;
    localparam logic [2:0] OpcodeC1Beqz             = 3'b110;
    localparam logic [2:0] OpcodeC1Bnez             = 3'b111;
    localparam logic [2:0] OpcodeC2Slli             = 3'b000;
    localparam logic [2:0] OpcodeC2Fldsp            = 3'b001;
    localparam logic [2:0] OpcodeC2Lwsp             = 3'b010;
    localparam logic [2:0] OpcodeC2Ldsp             = 3'b011;
    localparam logic [2:0] OpcodeC2JalrMvAdd        = 3'b100;
    localparam logic [2:0] OpcodeC2Fsdsp            = 3'b101;
    localparam logic [2:0] OpcodeC2Swsp             = 3'b110;
    localparam logic [2:0] OpcodeC2Sdsp             = 3'b111;

    typedef struct packed {
        logic [31:25] funct7;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic [14:12] funct3;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } rtype_t;

    typedef struct packed {
        logic [31:20] imm;
        logic [19:15] rs1;
        logic [14:12] funct3;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } itype_t;

    typedef struct packed {
        logic [31:25] imm5;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic [14:12] funct3;
        logic [11:7]  imm0;
        logic [6:0]   opcode;
    } stype_t;
    typedef stype_t btype_t;
    typedef stype_t sbtype_t;

    typedef struct packed {
        logic [31:12] imm;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } utype_t;
    typedef utype_t jtype_t;
    typedef utype_t ujtype_t;

    typedef struct packed {
        logic [31:30] funct2;
        logic [29:25] vecfltop;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic         repl;
        logic [1:0]   vfmt;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } rvftype_t;

    typedef struct packed {
        logic [31:27] rs3;
        logic [26:25] funct2;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic [14:12] rm;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } r4type_t;

    typedef struct packed {
        logic [31:27] funct5;
        logic [26:25] fmt;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic [14:12] rm;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } rftype_t;

    typedef struct packed {
        logic [31:27] funct5;
        logic         aq;
        logic         rl;
        logic [24:20] rs2;
        logic [19:15] rs1;
        logic [14:12] funct3;
        logic [11:7]  rd;
        logic [6:0]   opcode;
    } atype_t;

    typedef union packed {
        logic [31:0] instr;
        rtype_t      rtype;
        itype_t      itype;
        stype_t      stype;
        sbtype_t     sbtype;
        utype_t      utype;
        rvftype_t    rvftype;
        r4type_t     r4type;
        rftype_t     rftype;
        atype_t      atype;
    } instruction_t;

    typedef struct packed {
        logic [31:15] reserved;
        logic [6:0]  fprec;
        logic [2:0]  frm;
        logic [4:0]  fflags;
    } fcsr_t;

    typedef struct packed {
        logic [1:0]   rw;
        priv_lvl_t    priv_lvl;
        logic [7:0]   reg_addr;
    } csr_decode_t;

    typedef struct packed {
        logic [11:0]  address;
        csr_decode_t  csr_decode;
    } csr_t;

    localparam logic [11:0] CSR_FFLAGS              = 12'h001;
    localparam logic [11:0] CSR_FRM                 = 12'h002;
    localparam logic [11:0] CSR_FCSR                = 12'h003;
    localparam logic [11:0] CSR_FTRAN               = 12'h800;
    localparam logic [11:0] CSR_JVT                 = 12'h017;
    localparam logic [11:0] CSR_DCSR                = 12'h7B0;
    localparam logic [11:0] CSR_DPC                 = 12'h7B1;
    localparam logic [11:0] CSR_DSCRATCH0           = 12'h7B2;
    localparam logic [11:0] CSR_DSCRATCH1           = 12'h7B3;
    localparam logic [11:0] CSR_TSELECT             = 12'h7A0;
    localparam logic [11:0] CSR_TDATA1              = 12'h7A1;
    localparam logic [11:0] CSR_TDATA2              = 12'h7A2;
    localparam logic [11:0] CSR_TDATA3              = 12'h7A3;
    localparam logic [11:0] CSR_TINFO               = 12'h7A4;
    localparam logic [11:0] CSR_SCONTEXT            = 12'h7AA;
    localparam logic [11:0] CSR_SSTATUS             = 12'h100;
    localparam logic [11:0] CSR_SIE                 = 12'h104;
    localparam logic [11:0] CSR_STVEC               = 12'h105;
    localparam logic [11:0] CSR_SCOUNTEREN          = 12'h106;
    localparam logic [11:0] CSR_SENVCFG             = 12'h10A;
    localparam logic [11:0] CSR_SSCRATCH            = 12'h140;
    localparam logic [11:0] CSR_SEPC                = 12'h141;
    localparam logic [11:0] CSR_SCAUSE              = 12'h142;
    localparam logic [11:0] CSR_STVAL               = 12'h143;
    localparam logic [11:0] CSR_SIP                 = 12'h144;
    localparam logic [11:0] CSR_SATP                = 12'h180;
    localparam logic [11:0] CSR_VSSTATUS            = 12'h200;
    localparam logic [11:0] CSR_VSIE                = 12'h204;
    localparam logic [11:0] CSR_VSTVEC              = 12'h205;
    localparam logic [11:0] CSR_VSSCRATCH           = 12'h240;
    localparam logic [11:0] CSR_VSEPC               = 12'h241;
    localparam logic [11:0] CSR_VSCAUSE             = 12'h242;
    localparam logic [11:0] CSR_VSTVAL              = 12'h243;
    localparam logic [11:0] CSR_VSIP                = 12'h244;
    localparam logic [11:0] CSR_VSATP               = 12'h280;
    localparam logic [11:0] CSR_HSTATUS             = 12'h600;
    localparam logic [11:0] CSR_HEDELEG             = 12'h602;
    localparam logic [11:0] CSR_HIDELEG             = 12'h603;
    localparam logic [11:0] CSR_HIE                 = 12'h604;
    localparam logic [11:0] CSR_HIP                 = 12'h644;
    localparam logic [11:0] CSR_HVIP                = 12'h645;
    localparam logic [11:0] CSR_MHPM_COUNTER_3      = 12'hB03;
    localparam logic [11:0] CSR_MHPM_COUNTER_3H     = 12'hB83;
    localparam logic [11:0] CSR_HPM_COUNTER_3       = 12'hC03;
    localparam logic [11:0] CSR_HPM_COUNTER_3H      = 12'hC83;
    localparam logic [11:0] CSR_MHPM_EVENT_3        = 12'h323;
    localparam logic [11:0] CSR_MVENDORID            = 12'hF11;
    localparam logic [11:0] CSR_MARCHID              = 12'hF12;
    localparam logic [11:0] CSR_MIMPID               = 12'hF13;
    localparam logic [11:0] CSR_MHARTID              = 12'hF14;
    localparam logic [11:0] CSR_MCONFIGPTR           = 12'hF15;
    localparam logic [11:0] CSR_MSTATUS              = 12'h300;
    localparam logic [11:0] CSR_MISA                 = 12'h301;
    localparam logic [11:0] CSR_MEDELEG              = 12'h302;
    localparam logic [11:0] CSR_MIDELEG              = 12'h303;
    localparam logic [11:0] CSR_MIE                  = 12'h304;
    localparam logic [11:0] CSR_MTVEC                = 12'h305;
    localparam logic [11:0] CSR_MCOUNTEREN           = 12'h306;
    localparam logic [11:0] CSR_MENVCFG              = 12'h30A;
    localparam logic [11:0] CSR_MSTATUSH             = 12'h310;
    localparam logic [11:0] CSR_MENVCFGH             = 12'h31A;
    localparam logic [11:0] CSR_MCOUNTINHIBIT        = 12'h320;
    localparam logic [11:0] CSR_MHPM_EVENT_4         = 12'h324;
    localparam logic [11:0] CSR_MHPM_EVENT_5         = 12'h325;
    localparam logic [11:0] CSR_MHPM_EVENT_6         = 12'h326;
    localparam logic [11:0] CSR_MHPM_EVENT_7         = 12'h327;
    localparam logic [11:0] CSR_MHPM_EVENT_8         = 12'h328;
    localparam logic [11:0] CSR_MHPM_EVENT_9         = 12'h329;
    localparam logic [11:0] CSR_MHPM_EVENT_10        = 12'h32A;
    localparam logic [11:0] CSR_MHPM_EVENT_11        = 12'h32B;
    localparam logic [11:0] CSR_MHPM_EVENT_12        = 12'h32C;
    localparam logic [11:0] CSR_MHPM_EVENT_13        = 12'h32D;
    localparam logic [11:0] CSR_MHPM_EVENT_14        = 12'h32E;
    localparam logic [11:0] CSR_MHPM_EVENT_15        = 12'h32F;
    localparam logic [11:0] CSR_MHPM_EVENT_16        = 12'h330;
    localparam logic [11:0] CSR_MHPM_EVENT_17        = 12'h331;
    localparam logic [11:0] CSR_MHPM_EVENT_18        = 12'h332;
    localparam logic [11:0] CSR_MHPM_EVENT_19        = 12'h333;
    localparam logic [11:0] CSR_MHPM_EVENT_20        = 12'h334;
    localparam logic [11:0] CSR_MHPM_EVENT_21        = 12'h335;
    localparam logic [11:0] CSR_MHPM_EVENT_22        = 12'h336;
    localparam logic [11:0] CSR_MHPM_EVENT_23        = 12'h337;
    localparam logic [11:0] CSR_MHPM_EVENT_24        = 12'h338;
    localparam logic [11:0] CSR_MHPM_EVENT_25        = 12'h339;
    localparam logic [11:0] CSR_MHPM_EVENT_26        = 12'h33A;
    localparam logic [11:0] CSR_MHPM_EVENT_27        = 12'h33B;
    localparam logic [11:0] CSR_MHPM_EVENT_28        = 12'h33C;
    localparam logic [11:0] CSR_MHPM_EVENT_29        = 12'h33D;
    localparam logic [11:0] CSR_MHPM_EVENT_30        = 12'h33E;
    localparam logic [11:0] CSR_MHPM_EVENT_31        = 12'h33F;
    localparam logic [11:0] CSR_MSCRATCH             = 12'h340;
    localparam logic [11:0] CSR_MEPC                 = 12'h341;
    localparam logic [11:0] CSR_MCAUSE               = 12'h342;
    localparam logic [11:0] CSR_MTVAL                = 12'h343;
    localparam logic [11:0] CSR_MIP                  = 12'h344;
    localparam logic [11:0] CSR_MTINST               = 12'h34A;
    localparam logic [11:0] CSR_MTVAL2               = 12'h34B;
    localparam logic [11:0] CSR_PMPCFG0              = 12'h3A0;
    localparam logic [11:0] CSR_PMPCFG1              = 12'h3A1;
    localparam logic [11:0] CSR_PMPCFG2              = 12'h3A2;
    localparam logic [11:0] CSR_PMPCFG3              = 12'h3A3;
    localparam logic [11:0] CSR_PMPCFG4              = 12'h3A4;
    localparam logic [11:0] CSR_PMPCFG5              = 12'h3A5;
    localparam logic [11:0] CSR_PMPCFG6              = 12'h3A6;
    localparam logic [11:0] CSR_PMPCFG7              = 12'h3A7;
    localparam logic [11:0] CSR_PMPCFG8              = 12'h3A8;
    localparam logic [11:0] CSR_PMPCFG9              = 12'h3A9;
    localparam logic [11:0] CSR_PMPCFG10             = 12'h3AA;
    localparam logic [11:0] CSR_PMPCFG11             = 12'h3AB;
    localparam logic [11:0] CSR_PMPCFG12             = 12'h3AC;
    localparam logic [11:0] CSR_PMPCFG13             = 12'h3AD;
    localparam logic [11:0] CSR_PMPCFG14             = 12'h3AE;
    localparam logic [11:0] CSR_PMPCFG15             = 12'h3AF;
    localparam logic [11:0] CSR_PMPADDR0             = 12'h3B0;
    localparam logic [11:0] CSR_PMPADDR1             = 12'h3B1;
    localparam logic [11:0] CSR_PMPADDR2             = 12'h3B2;
    localparam logic [11:0] CSR_PMPADDR3             = 12'h3B3;
    localparam logic [11:0] CSR_PMPADDR4             = 12'h3B4;
    localparam logic [11:0] CSR_PMPADDR5             = 12'h3B5;
    localparam logic [11:0] CSR_PMPADDR6             = 12'h3B6;
    localparam logic [11:0] CSR_PMPADDR7             = 12'h3B7;
    localparam logic [11:0] CSR_PMPADDR8             = 12'h3B8;
    localparam logic [11:0] CSR_PMPADDR9             = 12'h3B9;
    localparam logic [11:0] CSR_PMPADDR10            = 12'h3BA;
    localparam logic [11:0] CSR_PMPADDR11            = 12'h3BB;
    localparam logic [11:0] CSR_PMPADDR12            = 12'h3BC;
    localparam logic [11:0] CSR_PMPADDR13            = 12'h3BD;
    localparam logic [11:0] CSR_PMPADDR14            = 12'h3BE;
    localparam logic [11:0] CSR_PMPADDR15            = 12'h3BF;
    localparam logic [11:0] CSR_PMPADDR16            = 12'h3C0;
    localparam logic [11:0] CSR_PMPADDR17            = 12'h3C1;
    localparam logic [11:0] CSR_PMPADDR18            = 12'h3C2;
    localparam logic [11:0] CSR_PMPADDR19            = 12'h3C3;
    localparam logic [11:0] CSR_PMPADDR20            = 12'h3C4;
    localparam logic [11:0] CSR_PMPADDR21            = 12'h3C5;
    localparam logic [11:0] CSR_PMPADDR22            = 12'h3C6;
    localparam logic [11:0] CSR_PMPADDR23            = 12'h3C7;
    localparam logic [11:0] CSR_PMPADDR24            = 12'h3C8;
    localparam logic [11:0] CSR_PMPADDR25            = 12'h3C9;
    localparam logic [11:0] CSR_PMPADDR26            = 12'h3CA;
    localparam logic [11:0] CSR_PMPADDR27            = 12'h3CB;
    localparam logic [11:0] CSR_PMPADDR28            = 12'h3CC;
    localparam logic [11:0] CSR_PMPADDR29            = 12'h3CD;
    localparam logic [11:0] CSR_PMPADDR30            = 12'h3CE;
    localparam logic [11:0] CSR_PMPADDR31            = 12'h3CF;
    localparam logic [11:0] CSR_PMPADDR32            = 12'h3D0;
    localparam logic [11:0] CSR_PMPADDR33            = 12'h3D1;
    localparam logic [11:0] CSR_PMPADDR34            = 12'h3D2;
    localparam logic [11:0] CSR_PMPADDR35            = 12'h3D3;
    localparam logic [11:0] CSR_PMPADDR36            = 12'h3D4;
    localparam logic [11:0] CSR_PMPADDR37            = 12'h3D5;
    localparam logic [11:0] CSR_PMPADDR38            = 12'h3D6;
    localparam logic [11:0] CSR_PMPADDR39            = 12'h3D7;
    localparam logic [11:0] CSR_PMPADDR40            = 12'h3D8;
    localparam logic [11:0] CSR_PMPADDR41            = 12'h3D9;
    localparam logic [11:0] CSR_PMPADDR42            = 12'h3DA;
    localparam logic [11:0] CSR_PMPADDR43            = 12'h3DB;
    localparam logic [11:0] CSR_PMPADDR44            = 12'h3DC;
    localparam logic [11:0] CSR_PMPADDR45            = 12'h3DD;
    localparam logic [11:0] CSR_PMPADDR46            = 12'h3DE;
    localparam logic [11:0] CSR_PMPADDR47            = 12'h3DF;
    localparam logic [11:0] CSR_PMPADDR48            = 12'h3E0;
    localparam logic [11:0] CSR_PMPADDR49            = 12'h3E1;
    localparam logic [11:0] CSR_PMPADDR50            = 12'h3E2;
    localparam logic [11:0] CSR_PMPADDR51            = 12'h3E3;
    localparam logic [11:0] CSR_PMPADDR52            = 12'h3E4;
    localparam logic [11:0] CSR_PMPADDR53            = 12'h3E5;
    localparam logic [11:0] CSR_PMPADDR54            = 12'h3E6;
    localparam logic [11:0] CSR_PMPADDR55            = 12'h3E7;
    localparam logic [11:0] CSR_PMPADDR56            = 12'h3E8;
    localparam logic [11:0] CSR_PMPADDR57            = 12'h3E9;
    localparam logic [11:0] CSR_PMPADDR58            = 12'h3EA;
    localparam logic [11:0] CSR_PMPADDR59            = 12'h3EB;
    localparam logic [11:0] CSR_PMPADDR60            = 12'h3EC;
    localparam logic [11:0] CSR_PMPADDR61            = 12'h3ED;
    localparam logic [11:0] CSR_PMPADDR62            = 12'h3EE;
    localparam logic [11:0] CSR_PMPADDR63            = 12'h3EF;
    localparam logic [11:0] CSR_MHPM_COUNTER_4       = 12'hB04;
    localparam logic [11:0] CSR_MHPM_COUNTER_5       = 12'hB05;
    localparam logic [11:0] CSR_MHPM_COUNTER_6       = 12'hB06;
    localparam logic [11:0] CSR_MHPM_COUNTER_7       = 12'hB07;
    localparam logic [11:0] CSR_MHPM_COUNTER_8       = 12'hB08;
    localparam logic [11:0] CSR_MHPM_COUNTER_9       = 12'hB09;
    localparam logic [11:0] CSR_MHPM_COUNTER_10      = 12'hB0A;
    localparam logic [11:0] CSR_MHPM_COUNTER_11      = 12'hB0B;
    localparam logic [11:0] CSR_MHPM_COUNTER_12      = 12'hB0C;
    localparam logic [11:0] CSR_MHPM_COUNTER_13      = 12'hB0D;
    localparam logic [11:0] CSR_MHPM_COUNTER_14      = 12'hB0E;
    localparam logic [11:0] CSR_MHPM_COUNTER_15      = 12'hB0F;
    localparam logic [11:0] CSR_MHPM_COUNTER_16      = 12'hB10;
    localparam logic [11:0] CSR_MHPM_COUNTER_17      = 12'hB11;
    localparam logic [11:0] CSR_MHPM_COUNTER_18      = 12'hB12;
    localparam logic [11:0] CSR_MHPM_COUNTER_19      = 12'hB13;
    localparam logic [11:0] CSR_MHPM_COUNTER_20      = 12'hB14;
    localparam logic [11:0] CSR_MHPM_COUNTER_21      = 12'hB15;
    localparam logic [11:0] CSR_MHPM_COUNTER_22      = 12'hB16;
    localparam logic [11:0] CSR_MHPM_COUNTER_23      = 12'hB17;
    localparam logic [11:0] CSR_MHPM_COUNTER_24      = 12'hB18;
    localparam logic [11:0] CSR_MHPM_COUNTER_25      = 12'hB19;
    localparam logic [11:0] CSR_MHPM_COUNTER_26      = 12'hB1A;
    localparam logic [11:0] CSR_MHPM_COUNTER_27      = 12'hB1B;
    localparam logic [11:0] CSR_MHPM_COUNTER_28      = 12'hB1C;
    localparam logic [11:0] CSR_MHPM_COUNTER_29      = 12'hB1D;
    localparam logic [11:0] CSR_MHPM_COUNTER_30      = 12'hB1E;
    localparam logic [11:0] CSR_MHPM_COUNTER_31      = 12'hB1F;
    localparam logic [11:0] CSR_MCYCLE               = 12'hB00;
    localparam logic [11:0] CSR_MINSTRET             = 12'hB02;
    localparam logic [11:0] CSR_MCYCLEH              = 12'hB80;
    localparam logic [11:0] CSR_MINSTRETH            = 12'hB82;
    localparam logic [11:0] CSR_MHPM_COUNTER_4H      = 12'hB84;
    localparam logic [11:0] CSR_MHPM_COUNTER_5H      = 12'hB85;
    localparam logic [11:0] CSR_MHPM_COUNTER_6H      = 12'hB86;
    localparam logic [11:0] CSR_MHPM_COUNTER_7H      = 12'hB87;
    localparam logic [11:0] CSR_MHPM_COUNTER_8H      = 12'hB88;
    localparam logic [11:0] CSR_MHPM_COUNTER_9H      = 12'hB89;
    localparam logic [11:0] CSR_MHPM_COUNTER_10H     = 12'hB8A;
    localparam logic [11:0] CSR_MHPM_COUNTER_11H     = 12'hB8B;
    localparam logic [11:0] CSR_MHPM_COUNTER_12H     = 12'hB8C;
    localparam logic [11:0] CSR_MHPM_COUNTER_13H     = 12'hB8D;
    localparam logic [11:0] CSR_MHPM_COUNTER_14H     = 12'hB8E;
    localparam logic [11:0] CSR_MHPM_COUNTER_15H     = 12'hB8F;
    localparam logic [11:0] CSR_MHPM_COUNTER_16H     = 12'hB90;
    localparam logic [11:0] CSR_MHPM_COUNTER_17H     = 12'hB91;
    localparam logic [11:0] CSR_MHPM_COUNTER_18H     = 12'hB92;
    localparam logic [11:0] CSR_MHPM_COUNTER_19H     = 12'hB93;
    localparam logic [11:0] CSR_MHPM_COUNTER_20H     = 12'hB94;
    localparam logic [11:0] CSR_MHPM_COUNTER_21H     = 12'hB95;
    localparam logic [11:0] CSR_MHPM_COUNTER_22H     = 12'hB96;
    localparam logic [11:0] CSR_MHPM_COUNTER_23H     = 12'hB97;
    localparam logic [11:0] CSR_MHPM_COUNTER_24H     = 12'hB98;
    localparam logic [11:0] CSR_MHPM_COUNTER_25H     = 12'hB99;
    localparam logic [11:0] CSR_MHPM_COUNTER_26H     = 12'hB9A;
    localparam logic [11:0] CSR_MHPM_COUNTER_27H     = 12'hB9B;
    localparam logic [11:0] CSR_MHPM_COUNTER_28H     = 12'hB9C;
    localparam logic [11:0] CSR_MHPM_COUNTER_29H     = 12'hB9D;
    localparam logic [11:0] CSR_MHPM_COUNTER_30H     = 12'hB9E;
    localparam logic [11:0] CSR_MHPM_COUNTER_31H     = 12'hB9F;
    localparam logic [11:0] CSR_CYCLE                = 12'hC00;
    localparam logic [11:0] CSR_TIME                 = 12'hC01;
    localparam logic [11:0] CSR_INSTRET              = 12'hC02;
    localparam logic [11:0] CSR_HPM_COUNTER_4        = 12'hC04;
    localparam logic [11:0] CSR_HPM_COUNTER_5        = 12'hC05;
    localparam logic [11:0] CSR_HPM_COUNTER_6        = 12'hC06;
    localparam logic [11:0] CSR_HPM_COUNTER_7        = 12'hC07;
    localparam logic [11:0] CSR_HPM_COUNTER_8        = 12'hC08;
    localparam logic [11:0] CSR_HPM_COUNTER_9        = 12'hC09;
    localparam logic [11:0] CSR_HPM_COUNTER_10       = 12'hC0A;
    localparam logic [11:0] CSR_HPM_COUNTER_11       = 12'hC0B;
    localparam logic [11:0] CSR_HPM_COUNTER_12       = 12'hC0C;
    localparam logic [11:0] CSR_HPM_COUNTER_13       = 12'hC0D;
    localparam logic [11:0] CSR_HPM_COUNTER_14       = 12'hC0E;
    localparam logic [11:0] CSR_HPM_COUNTER_15       = 12'hC0F;
    localparam logic [11:0] CSR_HPM_COUNTER_16       = 12'hC10;
    localparam logic [11:0] CSR_HPM_COUNTER_17       = 12'hC11;
    localparam logic [11:0] CSR_HPM_COUNTER_18       = 12'hC12;
    localparam logic [11:0] CSR_HPM_COUNTER_19       = 12'hC13;
    localparam logic [11:0] CSR_HPM_COUNTER_20       = 12'hC14;
    localparam logic [11:0] CSR_HPM_COUNTER_21       = 12'hC15;
    localparam logic [11:0] CSR_HPM_COUNTER_22       = 12'hC16;
    localparam logic [11:0] CSR_HPM_COUNTER_23       = 12'hC17;
    localparam logic [11:0] CSR_HPM_COUNTER_24       = 12'hC18;
    localparam logic [11:0] CSR_HPM_COUNTER_25       = 12'hC19;
    localparam logic [11:0] CSR_HPM_COUNTER_26       = 12'hC1A;
    localparam logic [11:0] CSR_HPM_COUNTER_27       = 12'hC1B;
    localparam logic [11:0] CSR_HPM_COUNTER_28       = 12'hC1C;
    localparam logic [11:0] CSR_HPM_COUNTER_29       = 12'hC1D;
    localparam logic [11:0] CSR_HPM_COUNTER_30       = 12'hC1E;
    localparam logic [11:0] CSR_HPM_COUNTER_31       = 12'hC1F;
    localparam logic [11:0] CSR_CYCLEH               = 12'hC80;
    localparam logic [11:0] CSR_INSTRETH             = 12'hC82;
    localparam logic [11:0] CSR_HPM_COUNTER_4H       = 12'hC84;
    localparam logic [11:0] CSR_HPM_COUNTER_5H       = 12'hC85;
    localparam logic [11:0] CSR_HPM_COUNTER_6H       = 12'hC86;
    localparam logic [11:0] CSR_HPM_COUNTER_7H       = 12'hC87;
    localparam logic [11:0] CSR_HPM_COUNTER_8H       = 12'hC88;
    localparam logic [11:0] CSR_HPM_COUNTER_9H       = 12'hC89;
    localparam logic [11:0] CSR_HPM_COUNTER_10H      = 12'hC8A;
    localparam logic [11:0] CSR_HPM_COUNTER_11H      = 12'hC8B;
    localparam logic [11:0] CSR_HPM_COUNTER_12H      = 12'hC8C;
    localparam logic [11:0] CSR_HPM_COUNTER_13H      = 12'hC8D;
    localparam logic [11:0] CSR_HPM_COUNTER_14H      = 12'hC8E;
    localparam logic [11:0] CSR_HPM_COUNTER_15H      = 12'hC8F;
    localparam logic [11:0] CSR_HPM_COUNTER_16H      = 12'hC90;
    localparam logic [11:0] CSR_HPM_COUNTER_17H      = 12'hC91;
    localparam logic [11:0] CSR_HPM_COUNTER_18H      = 12'hC92;
    localparam logic [11:0] CSR_HPM_COUNTER_19H      = 12'hC93;
    localparam logic [11:0] CSR_HPM_COUNTER_20H      = 12'hC94;
    localparam logic [11:0] CSR_HPM_COUNTER_21H      = 12'hC95;
    localparam logic [11:0] CSR_HPM_COUNTER_22H      = 12'hC96;
    localparam logic [11:0] CSR_HPM_COUNTER_23H      = 12'hC97;
    localparam logic [11:0] CSR_HPM_COUNTER_24H      = 12'hC98;
    localparam logic [11:0] CSR_HPM_COUNTER_25H      = 12'hC99;
    localparam logic [11:0] CSR_HPM_COUNTER_26H      = 12'hC9A;
    localparam logic [11:0] CSR_HPM_COUNTER_27H      = 12'hC9B;
    localparam logic [11:0] CSR_HPM_COUNTER_28H      = 12'hC9C;
    localparam logic [11:0] CSR_HPM_COUNTER_29H      = 12'hC9D;
    localparam logic [11:0] CSR_HPM_COUNTER_30H      = 12'hC9E;
    localparam logic [11:0] CSR_HPM_COUNTER_31H      = 12'hC9F;
    localparam logic [11:0] CSR_HCOUNTEREN           = 12'h606;
    localparam logic [11:0] CSR_HGEIE                = 12'h607;
    localparam logic [11:0] CSR_HENVCFG              = 12'h60A;
    localparam logic [11:0] CSR_HENVCFGH             = 12'h61A;
    localparam logic [11:0] CSR_HTVAL                = 12'h643;
    localparam logic [11:0] CSR_HTINST               = 12'h64A;
    localparam logic [11:0] CSR_HGATP                = 12'h680;
    localparam logic [11:0] CSR_HGEIP                = 12'hE12;

    localparam logic [11:0] CSR_ICACHE               = 12'h700;
    localparam logic [11:0] CSR_DCACHE               = 12'h701;
    localparam logic [11:0] CSR_ACC_CONS              = 12'h702;

    localparam logic [31:0] READ_64_PSEUDOINSTRUCTION = 32'h00003000;
    localparam logic [31:0] READ_32_PSEUDOINSTRUCTION = 32'h00002000;
    localparam logic [2:0]  ACCESS_READ              = 3'b001;
    localparam logic [2:0]  ACCESS_WRITE             = 3'b010;
    localparam logic [2:0]  ACCESS_EXEC              = 3'b100;

    typedef struct packed {
        logic         sd;
        logic [22:0]  wpri4b;
        logic         mpv;
        logic         gva;
        logic [1:0]   wpri4a;
        logic [1:0]   sxl;
        logic [1:0]   uxl;
        logic [8:0]   wpri3;
        logic         tsr;
        logic         tw;
        logic         tvm;
        logic         mxr;
        logic         sum;
        logic         mprv;
        xs_t          xs;
        xs_t          fs;
        priv_lvl_t    mpp;
        xs_t          vs;
        logic         spp;
        logic         mpie;
        logic         ube;
        logic         spie;
        logic         wpri1;
        logic         wpri2;
        logic         mie;
        logic         wpri0;
        logic         sie;
        logic         uie;
    } mstatus_rv_t;

    typedef struct packed {
        logic [29:0] wpri5;
        logic [1:0]  vsxl;
        logic [8:0]  wpri4;
        logic        vtsr;
        logic        vtw;
        logic        vtvm;
        logic [1:0]  wpri3;
        logic [5:0]  vgein;
        logic [1:0]  wpri2;
        logic        hu;
        logic        spvp;
        logic        spv;
        logic        gva;
        logic        vsbe;
        logic [4:0]  wpri1;
    } hstatus_rv_t;

    typedef struct packed {
        logic [3:0]    xdebugver;
        logic [11:0]   zero2;
        logic          ebreakvs;
        logic          ebreakvu;
        logic          ebreakm;
        logic          zero1;
        logic          ebreaks;
        logic          ebreaku;
        logic          stepie;
        logic          stopcount;
        logic          stoptime;
        logic [2:0]    cause;
        logic          v;
        logic          mprven;
        logic          nmip;
        logic          step;
        priv_lvl_t     prv;
    } dcsr_t;

    function automatic csr_t convert_vs_access_csr(input csr_t in_csr, input logic v);
        return in_csr;
    endfunction

    typedef enum logic [1:0] {
        OFF   = 2'b00,
        TOR   = 2'b01,
        NA4   = 2'b10,
        NAPOT = 2'b11
    } pmp_addr_mode_t;

    typedef struct packed {
        logic x;
        logic w;
        logic r;
    } pmp_access_t;

    typedef struct packed {
        logic           locked;
        logic [1:0]     reserved;
        pmp_addr_mode_t addr_mode;
        pmp_access_t    access_type;
    } pmpcfg_t;

    typedef struct packed {
        logic [63:0] pc;
        logic [31:0] instr;
    } scoreboard_entry_t;

endpackage

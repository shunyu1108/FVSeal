// cva6_config_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// The configuration: RV64 with M and A, S and U modes; compressed instructions, F, D, B, H,
// V and Zkn off; single issue (SuperscalarEn 0, NrIssuePorts 1, NrALUs 1); 32-bit fetch.
// Reproduces declarations of upstream core/include/config_pkg.sv:
// Copyright 2023 Thales DIS France SAS
// Licensed under the Solderpad Hardware Licence, Version 2.0 (https://solderpad.org/licenses/).
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.0
// It replaces the upstream configuration packages core/include/cv*_config_pkg.sv:
// Copyright 2021 Thales DIS design services SAS
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.0
package cva6_config_pkg;

    typedef enum logic [3:0] {
        NO_CACHE      = 0,
        WB_DCACHE     = 1,
        WT_DCACHE     = 2,
        HPDCACHE_WB   = 3,
        WT            = 4,
        HPDCACHE_WT   = 5,
        HPDCACHE_WT_WB= 6,
        WB            = 7
    } cache_type_t;

    typedef enum logic [1:0] {
        COPRO_NONE  = 0,
        COPRO_CVXIF = 1
    } copro_type_t;

    typedef enum logic [1:0] {
        BHT    = 0,
        BTB    = 1,
        PH_BHT = 2
    } bpu_type_t;

    typedef enum logic [1:0] {
        NOC_TYPE_AXI4_ATOP = 0,
        NOC_TYPE_AXI4      = 1
    } noc_type_t;

    typedef enum logic [3:0] {
        ModeOff  = 4'h0,
        ModeSv32 = 4'h1,
        ModeSv39 = 4'h8,
        ModeSv48 = 4'h9,
        ModeSv57 = 4'ha,
        ModeSv64 = 4'hb
    } satp_mode_t;
    typedef satp_mode_t vm_mode_t;

    localparam int unsigned CVA6ConfigXlen        = 64;
    localparam int unsigned CVA6ConfigNrCommitPorts = 2;
    localparam int unsigned CVA6ConfigNrScoreboardEntries = 4;

    typedef struct packed {
        int unsigned XLEN;
        int unsigned VLEN;
        int unsigned PLEN;
        int unsigned GPLEN;
        bit          IS_XLEN32;
        bit          IS_XLEN64;
        int unsigned XLEN_ALIGN_BYTES;
        int unsigned ASID_WIDTH;
        int unsigned VMID_WIDTH;

        bit          FpgaEn;
        bit          FpgaAlteraEn;
        bit          TechnoCut;
        bit          SuperscalarEn;
        int unsigned NrCommitPorts;
        int unsigned NrIssuePorts;
        bit          SpeculativeSb;
        int unsigned NrALUs;
        bit          ALUBypass;
        int unsigned NrLoadPipeRegs;
        int unsigned NrStorePipeRegs;

        int unsigned AxiAddrWidth;
        int unsigned AxiDataWidth;
        int unsigned AxiIdWidth;
        int unsigned AxiUserWidth;
        int unsigned MEM_TID_WIDTH;
        int unsigned MemTidWidth;
        int unsigned NrLoadBufEntries;
        bit          AxiBurstWriteEn;

        bit          RVF;
        bit          RVD;
        bit          XF16;
        bit          XF16ALT;
        bit          XF8;
        bit          XFVec;
        bit          RVA;
        bit          RVB;
        bit          ZKN;
        bit          RVV;
        bit          RVC;
        bit          RVH;
        bit          RVS;
        bit          RVU;
        bit          RVZCB;
        bit          RVZCMT;
        bit          RVZCMP;
        bit          RVZiCond;
        bit          RVZicntr;
        bit          RVZihpm;
        bit          CvxifEn;
        copro_type_t CoproType;
        bit          SoftwareInterruptEn;
        bit          FpPresent;
        bit          NSX;
        int unsigned FLen;
        bit          RVFVec;
        bit          XF16Vec;
        bit          XF16ALTVec;
        bit          XF8Vec;

        int unsigned NR_SB_ENTRIES;
        int unsigned NrScoreboardEntries;
        int unsigned TRANS_ID_BITS;
        int unsigned NrRgprPorts;
        int unsigned NrWbPorts;
        bit          EnableAccelerator;
        bit          PerfCounterEn;
        bit          MmuPresent;

        logic [63:0] HaltAddress;
        logic [63:0] ExceptionAddress;
        int unsigned RASDepth;
        int unsigned BTBEntries;
        bpu_type_t   BPType;
        int unsigned BHTEntries;
        int unsigned BHTHist;
        logic [63:0] DmBaseAddress;
        bit          TvalEn;
        bit          DirectVecOnly;
        bit          DebugEn;
        bit          SDTRIG;
        bit          Mcontrol6;
        bit          Icount;
        bit          Etrigger;
        bit          Itrigger;

        int unsigned NrPMPEntries;
        logic [63:0][63:0] PMPCfgRstVal;
        logic [63:0][63:0] PMPAddrRstVal;
        bit          [63:0] PMPEntryReadOnly;
        bit          PMPNapotEn;
        int unsigned PmpEntries;

        noc_type_t   NOCType;
        int unsigned NrNonIdempotentRules;
        logic [63:0] NonIdempotentAddrBase;
        logic [63:0] NonIdempotentLength;
        int unsigned NrExecuteRegionRules;
        logic [63:0] ExecuteRegionAddrBase;
        logic [63:0] ExecuteRegionLength;
        int unsigned NrCachedRegionRules;
        logic [63:0] CachedRegionAddrBase;
        logic [63:0] CachedRegionLength;
        int unsigned MaxOutstandingStores;
        bit          NonIdemPotenceEn;

        int unsigned ICACHE_SET_ASSOC;
        int unsigned ICACHE_SET_ASSOC_WIDTH;
        int unsigned ICACHE_INDEX_WIDTH;
        int unsigned ICACHE_TAG_WIDTH;
        int unsigned ICACHE_LINE_WIDTH;
        int unsigned ICACHE_USER_LINE_WIDTH;
        int unsigned IcacheByteSize;
        int unsigned IcacheSetAssoc;
        int unsigned IcacheLineWidth;
        cache_type_t DCacheType;
        int unsigned DcacheIdWidth;
        int unsigned DCACHE_SET_ASSOC;
        int unsigned DCACHE_SET_ASSOC_WIDTH;
        int unsigned DCACHE_INDEX_WIDTH;
        int unsigned DCACHE_TAG_WIDTH;
        int unsigned DCACHE_LINE_WIDTH;
        int unsigned DCACHE_USER_LINE_WIDTH;
        int unsigned DCACHE_USER_WIDTH;
        int unsigned DCACHE_OFFSET_WIDTH;
        int unsigned DCACHE_NUM_WORDS;
        int unsigned DCACHE_MAX_TX;
        int unsigned DcacheByteSize;
        int unsigned DcacheSetAssoc;
        int unsigned DcacheLineWidth;
        bit          DcacheFlushOnFence;
        bit          DcacheInvalidateOnFlush;
        bit          DATA_USER_EN;
        int unsigned WtDcacheWbufDepth;

        int unsigned FETCH_USER_WIDTH;
        bit          FETCH_USER_EN;
        int unsigned FetchUserWidth;
        bit          FetchUserEn;
        bit          AXI_USER_EN;
        bit          DataUserEn;
        int unsigned DataUserWidth;
        int unsigned FETCH_WIDTH;
        int unsigned FETCH_ALIGN_BITS;
        int unsigned INSTR_PER_FETCH;
        int unsigned LOG2_INSTR_PER_FETCH;
        int unsigned NrReqPipeRegs;

        int unsigned ModeW;
        int unsigned ASIDW;
        int unsigned VMIDW;
        int unsigned PPNW;
        int unsigned GPPNW;
        satp_mode_t  MODE_SV;
        int unsigned SV;
        int unsigned SVX;
        int unsigned InstrTlbEntries;
        int unsigned DataTlbEntries;
        bit          UseSharedTlb;
        bit          SvnapotEn;
        int unsigned SharedTlbDepth;
        int unsigned VpnLen;
        int unsigned PtLevels;

        int unsigned X_NUM_RS;
        int unsigned X_ID_WIDTH;
        int unsigned X_RFR_WIDTH;
        int unsigned X_RFW_WIDTH;
        int unsigned X_NUM_HARTS;
        int unsigned X_HARTID_WIDTH;
        bit          X_DUALREAD;
        bit          X_DUALWRITE;
        bit          X_ISSUE_REGISTER_SPLIT;

        bit          RenameEn;
        bit          IrqProp;
        bit          RvfiTrace;
    } cva6_cfg_t;

    typedef cva6_cfg_t cva6_user_cfg_t;

    localparam cva6_cfg_t cva6_cfg = '{
        XLEN: 64, VLEN: 64, PLEN: 56, GPLEN: 41,
        IS_XLEN32: 1'b0, IS_XLEN64: 1'b1,
        XLEN_ALIGN_BYTES: 3, ASID_WIDTH: 16, VMID_WIDTH: 14,

        FpgaEn: 1'b0, FpgaAlteraEn: 1'b0, TechnoCut: 1'b0,
        SuperscalarEn: 1'b0, NrCommitPorts: 2, NrIssuePorts: 1,
        SpeculativeSb: 1'b0, NrALUs: 1, ALUBypass: 1'b0,
        NrLoadPipeRegs: 0, NrStorePipeRegs: 0,

        AxiAddrWidth: 64, AxiDataWidth: 64, AxiIdWidth: 4, AxiUserWidth: 32,
        MEM_TID_WIDTH: 2, MemTidWidth: 2, NrLoadBufEntries: 2,
        AxiBurstWriteEn: 1'b0,

        RVF: 1'b0, RVD: 1'b0, XF16: 1'b0, XF16ALT: 1'b0, XF8: 1'b0, XFVec: 1'b0,
        RVA: 1'b1, RVB: 1'b0, ZKN: 1'b0, RVV: 1'b0, RVC: 1'b0, RVH: 1'b0,
        RVS: 1'b1, RVU: 1'b1, RVZCB: 1'b0, RVZCMT: 1'b0, RVZCMP: 1'b0,
        RVZiCond: 1'b0, RVZicntr: 1'b0, RVZihpm: 1'b0,
        CvxifEn: 1'b0, CoproType: COPRO_NONE, SoftwareInterruptEn: 1'b1,
        FpPresent: 1'b0, NSX: 1'b0, FLen: 64,
        RVFVec: 1'b0, XF16Vec: 1'b0, XF16ALTVec: 1'b0, XF8Vec: 1'b0,

        NR_SB_ENTRIES: 4, NrScoreboardEntries: 4, TRANS_ID_BITS: 2,
        NrRgprPorts: 2, NrWbPorts: 6,
        EnableAccelerator: 1'b0, PerfCounterEn: 1'b0, MmuPresent: 1'b1,

        HaltAddress: 64'h800, ExceptionAddress: 64'h808,
        RASDepth: 2, BTBEntries: 0, BPType: BHT, BHTEntries: 32, BHTHist: 3,
        DmBaseAddress: 64'h0, TvalEn: 1'b0, DirectVecOnly: 1'b0,
        DebugEn: 1'b0, SDTRIG: 1'b0,
        Mcontrol6: 1'b0, Icount: 1'b0, Etrigger: 1'b0, Itrigger: 1'b0,

        NrPMPEntries: 8, PMPCfgRstVal: '{default: 64'h0}, PMPAddrRstVal: '{default: 64'h0},
        PMPEntryReadOnly: 64'h0, PMPNapotEn: 1'b0, PmpEntries: 0,

        NOCType: NOC_TYPE_AXI4, NrNonIdempotentRules: 0,
        NonIdempotentAddrBase: 64'h0, NonIdempotentLength: 64'h0,
        NrExecuteRegionRules: 0, ExecuteRegionAddrBase: 64'h0, ExecuteRegionLength: 64'h0,
        NrCachedRegionRules: 0, CachedRegionAddrBase: 64'h0, CachedRegionLength: 64'h0,
        MaxOutstandingStores: 7, NonIdemPotenceEn: 1'b0,

        ICACHE_SET_ASSOC: 2, ICACHE_SET_ASSOC_WIDTH: 1,
        ICACHE_INDEX_WIDTH: 10, ICACHE_TAG_WIDTH: 46,
        ICACHE_LINE_WIDTH: 128, ICACHE_USER_LINE_WIDTH: 4,
        IcacheByteSize: 2048, IcacheSetAssoc: 2, IcacheLineWidth: 128,
        DCacheType: WB, DcacheIdWidth: 1,
        DCACHE_SET_ASSOC: 8, DCACHE_SET_ASSOC_WIDTH: 3,
        DCACHE_INDEX_WIDTH: 12, DCACHE_TAG_WIDTH: 44,
        DCACHE_LINE_WIDTH: 128, DCACHE_USER_LINE_WIDTH: 4, DCACHE_USER_WIDTH: 32,
        DCACHE_OFFSET_WIDTH: 4, DCACHE_NUM_WORDS: 256, DCACHE_MAX_TX: 4,
        DcacheByteSize: 32768, DcacheSetAssoc: 8, DcacheLineWidth: 128,
        DcacheFlushOnFence: 1'b0, DcacheInvalidateOnFlush: 1'b0,
        DATA_USER_EN: 1'b0, WtDcacheWbufDepth: 2,

        FETCH_USER_WIDTH: 32, FETCH_USER_EN: 1'b0,
        FetchUserWidth: 32, FetchUserEn: 1'b0,
        AXI_USER_EN: 1'b0, DataUserEn: 1'b0, DataUserWidth: 32,
        FETCH_WIDTH: 32, FETCH_ALIGN_BITS: 2,
        INSTR_PER_FETCH: 1, LOG2_INSTR_PER_FETCH: 1, NrReqPipeRegs: 0,

        ModeW: 4, ASIDW: 16, VMIDW: 14, PPNW: 44, GPPNW: 29,
        MODE_SV: ModeSv39, SV: 39, SVX: 41,
        InstrTlbEntries: 2, DataTlbEntries: 2,
        UseSharedTlb: 1'b0, SvnapotEn: 1'b0, SharedTlbDepth: 64,
        VpnLen: 27, PtLevels: 3,

        X_NUM_RS: 2, X_ID_WIDTH: 2, X_RFR_WIDTH: 64, X_RFW_WIDTH: 64,
        X_NUM_HARTS: 1, X_HARTID_WIDTH: 64,
        X_DUALREAD: 1'b0, X_DUALWRITE: 1'b0, X_ISSUE_REGISTER_SPLIT: 1'b0,

        RenameEn: 1'b0, IrqProp: 1'b0, RvfiTrace: 1'b0
    };

    localparam cva6_cfg_t cva6_cfg_empty = cva6_cfg;

    function automatic logic is_inside_nonidempotent_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return 1'b0;
    endfunction

    function automatic logic is_inside_cacheable_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return 1'b1;
    endfunction

    function automatic logic is_inside_execute_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return 1'b1;
    endfunction

endpackage

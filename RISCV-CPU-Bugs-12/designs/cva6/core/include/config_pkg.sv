// config_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// Reproduces declarations of upstream core/include/config_pkg.sv:
// Copyright 2023 Thales DIS France SAS
// Licensed under the Solderpad Hardware Licence, Version 2.0 (https://solderpad.org/licenses/).
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.0
package config_pkg;
    import cva6_config_pkg::*;
    export cva6_config_pkg::*;

    typedef cva6_config_pkg::cva6_user_cfg_t cva6_user_cfg_t;
    typedef cva6_config_pkg::cva6_cfg_t      cva6_cfg_t;
    typedef cva6_config_pkg::cache_type_t    cache_type_t;
    typedef cva6_config_pkg::copro_type_t    copro_type_t;
    typedef cva6_config_pkg::bpu_type_t      bpu_type_t;
    typedef cva6_config_pkg::noc_type_t      noc_type_t;
    typedef cva6_config_pkg::satp_mode_t     satp_mode_t;
    typedef cva6_config_pkg::vm_mode_t       vm_mode_t;

    localparam int unsigned NRET = 1;
    localparam int unsigned ILEN = 32;

    localparam cva6_config_pkg::cva6_cfg_t cva6_cfg = cva6_config_pkg::cva6_cfg;
    localparam cva6_config_pkg::cva6_cfg_t cva6_cfg_empty = cva6_config_pkg::cva6_cfg_empty;

    localparam ModeOff  = cva6_config_pkg::ModeOff;
    localparam ModeSv32 = cva6_config_pkg::ModeSv32;
    localparam ModeSv39 = cva6_config_pkg::ModeSv39;
    localparam ModeSv48 = cva6_config_pkg::ModeSv48;
    localparam ModeSv57 = cva6_config_pkg::ModeSv57;
    localparam ModeSv64 = cva6_config_pkg::ModeSv64;

    localparam NO_CACHE    = cva6_config_pkg::NO_CACHE;
    localparam WB_DCACHE   = cva6_config_pkg::WB_DCACHE;
    localparam WT_DCACHE   = cva6_config_pkg::WT_DCACHE;
    localparam HPDCACHE_WB = cva6_config_pkg::HPDCACHE_WB;
    localparam WT          = cva6_config_pkg::WT;
    localparam WB          = cva6_config_pkg::WB; 
    localparam HPDCACHE_WT = cva6_config_pkg::HPDCACHE_WT;
    localparam HPDCACHE_WT_WB = cva6_config_pkg::HPDCACHE_WT_WB;

    localparam COPRO_NONE = cva6_config_pkg::COPRO_NONE;
    localparam BHT = cva6_config_pkg::BHT;
    localparam PH_BHT = cva6_config_pkg::PH_BHT;
    localparam NOC_TYPE_AXI4_ATOP = cva6_config_pkg::NOC_TYPE_AXI4_ATOP;

    function automatic logic is_inside_nonidempotent_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return cva6_config_pkg::is_inside_nonidempotent_regions(cfg, address);
    endfunction

    function automatic logic is_inside_cacheable_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return cva6_config_pkg::is_inside_cacheable_regions(cfg, address);
    endfunction

    function automatic logic is_inside_execute_regions(
        input cva6_cfg_t cfg,
        input logic [63:0] address
    );
        return cva6_config_pkg::is_inside_execute_regions(cfg, address);
    endfunction

endpackage

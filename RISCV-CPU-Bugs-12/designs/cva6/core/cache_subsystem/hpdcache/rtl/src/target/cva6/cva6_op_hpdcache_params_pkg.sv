// cva6_op_hpdcache_params_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// Every cache parameter is zero except the victim selection.
// Replaces the upstream file of the same name:
// Copyright 2023 CEA*
// *Commissariat a l'Energie Atomique et aux Energies Alternatives (CEA)
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
package hpdcache_params_pkg;
    import hpdcache_pkg::*;
    import cva6_config_pkg::*;

    
    localparam hpdcache_pkg::hpdcache_user_cfg_t HPDCACHE_CFG = '{
        victimSel: hpdcache_pkg::HPDCACHE_VICTIM_RANDOM,
        default: '0
    };

endpackage

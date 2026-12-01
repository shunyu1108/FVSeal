// build_config_pkg.sv -- written locally, not the upstream CVA6 file: a reduced package so that CVA6
// compiles stand-alone with one fixed configuration.
// build_config passes the configuration of cva6_config_pkg through unchanged.
// SPDX-License-Identifier: SHL-0.51
package build_config_pkg;

  function automatic config_pkg::cva6_cfg_t build_config(
      config_pkg::cva6_user_cfg_t CVA6Cfg
  );
      return CVA6Cfg;
  endfunction

endpackage

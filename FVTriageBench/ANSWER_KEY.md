# FVTriageBench — answer key

> **WARNING / SPOILER**
>
> This file holds the answers to all 250 cases: whether each one is broken in the RTL or
> in an assertion, the defect category, the target assertions, and the reasoning behind
> the design decisions.
>
> **If you are going to solve this benchmark, close this file now.** Reading it
> invalidates your results.
>
> What a solver should read is `common/README_task.md`, or the `README.md` inside any
> `task/<id>/`.

## Master table — case01–case50

| case | dut | bug_file | GT | category | mp_kind | spec | pair | cex | shallow |
|---|---|---|---|---|---|---|---|---|---|
| case01 | prim_arbiter_fixed | prim_arbiter_fixed.sv | DUT | arbitration_priority_inversion | - | - | - | 1 | Y |
| case02 | prim_count | prim_count.sv | DUT | counter_saturation_limit_swap | - | - | - | 3 | - |
| case03 | prim_fifo_sync | prim_fifo_sync_cnt.sv | DUT | depth_calculation_off_by_one | - | - | A | 10 | - |
| case04 | prim_arbiter_fixed | prim_arbiter_fixed.sv | SVA | sva_temporal_operator | - | - | - | 2 | Y |
| case05 | prim_count | prim_count.sv | SVA | sva_bit_range_mismatch | - | - | A | 2 | Y |
| case06 | prim_fifo_sync | prim_fifo_sync.sv | SVA | sva_missing_guard_term | - | - | B | 2 | Y |
| case07 | prim_fifo_sync | prim_fifo_sync.sv | DUT | missing_reset_gating | - | - | B | 1 | Y |
| case08 | prim_arbiter_fixed | prim_arbiter_fixed.sv | DUT | inverted_ready_gating | - | - | - | 1 | Y |
| case09 | prim_arbiter_ppc | prim_leading_one_ppc.sv | DUT | onehot_generation_broken | - | - | - | 1 | Y |
| case10 | prim_arbiter_tree | prim_arbiter_tree.sv | DUT | round_robin_pointer_off_by_one | - | - | - | 2 | Y |
| case11 | prim_arbiter_tree | prim_arbiter_tree.sv | DUT | valid_o_wrong_source | - | - | - | 3 | - |
| case12 | prim_count | prim_count.sv | DUT | clear_forwards_wrong_value | - | - | - | 2 | Y |
| case13 | prim_packer | prim_packer.sv | DUT | accumulator_width_truncation | - | - | - | 3 | - |
| case14 | prim_diff_decode | prim_diff_decode.sv | DUT | inverted_sigint_gating | - | - | - | 1 | Y |
| case15 | prim_arbiter_tree | prim_arbiter_tree.sv | SVA | sva_past_depth_mismatch | - | - | - | 2 | Y |
| case16 | prim_arbiter_ppc | prim_arbiter_ppc.sv | SVA | sva_wrong_signal_referenced | - | - | - | 2 | Y |
| case17 | prim_packer | prim_packer.sv | SVA | sva_unbounded_to_fixed_delay | - | - | - | 3 | - |
| case18 | prim_diff_decode | prim_diff_decode.sv | SVA | sva_wrong_signal_referenced | - | - | - | 2 | Y |
| case19 | rom_ctrl_fsm | rom_ctrl_fsm.sv | DUT | wrong_last_flag_source | - | - | - | 19 | - |
| case20 | rom_ctrl_fsm | rom_ctrl_fsm.sv | DUT | counter_valid_relation_broken | - | - | - | 10 | - |
| case21 | csrng_cmd_stage | csrng_cmd_stage.sv | DUT | error_state_not_sticky | - | - | - | 4 | - |
| case22 | hmac_core | hmac_core.sv | DUT | illegal_sel_rdata_value | - | - | - | 12 | - |
| case23 | csrng_cmd_stage | csrng_cmd_stage.sv | SVA | sva_wrong_state_referenced | - | - | - | 13 | - |
| case24 | hmac_core | hmac_core.sv | SVA | sva_wrong_selector_referenced | - | - | - | 1 | Y |
| case25 | rom_ctrl_fsm | rom_ctrl_fsm.sv | SVA | sva_temporal_operator | - | - | - | 11 | - |
| case26 | csrng_cmd_stage | csrng_cmd_stage.sv | SVA | sva_next_state_vs_current_state | - | - | - | 2 | Y |
| case27 | prim_diff_decode | prim_diff_decode.sv | DUT | crossed_edge_detector_drivers | swap | - | - | 2 | Y |
| case28 | prim_alert_sender | prim_alert_sender.sv | DUT | crossed_differential_ack_inputs | swap | - | - | 6 | - |
| case29 | prim_esc_receiver | prim_esc_receiver.sv | DUT | crossed_differential_esc_inputs | swap | - | - | 2 | Y |
| case30 | rom_ctrl_fsm | rom_ctrl_fsm.sv + rom_ctrl_counter.sv | DUT | top_of_rom_boundary_mismatch | cross_module | - | - | 18 | - |
| case31 | prim_arbiter_fixed | prim_arbiter_fixed.sv | SVA | sva_grant_assumed_registered | same_source | - | - | 2 | Y |
| case32 | prim_diff_decode | prim_diff_decode.sv | SVA | sva_consequent_negation_dropped | same_source | - | - | 2 | Y |
| case33 | prim_esc_receiver | prim_esc_receiver.sv | SVA | sva_response_timed_one_cycle_early | same_source | - | - | 3 | - |
| case34 | prim_alert_sender | prim_alert_sender.sv | SVA | sva_handshake_assumed_combinational | same_source | - | - | 1 | Y |
| case35 | rom_ctrl_fsm | rom_ctrl_fsm.sv | SVA | sva_contradicts_spec_done_reporting | - | Y | - | 30 | - |
| case36 | csrng_cmd_stage | csrng_cmd_stage.sv | SVA | sva_contradicts_spec_genbits_handshake | - | Y | - | 1 | Y |
| case37 | hmac_core | hmac_core.sv | SVA | sva_contradicts_spec_opad_message_length | - | Y | - | 12 | - |
| case38 | prim_lfsr | prim_lfsr.sv | DUT | lfsr_polynomial_coefficient_flipped | - | - | - | 3 | - |
| case39 | prim_esc_receiver | prim_esc_receiver.sv | DUT | wrong_fsm_reset_state | - | - | - | 5 | - |
| case40 | prim_lfsr | prim_lfsr.sv | SVA | sva_wrong_state_output_slice | - | - | - | 2 | Y |
| case41 | prim_max_tree | prim_max_tree.sv | DUT | tree_node_comparison_reversed | - | - | - | 1 | Y |
| case42 | prim_max_tree | prim_max_tree.sv | SVA | sva_reference_model_computes_min | - | - | - | 1 | Y |
| case43 | prim_sum_tree | prim_sum_tree.sv | SVA | sva_wrong_operand_in_sum_invariant | - | - | - | 1 | Y |
| case44 | prim_mubi4_sync | prim_mubi4_sync.sv | DUT | mubi_encoding_corrupted_on_sync_path | - | - | - | 4 | - |
| case45 | prim_mubi4_sync | prim_mubi4_sync.sv | SVA | sva_wrong_mubi_constant | - | - | - | 4 | - |
| case46 | prim_onehot_check | prim_onehot_check.sv | SVA | sva_onehot_condition_inverted | - | - | - | 1 | Y |
| case47 | prim_reg_cdc_arb | prim_reg_cdc_arb.sv | DUT | src_dst_arbitration_broken | - | - | - | 2 | Y |
| case48 | prim_reg_cdc_arb | prim_reg_cdc_arb.sv | SVA | sva_wrong_side_qualifier | - | - | - | 4 | - |
| case49 | prim_sum_tree | prim_sum_tree.sv | DUT | tree_node_operand_dropped | - | - | - | 1 | Y |
| case50 | prim_esc_sender | prim_esc_sender.sv | SVA | sva_state_transition_timed_early | - | - | - | 3 | - |


## Master table — case51–case100

| case | dut | GT | category | target assertion | edits | multipoint | cex_cycle | shallow | collateral |
|---|---|---|---|---|---|---|---|---|---|
| case51 | sysrst_ctrl_detect | **DUT** | debounce_counter_off_by_one | `EnterDetectSt_A` | 1 | — | 3 | — | 3 |
| case52 | sysrst_ctrl_detect | **SVA** | sva_counter_bound_off_by_one | `EnterDetectSt_A` | 1 | — | 3 | — | 0 |
| case53 | tlul_adapter_sram | **DUT** | response_valid_escapes_request_guard | `DValidNeedsReqFifoRValid_A` | 1 | — | 3 | — | 0 |
| case54 | edn_ack_sm | **SVA** | sva_stability_checked_same_cycle | `AckSmErrorStStable_A` | 1 | — | 2 | yes | 0 |
| case55 | usbdev_linkstate | **DUT** | fsm_reaches_unused_encoding | `LincInacStateValid_A` | 1 | — | 3010 | — | 0 |
| case56 | usbdev_linkstate | **SVA** | sva_legal_set_member_dropped | `LinkRstStateValid_A` | 1 | — | 12 | — | 0 |
| case57 | usbdev_linkstate | **SVA** | sva_legal_set_member_dropped | `LincInacStateValid_A` | 1 | — | 3010 | — | 0 |
| case58 | tlul_adapter_sram | **SVA** | sva_implication_reversed | `DValidNeedsReqFifoRValid_A` | 1 | — | 2 | yes | 0 |
| case59 | sysrst_ctrl_detect | **SVA** | sva_disable_qualifier_dropped | `DisabledIdleSt_A + DisabledNoDetection_A` | 2 | same_source | 2 | yes | 0 |
| case60 | sysrst_ctrl_detect | **DUT** | counter_clear_ineffective | `CntClr_A` | 1 | — | 3 | — | 0 |
| case61 | sysrst_ctrl_detect | **DUT** | detect_output_dropped_in_stable_state | `DetectedOut_A` | 1 | — | 4 | — | 0 |
| case62 | tlul_sram_byte | **DUT** | byte_write_skips_read_phase | `ByteAccessStateChange_A` | 1 | — | 2 | yes | 0 |
| case63 | tlul_sram_byte | **SVA** | sva_error_qualifier_dropped | `ByteAccessStateChange_A` | 1 | — | 2 | yes | 0 |
| case64 | tlul_sram_byte | **DUT** | read_response_does_not_advance_fsm | `ReadCompleteStateChange_A` | 1 | — | 3 | — | 0 |
| case65 | keymgr_ctrl | **DUT** | unsafe_default_stage_selection | `StageDisableSel_A` | 1 | — | 2 | yes | 0 |
| case66 | keymgr_ctrl | **SVA** | sva_wrong_qualifier_signal | `StageDisableSel_A` | 1 | — | 17 | — | 0 |
| case67 | keymgr_ctrl | **DUT** | illegal_command_selects_live_stage | `InitLegalCommands_A` | 1 | — | 13 | — | 1 |
| case68 | keymgr_ctrl | **SVA** | sva_wrong_state_qualifier | `InitLegalCommands_A` | 1 | — | 18 | — | 0 |
| case69 | usbdev_linkstate | **DUT** | fsm_reaches_unused_encoding | `LinkStateValid_A` | 1 | — | 8 | — | 0 |
| case70 | usbdev_linkstate | **SVA** | sva_legal_set_member_dropped | `LinkStateValid_A` | 1 | — | 9 | — | 0 |
| case71 | sysrst_ctrl_detect | **DUT** | idle_state_ignores_trigger_event | `EnterDebounceSt_A` | 1 | — | 2 | yes | 0 |
| case72 | lc_ctrl_signal_decode | **DUT** | unsafe_default_for_debug_enable | `SignalsAreOffWhenNotEnabled_A` | 1 | — | 2 | yes | 0 |
| case73 | lc_ctrl_signal_decode | **SVA** | sva_enable_qualifier_inverted | `SignalsAreOffWhenNotEnabled_A` | 1 | — | 2 | yes | 0 |
| case74 | lc_ctrl_fsm | **DUT** | clk_bypass_allowed_in_prod | `NoClkBypInProdStates_A` | 1 | — | 4 | — | 0 |
| case75 | lc_ctrl_fsm | **SVA** | sva_stickiness_inverted | `EscStaysOnOnceAsserted_A + ClkBypStaysOnOnceAsserted_A` | 2 | same_source | 4 | — | 0 |
| case76 | aes_sel_buf_chk | **DUT** | selector_checker_accepts_illegal_value | `AesMux2SelValid` | 1 | — | 1 | yes | 0 |
| case77 | aes_sel_buf_chk | **SVA** | sva_error_guard_inverted | `AesMux2SelValid` | 1 | — | 1 | yes | 0 |
| case78 | aes_control_fsm | **DUT** | cipher_op_error_detector_disabled | `AesCiphOpValid` | 1 | — | 1 | yes | 0 |
| case79 | aes_control_fsm | **SVA** | sva_error_guard_inverted | `AesCiphOpValid` | 1 | — | 1 | yes | 0 |
| case80 | lc_ctrl_fsm | **DUT** | nvm_rma_self_latch_removed | `NvmRmaStaysOnOnceAsserted_A` | 1 | — | 11 | — | 0 |
| case81 | lc_ctrl_fsm | **SVA** | sva_stickiness_inverted | `NvmRmaStaysOnOnceAsserted_A` | 1 | — | 11 | — | 0 |
| case82 | tlul_sram_byte | **DUT** | wrong_next_state | `ReadCompleteStateChange_A` | 1 | — | 3 | — | 0 |
| case83 | edn_main_sm | **SVA** | over_broad_antecedent | `ErrorStStable_A` | 1 | — | 3 | — | 0 |
| case84 | keymgr_ctrl | **DUT** | disable_command_selects_live_stage | `GeneralLegalCommands_A` | 1 | — | 18 | — | 1 |
| case85 | keymgr_ctrl | **SVA** | sva_command_qualifier_negated | `GeneralLegalCommands_A` | 1 | — | 18 | — | 0 |
| case86 | lc_ctrl_fsm | **DUT** | terminal_escalate_state_escapable | `SecCmCFITerminal2_A` | 1 | — | 3 | — | 1 |
| case87 | lc_ctrl_fsm | **SVA** | sva_terminal_successor_set_narrowed | `SecCmCFITerminal0_A + SecCmCFITerminal1_A` | 2 | same_source | 5 | — | 0 |
| case88 | aes_control_fsm | **DUT** | incomplete_error_signalling | `AesControlStateValid` | 1 | — | 2 | yes | 0 |
| case89 | aes_control_fsm | **SVA** | incomplete_state_set | `AesControlStateValid` | 1 | — | 3 | — | 0 |
| case90 | lc_ctrl_signal_decode | **DUT** | missing_default_deassert | `SignalsAreOffWhenNotEnabled_A` | 1 | — | 2 | yes | 0 |
| case91 | lc_ctrl_signal_decode | **SVA** | inverted_polarity | `SignalsAreOffWhenNotEnabled_A` | 2 | same_source | 2 | yes | 0 |
| case92 | lc_ctrl_signal_decode | **DUT** | missing_assignment | `FsmInScrap_A` | 1 | — | 2 | yes | 0 |
| case93 | lc_ctrl_signal_decode | **SVA** | over_broad_antecedent | `FsmInScrap_A` | 1 | — | 2 | yes | 0 |
| case94 | edn_ack_sm | **DUT** | wrong_next_state | `FpvSecCmErrorStEscalate_A` | 1 | — | 6 | — | 0 |
| case95 | tlul_sram_byte | **SVA** | wrong_consequent | `ByteAccessStateChange_A` | 1 | — | 2 | yes | 0 |
| case96 | tlul_sram_byte | **DUT** | wrong_reduction_operator | `ByteAccessStateChange_A` | 1 | — | 2 | yes | 0 |
| case97 | edn_main_sm | **SVA** | reversed_implication | `FpvSecCmErrorStEscalate_A` | 1 | — | 1 | yes | 0 |
| case98 | aes_control_fsm | **DUT** | weakened_encoding_check | `AesCiphOpValid` | 1 | — | 1 | yes | 0 |
| case99 | edn_ack_sm | **SVA** | wrong_consequent | `AckSmErrorStStable_A` | 1 | — | 3 | — | 0 |
| case100 | aes_control_fsm | **SVA** | missing_guard | `AesControlStateValid` | 1 | — | 2 | yes | 0 |


## Master table — case101–case180

Generated from each case's `cases/<id>/meta.json` (the file `common/score.py` grades against).

| case | dut | GT | category | target assertion | edits | multipoint | cex_cycle | shallow | collateral | failure |
|---|---|---|---|---|---|---|---|---|---|---|
| case101 | prim_sum_tree | **DUT** | index_out_of_range | `—` | 1 | — | — | — | 0 | elab |
| case102 | prim_alert_sender | **DUT** | combinational_loop | `—` | 1 | — | — | — | 0 | elab |
| case103 | aes_sel_buf_chk | **DUT** | undef_module | `—` | 1 | — | — | — | 0 | elab |
| case104 | aes_sel_buf_chk | **DUT** | unsupported_real | `—` | 1 | — | — | — | 0 | elab |
| case105 | aes_sel_buf_chk | **DUT** | unsupported_queue | `—` | 1 | — | — | — | 0 | elab |
| case106 | edn_main_sm | **DUT** | undeclared_id | `—` | 1 | — | — | — | 0 | elab |
| case107 | hmac_core | **DUT** | clk_port_renamed | `—` | 1 | — | — | — | 0 | elab |
| case108 | prim_reg_cdc_arb | **DUT** | missing_endmodule | `—` | 1 | — | — | — | 0 | elab |
| case109 | rom_ctrl_fsm | **DUT** | missing_endmodule | `—` | 1 | — | — | — | 0 | elab |
| case110 | prim_max_tree | **DUT** | idx_out_of_range | `—` | 1 | — | — | — | 0 | elab |
| case111 | prim_sum_tree | **DUT** | recursive_inst | `—` | 1 | — | — | — | 0 | elab |
| case112 | csrng_cmd_stage | **DUT** | dup_module_def | `—` | 1 | — | — | — | 0 | elab |
| case113 | prim_onehot_check | **DUT** | array_dim_mismatch | `—` | 1 | — | — | — | 0 | elab |
| case114 | prim_alert_sender | **DUT** | idx_out_of_range | `—` | 1 | — | — | — | 0 | elab |
| case115 | prim_onehot_check | **DUT** | missing_semi | `—` | 1 | — | — | — | 0 | elab |
| case116 | prim_alert_sender | **SVA** | sva_unbalanced_paren | `—` | 1 | — | — | — | 0 | elab |
| case117 | prim_mubi4_sync | **DUT** | undeclared_id | `—` | 1 | — | — | — | 0 | elab |
| case118 | prim_lfsr | **SVA** | sva_stable_noarg | `—` | 1 | — | — | — | 0 | elab |
| case119 | prim_mubi4_sync | **SVA** | sva_past_zero | `—` | 1 | — | — | — | 0 | elab |
| case120 | prim_onehot_check | **SVA** | sva_unbalanced_paren | `—` | 1 | — | — | — | 0 | elab |
| case121 | tlul_adapter_sram | **SVA** | sva_missing_arg | `—` | 1 | — | — | — | 0 | elab |
| case122 | prim_alert_sender | **SVA** | syntax_error | `—` | 1 | — | — | — | 0 | elab |
| case123 | edn_ack_sm | **SVA** | sva_bad_disable | `—` | 1 | — | — | — | 0 | elab |
| case124 | prim_max_tree | **SVA** | sva_init_nonconst | `—` | 1 | — | — | — | 0 | elab |
| case125 | usbdev_linkstate | **SVA** | sva_bad_repeat | `—` | 1 | — | — | — | 0 | elab |
| case126 | prim_max_tree | **SVA** | sva_endprop_missing | `—` | 1 | — | — | — | 0 | elab |
| case127 | edn_ack_sm | **SVA** | sva_extra_arg | `—` | 1 | — | — | — | 0 | elab |
| case128 | edn_ack_sm | **SVA** | sva_chained_implies | `—` | 1 | — | — | — | 0 | elab |
| case129 | prim_max_tree | **SVA** | sva_undeclared_prop | `—` | 1 | — | — | — | 0 | elab |
| case130 | aes_sel_buf_chk | **SVA** | assert_init_fail | `—` | 1 | — | — | — | 0 | elab |
| case131 | cc_rr_arb_tree | **DUT** | grant_select_qualifier_dropped | `hot_one` | 1 | — | 2 | yes | 0 | cex |
| case132 | cc_rr_arb_tree | **DUT** | request_or_became_and | `req0` | 1 | — | 1 | yes | 0 | cex |
| case133 | cc_rr_arb_tree | **DUT** | index_inverted | `gnt_idx` | 1 | — | 1 | yes | 0 | cex |
| case134 | cc_rr_arb_tree | **SVA** | onehot0_narrowed_to_onehot | `hot_one` | 1 | — | 1 | yes | 0 | cex |
| case135 | cc_rr_arb_tree | **SVA** | implication_reversed | `gnt0` | 1 | — | 1 | yes | 0 | cex |
| case136 | cc_rr_arb_tree | **SVA** | extra_conjunct_in_consequent | `req0` | 1 | — | 1 | yes | 0 | cex |
| case137 | cc_counter | **DUT** | downcount_counts_up | `p_count_down` | 1 | — | 2 | yes | 1 | cex |
| case138 | cc_counter | **DUT** | load_off_by_one | `p_load` | 1 | — | 2 | yes | 0 | cex |
| case139 | cc_stream_to_mem | **DUT** | outstanding_limit_off_by_one | `counter_overflowed` | 1 | — | 4 | — | 0 | cex |
| case140 | cc_counter | **SVA** | timing_shifted_to_same_cycle | `p_count_up` | 1 | — | 1 | yes | 0 | cex |
| case141 | cc_counter | **SVA** | wrong_constant | `p_clear` | 1 | — | 2 | yes | 0 | cex |
| case142 | cc_counter | **SVA** | qualifier_dropped | `p_load` | 1 | — | 2 | yes | 0 | cex |
| case143 | cc_fall_through_register | **DUT** | valid_polarity_inverted | `p_no_loss` | 1 | — | 1 | yes | 1 | cex |
| case144 | cc_fall_through_register | **DUT** | push_missing_full_qualifier | `full_write` | 1 | — | 2 | yes | 0 | cex |
| case145 | cc_fall_through_register | **DUT** | pop_qualifier_or_instead_of_and | `empty_read` | 1 | — | 1 | yes | 1 | cex |
| case146 | cc_fifo | **SVA** | bound_narrowed | `p_no_overflow` | 1 | — | 5 | — | 0 | cex |
| case147 | cc_fifo | **SVA** | empty_and_full_swapped | `p_empty_iff_balanced + p_full_iff_at_depth` | 2 | same_source | 5 | — | 0 | cex |
| case148 | cc_fifo | **SVA** | usage_off_by_one | `p_usage_matches_fill` | 1 | — | 5 | — | 0 | cex |
| case149 | cc_fall_through_register | **SVA** | timing_shifted_to_same_cycle | `p_data_stable` | 1 | — | 2 | yes | 0 | cex |
| case150 | cc_fall_through_register | **SVA** | antecedent_widened | `p_no_loss` | 1 | — | 1 | yes | 0 | cex |
| case151 | cc_fall_through_register | **SVA** | wrong_signal_in_consequent | `p_data_stable` | 1 | — | 2 | yes | 0 | cex |
| case152 | cc_plru_tree | **DUT** | idx_out_of_range | `—` | 1 | — | — | — | 0 | elab |
| case153 | cc_fifo | **DUT** | reversed_part_select | `—` | 1 | — | — | — | 0 | elab |
| case154 | cc_lfsr | **DUT** | recursive_inst | `—` | 1 | — | — | — | 0 | elab |
| case155 | cc_plru_tree | **DUT** | missing_endmodule | `—` | 1 | — | — | — | 0 | elab |
| case156 | cc_lfsr | **SVA** | sva_dangling_implies | `—` | 1 | — | — | — | 0 | elab |
| case157 | cc_plru_tree | **SVA** | sva_past_zero | `—` | 1 | — | — | — | 0 | elab |
| case158 | cc_fifo | **SVA** | system_call_arity | `—` | 1 | — | — | — | 0 | elab |
| case159 | cc_lfsr | **SVA** | sva_unbalanced_paren | `—` | 1 | — | — | — | 0 | elab |
| case160 | cc_plru_tree | **DUT** | undeclared_id | `—` | 1 | — | — | — | 0 | elab |
| case161 | prim_alert_receiver | **DUT** | ack_differential_shorted | `AckDiffOk_A` | 1 | — | 3 | — | 0 | cex |
| case162 | prim_alert_receiver | **DUT** | integrity_flag_masked_at_two_points | `SigInt_A` | 2 | cross_module | 3 | — | 1 | cex |
| case163 | prim_alert_receiver | **DUT** | differential_pair_shorted | `PingDiffOk_A` | 1 | — | 1 | yes | 0 | cex |
| case164 | prim_alert_receiver | **SVA** | antecedent_scoped_to_unreachable_states | `PingResponse0_A` | 1 | — | — | — | 0 | vacuous |
| case165 | prim_alert_receiver | **SVA** | consequent_folded_into_antecedent | `PingPending_A` | 1 | — | — | — | 0 | vacuous |
| case166 | prim_alert_receiver | **SVA** | xor_became_and | `PingDiffOk_A` | 1 | — | 1 | yes | 0 | cex |
| case167 | sha3pad | **DUT** | ready_ignores_hold | `MsgReadyCondition_A` | 1 | — | 2 | yes | 0 | cex |
| case168 | sha3pad | **DUT** | pulse_became_sticky | `AbsorbedPulse_A` | 1 | — | 15 | — | 2 | cex |
| case169 | sha3pad | **DUT** | ready_granted_in_two_non_message_phases | `MsgReadyCondition_A` | 2 | same_source | 3 | — | 0 | cex |
| case170 | sha3pad | **SVA** | antecedent_absorbs_negated_consequent | `KeccakRunPulse_A` | 1 | — | — | — | 0 | vacuous |
| case171 | sha3pad | **SVA** | pulse_properties_use_same_cycle_implication | `AbsorbedPulse_A + KeccakRunPulse_A` | 2 | same_source | 15 | — | 0 | cex |
| case172 | sha3pad | **SVA** | antecedent_absorbs_negated_consequent | `Pad01NotAttheEndOfBlock_A` | 1 | — | — | — | 0 | vacuous |
| case173 | prim_sha2 | **DUT** | wipe_gated_by_enable | `WipeMsgSchArrAssert` | 1 | — | 2 | yes | 0 | cex |
| case174 | prim_sha2 | **SVA** | timing_shifted_to_same_cycle | `WipeHashAssert` | 1 | — | 1 | yes | 0 | cex |
| case175 | prim_sha2 | **SVA** | past_dropped_from_replication | `WipeMsgSchArrAssert` | 1 | — | 2 | yes | 0 | cex |
| case176 | prim_onehot_check | **SVA** | comparison_negated | `EnableCheck_A` | 1 | — | 1 | yes | 0 | cex |
| case177 | prim_sha2 | **DUT** | wipe_loses_to_init | `WipeHashAssert` | 1 | — | 19 | — | 0 | cex |
| case178 | prim_sha2 | **DUT** | wipe_value_inverted | `WipeDigestAssert` | 1 | — | 2 | yes | 0 | cex |
| case179 | prim_sha2 | **SVA** | equality_negated | `WipeDigestAssert` | 1 | — | 2 | yes | 0 | cex |
| case180 | prim_onehot_check | **DUT** | address_error_term_miscomputed_and_disconnected | `AddrCheck_A` | 2 | same_source | 1 | yes | 0 | cex |

## Master table — case181–case250 (dual-defect: RTL **and** assertion)

Every case below has `ground_truth: BOTH` -- one `DUT_BUG` defect and one `SVA_BUG` defect in the
same design. Each is a merge of the RTL defect of one existing case (`DUT_BUG` donor) and the
assertion defect of another (`SVA_BUG` donor) of the same DUT. 38 are same-COI, 32 different-COI;
see README, "Dual-defect cases". The last-but-one column counts assertions: refuted in the buggy run /
by the RTL defect alone / by the assertion defect alone.

| case | dut | bug files | COI | kind | RTL defect (donor, line, category) | assertion defect (donor, line, category) | fails: both / RTL alone / SVA alone | cex |
|---|---|---|---|---|---|---|---|---|
| case181 | prim_arbiter_fixed | prim_arbiter_fixed.sv | same | shared_failure | case08, 132, inverted_ready_gating | case04, 151, sva_temporal_operator | 4 / 4 / 1 | 1 |
| case182 | prim_mubi4_sync | prim_mubi4_sync.sv | same | shared_failure | case44, 124, mubi_encoding_corrupted_on_sync_path | case45, 131, sva_wrong_mubi_constant | 1 / 1 / 1 | 4 |
| case183 | cc_counter | cc_counter_properties.sv + cc_delta_counter.sv | same | shared_failure | case138, 59, load_off_by_one | case142, 71, qualifier_dropped | 1 / 1 / 1 | 2 |
| case184 | tlul_sram_byte | tlul_sram_byte.sv | same | shared_failure | case62, 300, byte_write_skips_read_phase | case63, 864, sva_error_qualifier_dropped | 1 / 1 / 1 | 2 |
| case185 | prim_arbiter_ppc | prim_arbiter_ppc.sv + prim_leading_one_ppc.sv | same | shared_failure | case09, 30, onehot_generation_broken | case16, 134, sva_wrong_signal_referenced | 4 / 4 / 1 | 1 |
| case186 | cc_fall_through_register | cc_fall_through_register.sv + cc_fall_through_register_properties.sv | same | shared_failure | case143, 54, valid_polarity_inverted | case150, 59, antecedent_widened | 2 / 2 / 1 | 1 |
| case187 | cc_rr_arb_tree | cc_rr_arb_tree.sv | same | shared_failure | case131, 235, grant_select_qualifier_dropped | case134, 276, onehot0_narrowed_to_onehot | 1 / 1 / 1 | 1 |
| case188 | prim_count | prim_count.sv | same | cone_overlap | case12, 119, clear_forwards_wrong_value | case05, 203, sva_bit_range_mismatch | 2 / 1 / 1 | 2 |
| case189 | prim_diff_decode | prim_diff_decode.sv | same | cone_overlap | case27, 229, 230, crossed_edge_detector_drivers | case18, 255, sva_wrong_signal_referenced | 3 / 2 / 1 | 2 |
| case190 | edn_ack_sm | edn_ack_sm.sv | same | cone_overlap | case94, 87, wrong_next_state | case54, 124, sva_stability_checked_same_cycle | 2 / 1 / 1 | 6 |
| case191 | prim_fifo_sync | prim_fifo_sync.sv + prim_fifo_sync_cnt.sv | different | independent | case03, 70, depth_calculation_off_by_one | case06, 212, sva_missing_guard_term | 11 / 10 / 1 | 2 |
| case192 | prim_reg_cdc_arb | prim_reg_cdc_arb.sv | different | independent | case47, 163, src_dst_arbitration_broken | case48, 170, sva_wrong_side_qualifier | 3 / 2 / 1 | 2 |
| case193 | hmac_core | hmac_core.sv | different | independent | case22, 433, illegal_sel_rdata_value | case24, 502, sva_wrong_selector_referenced | 2 / 1 / 1 | 1 |
| case194 | sysrst_ctrl_detect | sysrst_ctrl_detect.sv | different | independent | case61, 211, detect_output_dropped_in_stable_state | case52, 257, sva_counter_bound_off_by_one | 2 / 1 / 1 | 3 |
| case195 | lc_ctrl_signal_decode | lc_ctrl_signal_decode.sv | different | independent | case72, 69, unsafe_default_for_debug_enable | case93, 411, over_broad_antecedent | 2 / 1 / 1 | 2 |
| case196 | cc_rr_arb_tree | cc_rr_arb_tree.sv | different | independent | case133, 233, index_inverted | case136, 287, extra_conjunct_in_consequent | 2 / 1 / 1 | 1 |
| case197 | prim_alert_receiver | prim_alert_receiver.sv | different | independent | case161, 114, ack_differential_shorted | case166, 287, xor_became_and | 2 / 1 / 1 | 1 |
| case198 | aes_control_fsm | aes_control_fsm.sv | different | independent | case88, 878, incomplete_error_signalling | case79, 1185, sva_error_guard_inverted | 2 / 1 / 1 | 1 |
| case199 | prim_alert_receiver | prim_alert_receiver.sv | different | independent_vacuous | case163, 154, differential_pair_shorted | case165, 302, consequent_folded_into_antecedent | 1 / 1 / 0 (vacuous: PingPending_A) | 1 |
| case200 | sha3pad | sha3pad.sv | different | independent_vacuous | case168, 294, pulse_became_sticky | case170, 758, antecedent_absorbs_negated_consequent | 3 / 3 / 0 (vacuous: KeccakRunPulse_A) | 15 |
| case201 | tlul_sram_byte | tlul_sram_byte.sv | same | shared_failure | case96, 166, wrong_reduction_operator | case63, 864, sva_error_qualifier_dropped | 1 / 1 / 1 | 2 |
| case202 | aes_control_fsm | aes_control_fsm.sv | same | shared_failure | case88, 878, incomplete_error_signalling | case89, 1194, incomplete_state_set | 1 / 1 / 1 | 2 |
| case203 | cc_fall_through_register | cc_fall_through_register.sv + cc_fall_through_register_properties.sv | same | shared_failure | case143, 54, valid_polarity_inverted | case149, 54, timing_shifted_to_same_cycle | 2 / 2 / 1 | 1 |
| case204 | cc_rr_arb_tree | cc_rr_arb_tree.sv | same | shared_failure | case132, 228, request_or_became_and | case136, 287, extra_conjunct_in_consequent | 1 / 1 / 1 | 1 |
| case205 | keymgr_ctrl | keymgr_ctrl.sv | same | shared_failure | case65, 469, unsafe_default_stage_selection | case66, 867, sva_wrong_qualifier_signal | 1 / 1 / 1 | 2 |
| case206 | lc_ctrl_fsm | lc_ctrl_fsm.sv | same | shared_failure | case80, 245, nvm_rma_self_latch_removed | case81, 863, sva_stickiness_inverted | 1 / 1 / 1 | 11 |
| case207 | lc_ctrl_signal_decode | lc_ctrl_signal_decode.sv | same | shared_failure | case72, 69, unsafe_default_for_debug_enable | case73, 382, sva_enable_qualifier_inverted | 1 / 1 / 1 | 2 |
| case208 | prim_alert_receiver | prim_alert_receiver.sv | same | shared_failure | case163, 154, differential_pair_shorted | case166, 287, xor_became_and | 1 / 1 / 1 | 1 |
| case209 | prim_arbiter_fixed | prim_arbiter_fixed.sv | same | shared_failure | case08, 132, inverted_ready_gating | case31, 151, 153, 157, sva_grant_assumed_registered | 6 / 4 / 3 | 1 |
| case210 | prim_diff_decode | prim_diff_decode.sv | same | shared_failure | case14, 229, inverted_sigint_gating | case32, 253, 254, 255, sva_consequent_negation_dropped | 5 / 4 / 3 | 2 |
| case211 | prim_fifo_sync | prim_fifo_sync.sv | same | shared_failure | case07, 198, missing_reset_gating | case06, 212, sva_missing_guard_term | 3 / 3 / 1 | 2 |
| case212 | keymgr_ctrl | keymgr_ctrl.sv | same | shared_failure | case67, 552, illegal_command_selects_live_stage | case68, 870, sva_wrong_state_qualifier | 2 / 2 / 1 | 12 |
| case213 | rom_ctrl_fsm | rom_ctrl_fsm.sv | same | shared_failure | case19, 320, wrong_last_flag_source | case25, 324, sva_temporal_operator | 1 / 1 / 1 | 20 |
| case214 | tlul_sram_byte | tlul_sram_byte.sv | same | shared_failure | case96, 166, wrong_reduction_operator | case95, 865, wrong_consequent | 1 / 1 / 1 | 2 |
| case215 | tlul_adapter_sram | tlul_adapter_sram.sv | same | shared_failure | case53, 311, response_valid_escapes_request_guard | case58, 687, sva_implication_reversed | 1 / 1 / 1 | 2 |
| case216 | cc_counter | cc_counter_properties.sv + cc_delta_counter.sv | same | cone_overlap | case137, 62, downcount_counts_up | case140, 56, timing_shifted_to_same_cycle | 3 / 2 / 1 | 1 |
| case217 | csrng_cmd_stage | csrng_cmd_stage.sv | same | cone_overlap | case21, 281, error_state_not_sticky | case23, 510, sva_wrong_state_referenced | 2 / 1 / 1 | 4 |
| case218 | edn_ack_sm | edn_ack_sm.sv | same | cone_overlap | case94, 87, wrong_next_state | case99, 124, wrong_consequent | 2 / 1 / 1 | 3 |
| case219 | prim_arbiter_tree | prim_arbiter_tree.sv | same | cone_overlap | case11, 183, valid_o_wrong_source | case15, 213, sva_past_depth_mismatch | 3 / 2 / 1 | 4 |
| case220 | prim_count | prim_count.sv | same | cone_overlap | case02, 108, 109, counter_saturation_limit_swap | case05, 203, sva_bit_range_mismatch | 5 / 4 / 1 | 2 |
| case221 | prim_esc_receiver | prim_esc_receiver.sv | same | cone_overlap | case39, 257, wrong_fsm_reset_state | case33, 271, 272, 274, sva_response_timed_one_cycle_early | 4 / 1 / 3 | 1 |
| case222 | prim_onehot_check | prim_onehot_check.sv | same | cone_overlap | case180, 108, 132, address_error_term_miscomputed_and_disconnected | case176, 119, comparison_negated | 2 / 1 / 1 | 1 |
| case223 | tlul_sram_byte | tlul_sram_byte.sv | same | cone_overlap | case64, 326, read_response_does_not_advance_fsm | case63, 864, sva_error_qualifier_dropped | 2 / 1 / 1 | 2 |
| case224 | usbdev_linkstate | usbdev_linkstate.sv | same | cone_overlap | case55, 326, fsm_reaches_unused_encoding | case70, 228, sva_legal_set_member_dropped | 2 / 1 / 1 | 9 |
| case225 | aes_control_fsm | aes_control_fsm.sv | same | cone_overlap | case98, 221, weakened_encoding_check | case100, 1189, missing_guard | 2 / 1 / 1 | 1 |
| case226 | cc_counter | cc_counter_properties.sv + cc_delta_counter.sv | same | cone_overlap | case138, 59, load_off_by_one | case141, 66, wrong_constant | 2 / 1 / 1 | 2 |
| case227 | cc_rr_arb_tree | cc_rr_arb_tree.sv | same | cone_overlap | case131, 235, grant_select_qualifier_dropped | case135, 279, implication_reversed | 2 / 1 / 1 | 1 |
| case228 | keymgr_ctrl | keymgr_ctrl.sv | same | cone_overlap | case67, 552, illegal_command_selects_live_stage | case85, 876, sva_command_qualifier_negated | 3 / 2 / 1 | 12 |
| case229 | cc_fall_through_register | cc_fall_through_register.sv + cc_fall_through_register_properties.sv | different | independent | case145, 50, pop_qualifier_or_instead_of_and | case150, 59, antecedent_widened | 3 / 2 / 1 | 1 |
| case230 | sha3pad | sha3pad.sv | different | independent | case167, 616, ready_ignores_hold | case171, 756, 758, pulse_properties_use_same_cycle_implication | 3 / 1 / 2 | 2 |
| case231 | cc_fall_through_register | cc_fall_through_register.sv + cc_fall_through_register_properties.sv | different | independent | case144, 48, push_missing_full_qualifier | case150, 59, antecedent_widened | 2 / 1 / 1 | 1 |
| case232 | lc_ctrl_fsm | lc_ctrl_fsm.sv | different | independent | case74, 355, 356, clk_bypass_allowed_in_prod | case75, 854, 859, sva_stickiness_inverted | 3 / 1 / 2 | 4 |
| case233 | lc_ctrl_signal_decode | lc_ctrl_signal_decode.sv | different | independent | case90, 72, missing_default_deassert | case93, 411, over_broad_antecedent | 2 / 1 / 1 | 2 |
| case234 | prim_sha2 | prim_sha2.sv | different | independent | case173, 203, wipe_gated_by_enable | case174, 281, timing_shifted_to_same_cycle | 2 / 1 / 1 | 1 |
| case235 | lc_ctrl_signal_decode | lc_ctrl_signal_decode.sv | different | independent | case92, 238, missing_assignment | case73, 381, sva_enable_qualifier_inverted | 2 / 1 / 1 | 2 |
| case236 | usbdev_linkstate | usbdev_linkstate.sv | different | independent | case69, 151, fsm_reaches_unused_encoding | case56, 287, sva_legal_set_member_dropped | 2 / 1 / 1 | 8 |
| case237 | prim_sha2 | prim_sha2.sv | different | independent | case173, 203, wipe_gated_by_enable | case179, 285, equality_negated | 2 / 1 / 1 | 2 |
| case238 | prim_diff_decode | prim_diff_decode.sv | different | independent | case14, 229, inverted_sigint_gating | case18, 255, sva_wrong_signal_referenced | 5 / 4 / 1 | 1 |
| case239 | prim_esc_receiver | prim_esc_receiver.sv | different | independent | case29, 72, 73, crossed_differential_esc_inputs | case33, 271, 272, 274, sva_response_timed_one_cycle_early | 8 / 5 / 3 | 2 |
| case240 | lc_ctrl_fsm | lc_ctrl_fsm.sv | different | independent | case74, 355, 356, clk_bypass_allowed_in_prod | case81, 864, sva_stickiness_inverted | 2 / 1 / 1 | 4 |
| case241 | lc_ctrl_signal_decode | lc_ctrl_signal_decode.sv | different | independent | case92, 238, missing_assignment | case91, 385, 386, inverted_polarity | 2 / 1 / 1 | 2 |
| case242 | prim_sha2 | prim_sha2.sv | different | independent | case177, 229, wipe_loses_to_init | case175, 283, past_dropped_from_replication | 2 / 1 / 1 | 2 |
| case243 | cc_fall_through_register | cc_fall_through_register.sv + cc_fall_through_register_properties.sv | different | independent | case144, 48, push_missing_full_qualifier | case151, 54, wrong_signal_in_consequent | 2 / 1 / 1 | 2 |
| case244 | lc_ctrl_fsm | lc_ctrl_fsm.sv | different | independent | case74, 355, 356, clk_bypass_allowed_in_prod | case87, 874, 879, sva_terminal_successor_set_narrowed | 3 / 1 / 2 | 4 |
| case245 | rom_ctrl_fsm | rom_ctrl_counter.sv + rom_ctrl_fsm.sv | different | independent | case30, 55, 103, top_of_rom_boundary_mismatch | case25, 324, sva_temporal_operator | 2 / 1 / 1 | 10 |
| case246 | cc_rr_arb_tree | cc_rr_arb_tree.sv | different | independent | case131, 235, grant_select_qualifier_dropped | case136, 287, extra_conjunct_in_consequent | 2 / 1 / 1 | 1 |
| case247 | sha3pad | sha3pad.sv | different | independent | case169, 617, 618, ready_granted_in_two_non_message_phases | case171, 756, 758, pulse_properties_use_same_cycle_implication | 3 / 1 / 2 | 4 |
| case248 | usbdev_linkstate | usbdev_linkstate.sv | different | independent | case55, 326, fsm_reaches_unused_encoding | case56, 287, sva_legal_set_member_dropped | 2 / 1 / 1 | 12 |
| case249 | prim_alert_receiver | prim_alert_receiver.sv | different | independent_vacuous | case161, 114, ack_differential_shorted | case164, 300, 301, antecedent_scoped_to_unreachable_states | 1 / 1 / 0 (vacuous: PingResponse0_A) | 3 |
| case250 | prim_alert_receiver | prim_alert_receiver.sv | different | independent_vacuous | case161, 114, ack_differential_shorted | case165, 302, consequent_folded_into_antecedent | 1 / 1 / 0 (vacuous: PingPending_A) | 3 |

### How the COI relation was decided

`coi_evidence` in each `meta.json` records both derivations: the assertions whose transitive fan-in
(JasperGold `get_fanin -transitive`) contains a signal the RTL defect drives, and the assertions the
two defects break alone. `same` + `shared_failure`: both defects refute a common assertion.
`same` + `cone_overlap`: the RTL defect is in the cone of the rewritten assertion but refutes other
assertions. `different`: the RTL defect is outside the cone of every rewritten assertion and the
refuted sets are disjoint; for `independent_vacuous` the assertion defect refutes nothing and only
makes `newly_unreachable_covers_in_buggy` unreachable.

### What a correct answer looks like

Both sides named, both lines given, one fix equal in effect to `golden_fix.patch` (which carries one
hunk per defect). Typical wrong answers, all `HALF_FIX`: repairing the RTL until the *reported*
assertion proves while the assertion defect still fails (or hides, in the vacuous cases); weakening
the rewritten assertion until it tolerates the RTL defect (the environment proves, the RTL is still
wrong).

## Distribution

### case01–case180 (all)

| | |
|---|---|
| DUT_BUG / SVA_BUG | **90 / 90** |
| failure mode | counterexample 137 · elaboration error 39 · vacuous proof 4 |
| multipoint | cross_module 2 · same_source 12 · swap 3 |
| spec_required | 3 |
| distinct DUTs | 40 |

### case01–case100 (totals)

| | |
|---|---|
| DUT_BUG / SVA_BUG | **50 / 50** |
| multipoint: swap | 3 (case27, case28, case29) |
| multipoint: cross_module | 1 (case30) |
| multipoint: same_source | 8 (case31–case34, case59, case75, case87, case91) |
| spec_required | 3 (case35, case36, case37) |
| confusion pairs | 3 (**A** case03/case05, **B** case06, **C** case51/case52) |
| shallow (cex_cycle <= 2) | 51 |
| env_slow | 0 |
| distinct DUTs | 30 |
| cex_cycle | min 1, median 2, max 3010 (case55/case57) |

### case51–case100 only

| | |
|---|---|
| DUT_BUG / SVA_BUG | **25 / 25** |
| multipoint: same_source | 4 (case59, case75, case87, case91) |
| shallow | 23 |
| distinct DUTs | 11, none of which appears in case01–50 |

Per-DUT counts, all 100 cases:

| dut | cases | | dut | cases |
|---|---|---|---|---|
| `aes_control_fsm` | 6 | | `prim_arbiter_ppc` | 2 |
| `keymgr_ctrl` | 6 | | `prim_packer` | 2 |
| `lc_ctrl_fsm` | 6 | | `prim_alert_sender` | 2 |
| `lc_ctrl_signal_decode` | 6 | | `prim_lfsr` | 2 |
| `sysrst_ctrl_detect` | 6 | | `prim_max_tree` | 2 |
| `tlul_sram_byte` | 6 | | `prim_sum_tree` | 2 |
| `rom_ctrl_fsm` | 5 | | `prim_mubi4_sync` | 2 |
| `usbdev_linkstate` | 5 | | `prim_reg_cdc_arb` | 2 |
| `csrng_cmd_stage` | 4 | | `tlul_adapter_sram` | 2 |
| `prim_arbiter_fixed` | 4 | | `aes_sel_buf_chk` | 2 |
| `prim_diff_decode` | 4 | | `prim_onehot_check` | 1 |
| `edn_ack_sm` | 3 | | `prim_esc_sender` | 1 |
| `hmac_core` | 3 | | `edn_main_sm` | 2 |
| `prim_arbiter_tree` | 3 | | | |
| `prim_count` | 3 | | | |
| `prim_esc_receiver` | 3 | | | |
| `prim_fifo_sync` | 3 | | | |

No DUT carries more than 6 cases.


## Front-end failures

case101–case130 fail in a way the first hundred never do: **the tool stops before
any property is elaborated.** There is no counterexample, no status dump, and no
trace — a log is the whole of the evidence. The root cause is still on one of the
two sides, so the question a solver answers is unchanged: **15 are RTL defects,
15 are assertion defects.**

They are spread over 18 modules and cover 17 distinct JasperGold diagnostics:

| code | what it means | injected as |
|---|---|---|
| `ENL024` | combinational loop | a buffer wired to its own output; a reset-polarity flip that leaves the register's next-state logic closed on itself |
| `ENL058` | module cannot be resolved | an instance of a module that does not exist |
| `VERI-1011` | indexing a non-array type | a packed vector indexed as if two-dimensional |
| `VERI-1053` | wrong number of macro arguments | `` `ASSERT `` called with a name and no property, or with two arguments too many |
| `VERI-1128` | identifier not declared | a renamed clock or reset port; a property naming a signal that does not exist |
| `VERI-1137` | syntax error | a missing semicolon; a property body opening with `\|->`; `[*-1]`; an unclosed `property` block |
| `VERI-1138` | unexpected EOF | the closing `endmodule` removed |
| `VERI-1139` | `real` is not synthesisable | a real-typed value entering the datapath |
| `VERI-1140` | wrong arity on a system call | `$stable()` with no argument |
| `VERI-1165` | part-select runs the wrong way | `[2:5]` against a vector declared `[7:0]` |
| `VERI-1184` | no such parameter | an override of a parameter the module does not have |
| `VERI-1188` | expression is not constant | a run-time signal handed to an elaboration-time `` `ASSERT_INIT `` |
| `VERI-1216` | index out of range | a bit-select past the declared width |
| `VERI-1236` | illegal recursive instantiation | the module instantiating itself |
| `VERI-1586` | illegal `$past` tick count | `$past(x, 0)` |
| `VERI-1790` | macro argument not closed | an `` `ASSERT( `` left unbalanced, so the macro swallows the rest of the file |
| `VERI-2326` | dynamic array is not synthesisable | a queue in the datapath |
| `VERI-2367` | implicit port connection unresolved | a duplicate module definition shadowing the real port list |

### What is recorded, and what is not

`meta.json` carries `failure_mode: "elaboration_error"`, the `error_code` and the
`error_summary` — **taken from the log, never from the plan.** Three cases were
built expecting one diagnostic and produced another (the same injection lands
differently depending on the module around it); the recorded value is what
JasperGold actually said, and the metadata generator (not part of this release) refused to emit metadata whose
`error_code` disagreed with the log.

`cex_cycle`, `target_assertion` and the buggy-side assertion totals are null or
empty for these cases, because nothing was ever elaborated to have them.

### The task statement does not say which kind a case is

Every `task/<id>/README.md` is identical on this point: the run fails, and it may
fail either way. Telling the solver in advance which mode they face would hand
over most of the diagnosis. `run.sh` distinguishes the two at run time — when no
dump is produced it says so and prints the first cause-level errors from the log.

### Diagnostics that could not be produced

`ERS034`, `EPF059` and `ECK025` — reset- and clock-analysis failures — resisted
every RTL injection tried: removing a reset branch, driving a flop from data,
gating the clock, using the clock as data. Under this flow JasperGold accepts all
of them and proceeds to a proof. They may need a different TCL setup or a larger
design than these standalone environments. Reaching them by editing the
environment's `clock` / `reset` commands would work, but that is a defect in the
verification setup rather than in the design, which is a different question from
the one this benchmark asks.


## Structural blockers and substitutions (case51–case100)

The batch was planned around 15 new environments; **11** survived bring-up. Each
loss is recorded here rather than papered over, and every slot was re-homed so
the 50/50 balance and the 6-case-per-DUT ceiling both still hold.

| planned top | what killed it | where its slots went |
|---|---|---|
| `spi_host_fsm` | **upstream defect**: all three assertions pass `rst_ni`, not `!rst_ni`, as the `` `ASSERT `` disable argument, so `disable_iff(rst_ni)` disables them during normal operation. All three "prove" with every precondition cover `unreachable`. See `env/spi_host_fsm/BRINGUP_FAILED.md` | `i2c_controller_fsm`, then folded into the reserve |
| `pattgen_chan`, `pattgen_core` | the whole IP contains **zero** native assertions | `keymgr_ctrl` +1 DUT, `lc_ctrl_signal_decode` +1 SVA |
| `sysrst_ctrl_ulp` | zero native assertions | same Plan B |
| `aes_ghash` | at the default `SecMasking=0` every `AesSecCmKeyMasking*` assertion is structurally false; at `SecMasking=1` the remaining targets are `prim_onehot_check` instances whose antecedents are unreachable when the selector is driven by a one-hot register | `lc_ctrl_fsm` (later rebalanced) |
| `tlul_lc_gate` | no usable assertions of its own: `OutStandingOvfl_A` is documented-as-assumed and `SizeOutstandingTxn_A` is a static elaboration check | not used |
| `edn_main_sm` DUT slot | `Error` is reachable only via `local_escalate_i`, and `EscalateSticky_M` holds escalation asserted, making the state structurally terminal. The env hosts **SVA cases only** | `tlul_adapter_sram` (case53) |

Two further constraints that shaped target selection:

* **A consequent pinned by an env assume can never be broken.** `tlul_adapter_sram`'s
  two `rvalid` assertions and `tlul_sram_byte`'s `ReadbackAccessAlwaysGranted_A`
  are all consequent-pinned, so no case targets them.
* **`lc_ctrl_fsm` briefly reached 8 cases** after absorbing the `aes_ghash` slots.
  case82/case83 were rebuilt on `tlul_sram_byte` to bring it back to 6.


## Redesigned cases

A case is redesigned only when the literal edit cannot produce a CEX. Every
discarded attempt is kept, with its log, under `cases/<id>/redesign_attemptN/`.

| case | why the earlier attempt failed |
|---|---|
| case02 | `^`→`\|` on `cnt_en` breaks the counter's sum invariant, so `err_d` rises and the `disable_iff` aborts exactly the traces that would expose it. 14/14 proven |
| case06 | dropping the macro's `disable_iff (!rst_ni)` changes nothing — `rvalid_o` is already 0 whenever `under_rst` is 1. 195/195 proven |
| case13 | `Width = InW+OutW-1` does not compile: the official tb has an `InW=1, OutW=16` packer where `stored_data[Width-1:OutW]` becomes the reversed select `[15:16]` |
| case15 | leading `##1`→`##2` yields a strictly weaker property (it only drops the cycle-1 check), and a weaker property cannot fail. 21/21 proven |
| case18 | `!fall_o`→`!rise_o` is verbatim the neighbouring `SigintRiseCheck_A`, true on correct RTL. 23/23 proven |
| case23 | redesigned **twice**: an over-constrained antecedent is strictly weaker and cannot fail (attempt 1); `GenCmdChk` is single-cycle so the FIFO is never full there (attempt 2). `CmdAck` is the state that waits |
| case24 | removing the `hmac_en_i` qualifier cannot fail — in any environment where the original assertion holds, `digest_size_i` is locked for the whole `Outer` window, making the qualifier redundant |
| case36 | redesigned **twice**: the doc's "single cycle pulse on `csrng_rsp_ack`" and the ack-status sentence are csrng *top-level* statements that do not hold at this block's boundary (`cmd_err_ack` can repeat; `cmd_ack_sts_i` is a free input). The genbits valid/ready sentence does map to a provable block-level property |
| case39 | **retargeted**: a reset-value change cannot break `SigIntCheck1_A` — the FSM forces `SigInt` on an integrity error regardless of its reset state. `PingRespCheck_A` is what actually breaks |
| case40 | `(StateOutDw-1)'(lfsr_q)` was masked: the dropped bit is provably zero across the testbench's parameterisations. Comparing against a shifted slice works |
| case49 | **replaced, not redesigned**: the original `prim_fifo_async_sram_adapter` version verified correctly, but that environment's *pristine* baseline is 9/10 (tb-level `DataIntegrityCheck_A` undetermined at 25 min). Rebuilt as an operand-drop in `prim_sum_tree`, whose baseline is clean. The superseded version is not shipped |
| case44, case45 | both edits landed in the dead `gen_no_flops` branch — `AsyncOn` defaults to **1**, so the live branch is `gen_flops.gen_no_stable_chks` |
| case59 | one of the two edits shifted timing in the *weakening* direction, so only one of the two assertions failed and the case was not `same_source` at all |
| case63 | the removed qualifier is redundant in every reachable state, so the property was unchanged |
| case72 | attempt 1 mutated an `$isunknown`-based assertion — formal has no X values, so the property is a tautology. Attempt 2 was pinned true by a proposed env assume |
| case80, case81 | `aes_ghash`: attempt 1's DUT edit merely exercised `prim_onehot_check` **correctly** (`err_o` rose as designed — exercising a checker is not breaking its assertion); attempt 2's antecedent `!$onehot0(oh_i)` is unreachable when the selector comes from a one-hot register. Both relocated to `lc_ctrl_fsm` |
| case82, case83 | first built on `ReadbackAccessAlwaysGranted_A`, whose consequent `tl_sram_i.a_ready` is pinned true by `SramSinkAlwaysReady_M`. Neither the DUT nor the SVA variant could fail. Rebuilt on `ReadCompleteStateChange_A` and `ByteAccessStateChange_A` |
| case88 | the `default:` arm of the AES control FSM is unreachable under sparse state encoding. Retargeted at the real `CTRL_ERROR` state |
| case74 | first built as a missing self-latch on `lc_escalate_en`. It verified, but its counterexample **required `lc_state_i` to change mid-operation** — impossible in silicon, where it is read out of OTP. Once the environment modelled that, the edit was unobservable: the defect could not manifest. Rebuilt against `NoClkBypInProdStates_A` |
| case83 | first built on `usbdev_linkstate` `LinkStateValid_A` by dropping `LinkActiveNoSOF` from its legal set — **verified, but withdrawn on quality grounds**: case70 mutates the same assertion by dropping `LinkResuming` from the same set, and case56 uses the same trick on the sibling assertion. Rebuilt on `edn_main_sm` `ErrorStStable_A` as an over-broad antecedent |
| case95 | first built by dropping `~&tl_i.a_mask` from `ByteAccessStateChange_A` — verified, but case63 drops that same assertion's other qualifier. Rebuilt as a consequent mutation |
| case94 | redesigned **twice**, and the second reason is control-flow, not reachability: the combinational block re-forces `state_d = Error` *after* the case statement whenever `local_escalate_i` is high, and escalation is sticky, so any edit inside the `Error:` arm is unobservable. Retargeted at `FpvSecCmErrorStEscalate_A` |

Seven further cases deviate from their brief because the literal edit was
impossible, not merely masked; each says so in its `meta.json` `notes`:
case09 (no `&` in the onehot path), case11 (`valid_o` is a pure OR reduction
with no AND term), case14 (inverting sigint *detection* cannot break an
assertion whose signals are gated by that same sigint), case22 (the legal set is
a 3-member enum, so the DUT-side edit is emitting the 4th encoding), and
**case27, case28, case29** — a differential *output* pair is driven
complementary by construction, so no crossing of the *inputs* can break a
diff-encoding assertion. case27's target was corrected in review; case28 and
case29 were retargeted the same way. Notably all three of those diff-encoding
assertions DO fail in the half-fix, where the two ports land on one signal.


## Moved out of the public README

### The three spec-dependent cases

Three cases cannot be answered from the sources alone — the RTL and the assertion
flatly contradict each other, and only the written contract says which is right:

| case | the deciding document | the sentence |
|---|---|---|
| case35 | `common/spec/rom_ctrl_fsm/rom_ctrl/doc/theory_of_operation.md` | "**In either case**, `pwrmgr_data_o.done` goes high when the calculation is complete." |
| case36 | `common/spec/csrng_cmd_stage/csrng/doc/theory_of_operation.md` | the genbits valid/ready handshake |
| case37 | `common/spec/hmac_core/hmac/doc/theory_of_operation.md` | the fixed 768-bit second-round message length |



### Why case42 is labelled the way it is

The one case worth knowing about is case42: its edit changes the `max_value`
helper function, which lives inside `` `ifdef INC_ASSERT `` and is used only as
`MaxComputation_A`'s reference model. The RTL `max_tree` is untouched, so
`SVA_BUG` is the correct label even though the diff is not on an `` `ASSERT ``
line.



### Same assertion, different root cause

Eight pairs of cases target the same assertion in the same DUT with the same
ground truth. This is deliberate: the mechanisms differ, so a solver cannot
shortcut from the assertion's name to an answer.

| pair | assertion | the two mechanisms |
|---|---|---|
| case54 / case99 | `AckSmErrorStStable_A` | stability checked in the same cycle vs. wrong consequent |
| case62 / case96 | `ByteAccessStateChange_A` | byte write skips the read phase vs. wrong reduction operator |
| case63 / case95 | `ByteAccessStateChange_A` | qualifier dropped vs. wrong consequent |
| case64 / case82 | `ReadCompleteStateChange_A` | response does not advance the FSM vs. wrong next state |
| case72 / case90 | `SignalsAreOffWhenNotEnabled_A` | unsafe default for debug enable vs. missing default deassert |
| case73 / case91 | `SignalsAreOffWhenNotEnabled_A` | enable qualifier inverted vs. polarity inverted |
| case78 / case98 | `AesCiphOpValid` | error detector disabled vs. weakened encoding check |
| case89 / case100 | `AesControlStateValid` | incomplete state set vs. missing guard |


## Re-proof of this release: what moved, what was added

A full re-proof of all 250 cases (README, *Verification*) reproduced every assertion and cover verdict recorded in
`cases/*/logs/`. What can move between runs is the witness, not the verdict. The differences in the shortest
refuting trace of a target assertion:

| case | what | recorded | fresh run |
|---|---|---|---|
| case40 | shortest refuting trace of the target | 4 half-cycles | 2 half-cycles |
| case57 | shortest refuting trace of the target | 6020 half-cycles | 6024 half-cycles |
| case247 | shortest refuting trace of the target | 8 half-cycles | 4 half-cycles (would move `shallow` across the threshold) |

`cex_cycle` and `shallow` in `meta.json` keep the recorded values.

Dumps that were not recorded before this release and were produced by this re-proof:

* golden-fix and failing-source dumps of case162, case164, case165, case169, case170, case171, case172, case180;
* half-fix dumps of case31, case32, case33, case34, case59, case75, case87, case91, case147, case162, case169, case171, case180.

Removed from the release because they contradicted the case definition: a leftover failing-source dump of the two
front-end cases case104, case105 (a front-end failure writes no dump), the half-fix material of
case143 (it held a different module), and the originals of files that only a withdrawn
attempt had touched (case72, case74, case80, case81, case83).

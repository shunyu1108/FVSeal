# cc_counter — environment notes

Source: pulp-platform/common_cells @ db42769334b4589b4b3fc671b34513bdb98be565

The runtime properties come from `common_cells/formal/cc_counter_properties.sv` —
native, written by pulp-platform for their SymbiYosys flow, bound onto the DUT.
Not authored here.

## The upstream bind is stale

At the pinned commit the property file still ends with

```systemverilog
bind cc_counter cc_counter_properties #(
    .WIDTH(WIDTH), .STICKY_OVERFLOW(STICKY_OVERFLOW)
) i_counter_properties(.*);
```

but the v2 rename made those `Width` / `StickyOverflow`, and `clear_i` became
`clr_i`, so the `.*` cannot resolve. `common/rtl_pulp/cc_counter_properties.sv` is
a copy with **the bind repaired and each property labelled** — the property expressions are
byte-identical to upstream, and the file says so at the top.

Baseline: **6/6 proven.** One `_assume_1` precondition is unreachable, which
makes that assume inert; no assertion is vacuous.

// run with -P/-pvalue A=5 on both tools (Surelog -PA=5, slang-uhdm -G A=5):
// a command-line override; § untypedOvValueSize615 abstains (no probe
// harness passes a -P, so this cell is read by hand)
module top #(parameter A = 4) (); localparam B = A; endmodule

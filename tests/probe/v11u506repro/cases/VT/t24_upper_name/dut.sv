// v11u506 VT/t24_upper_name: attack grid of pass 506 (long upper-case name).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int unsigned DATA_WIDTH_P = 12) (input logic [15:0] a, output logic [15:0] o);
  assign o = DATA_WIDTH_P'(a);
endmodule

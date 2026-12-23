// v11u506 VO/o02_positional: attack grid of pass 506 (positional override).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(16'hffff) & a;
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub #(3) u (.a(a), .o(o));
endmodule

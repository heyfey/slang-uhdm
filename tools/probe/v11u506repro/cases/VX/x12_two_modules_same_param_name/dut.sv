// v11u506 VX/x12_two_modules_same_param_name: attack grid of pass 506 (two modules with W of different value).
// The grid and its README: tools/probe/v11u506repro/README.md.
module a1 #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign o = W'(a);
  a1 u (.a(a), .o(p));
endmodule

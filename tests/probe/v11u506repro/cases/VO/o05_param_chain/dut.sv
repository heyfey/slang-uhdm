// v11u506 VO/o05_param_chain: attack grid of pass 506 (param passed down chain).
// The grid and its README: tools/probe/v11u506repro/README.md.
module leaf #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module mid #(parameter int N = 8) (input logic [15:0] a, output logic [15:0] o);
  leaf #(.W(N - 2)) l (.a(a), .o(o));
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  mid #(.N(10)) m (.a(a), .o(o));
endmodule

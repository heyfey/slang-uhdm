// v11u506 VO/o01_two_inst: attack grid of pass 506 (two instances different W).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.W(4)) u1 (.a(a), .o(o1));
  sub #(.W(12)) u2 (.a(a), .o(o2));
endmodule

// v11u506 VN/n08_comp_two_inst: attack grid of pass 506 (computed param, two instances).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.A(1)) u1 (.a(a), .o(o1));
  sub #(.A(6)) u2 (.a(a), .o(o2));
endmodule

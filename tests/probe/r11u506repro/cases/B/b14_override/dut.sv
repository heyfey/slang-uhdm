// r11u506 B/b14: two instances, one overriding the cast width
// The grid and its README: tools/probe/r11u506repro/README.md.
module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  always_comb o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, o2);
  sub u1 (.a(a), .o(o1));
  sub #(.W(4)) u2 (.a(a), .o(o2));
endmodule

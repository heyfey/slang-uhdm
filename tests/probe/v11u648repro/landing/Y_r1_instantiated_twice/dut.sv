package p;
  typedef logic [1:0] t;
endpackage
module mid #(parameter int N = 4) (input logic [15:0] a, output logic [15:0] b);
  p::t [3:0] v;
  assign v = a;
  assign b = v;
endmodule
module dut (input logic [15:0] a, output logic [15:0] b, output logic [15:0] c);
  mid u1 (.a(a), .b(b));
  mid #(.N(3)) u2 (.a(a), .b(c));
endmodule

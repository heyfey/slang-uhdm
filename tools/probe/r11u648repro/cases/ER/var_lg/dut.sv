package p;
  typedef logic [1:0] t;
endpackage
module dut #(parameter int N = 4) (input logic [7:0] a, output logic [7:0] b);
  logic [N-1:0][1:0] v;
  assign v = a;
  assign b = v;
endmodule

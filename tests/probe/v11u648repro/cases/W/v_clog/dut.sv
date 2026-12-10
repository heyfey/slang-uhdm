package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
module dut #(parameter int N = 3) (input logic [7:0] a, output logic [7:0] b);
  localparam int L = N + 1;
  p::t [$clog2(N)+1:0] v;
  assign v = a;
  assign b = v;
endmodule

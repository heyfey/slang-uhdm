package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
module dut (a, b);
  parameter int N = 3;
  input logic [7:0] a;
  output logic [7:0] b;
  p::t [N-1:0] v;
  assign v = a;
  assign b = v;
endmodule

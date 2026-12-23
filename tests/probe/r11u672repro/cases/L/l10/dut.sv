package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut (input logic [31:0] a, output logic [31:0] b);
  p::t [1:0][7:0] x;
  assign x = a;
  assign b = x;
endmodule

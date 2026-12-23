package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
program prg #(parameter int N = 3);
  p::t [N-1:0] v;
endprogram
module dut (input logic [7:0] a, output logic [7:0] b);
  prg u();
  assign b = a;
endmodule

package p;
  parameter int W = 4;
  parameter int V = 2;
  typedef logic [W*V/2-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule

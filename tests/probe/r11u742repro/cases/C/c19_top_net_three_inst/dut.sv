package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf (input logic [3:0] a, output logic [3:0] b);
  assign b = a;
endmodule
module dut import p::*; (input logic [3:0] a, output logic [3:0] b, output logic [3:0] c, output logic [3:0] d);
  t_t x;
  assign x = a;
  leaf u (.a(x), .b(b));
  leaf v (.a(x), .b(c));
  leaf w (.a(x), .b(d));
endmodule

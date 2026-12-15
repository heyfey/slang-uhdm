package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input logic c, input t_t a, output logic [W-1:0] b);
  assign b = c ? a : '0;
endmodule
module dut (input logic c, input logic [3:0] a, output logic [3:0] b);
  leaf u (.c(c), .a(a), .b(b));
endmodule

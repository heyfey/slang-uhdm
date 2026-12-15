package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module leaf import p::*; (input logic c, input t_t a, output t_t b);
  t_t last;
  always_ff @(posedge c) last <= a;
  assign b = last;
endmodule
module dut import p::*; (input logic c, input t_t a, output t_t b);
  leaf u (.c(c), .a(a), .b(b));
endmodule

package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a [2], output t_t b [2]);
  assign b = a;
endmodule
module dut (input logic [3:0] a [2], output logic [3:0] b [2]);
  leaf u (.a(a), .b(b));
endmodule

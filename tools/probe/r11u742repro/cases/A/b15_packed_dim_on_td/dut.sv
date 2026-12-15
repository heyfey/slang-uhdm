package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t [1:0] a, output t_t [1:0] b);
  assign b = a;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  leaf u (.a(a), .b(b));
endmodule

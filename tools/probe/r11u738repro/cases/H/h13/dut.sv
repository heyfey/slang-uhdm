package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
module dut import p::*; (input t_t a, output t_t b);
  leaf u (.a(a), .b(b));
endmodule

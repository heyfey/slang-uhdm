package p;
  parameter int W = 6;
  typedef logic [W-1:0] t_t;
endpackage
module l_qual (input p::t_t a, output p::t_t b);
  assign b = a;
endmodule
module l_body (input logic [5:0] a, output logic [5:0] b);
  import p::*;
  t_t r;
  assign r = a;
  assign b = r;
endmodule
module l_expl import p::t_t; (input t_t a, output t_t b);
  assign b = a;
endmodule
module l_hdr import p::*; #(parameter int N = 1) (input t_t a, output t_t b);
  assign b = a;
endmodule
module dut import p::*; (input t_t a, output t_t b, output t_t c, output t_t d, output t_t e);
  l_qual u0 (.a(a), .b(b));
  l_body u1 (.a(a), .b(c));
  l_expl u2 (.a(a), .b(d));
  l_hdr #(.N(2)) u3 (.a(a), .b(e));
endmodule

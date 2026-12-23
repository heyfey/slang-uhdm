package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module m1 import p::*; (input s_t i, output s_t o);
  assign o = i;
endmodule
module m2 import p::*; (input s_t i, output s_t o);
  typedef s_t loc_t;
  loc_t t; assign t = i; assign o = t;
endmodule
module top(input logic [7:0] i, output logic [7:0] o);
  logic [7:0] w;
  m1 a(.i(i), .o(w)); m2 b(.i(w), .o(o));
endmodule

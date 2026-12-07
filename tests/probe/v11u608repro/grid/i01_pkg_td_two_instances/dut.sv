package p;
  typedef struct packed { logic [3:0] a; } s_t;
endpackage
module sub import p::*; (input s_t i, output s_t o); assign o = i; endmodule
module top (input logic [3:0] i, output logic [3:0] o1, o2);
  sub s1(.i(i), .o(o1)); sub s2(.i(i), .o(o2));
endmodule

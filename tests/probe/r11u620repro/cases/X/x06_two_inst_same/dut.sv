package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule
module top (input logic [2:0] i, output logic o, output logic q);
  sub #(.T(p::s_t)) u (.i(i), .o(o));
  sub #(.T(p::s_t)) v (.i(i), .o(q));
endmodule

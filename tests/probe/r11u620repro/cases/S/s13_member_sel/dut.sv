package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (input logic i, output logic o);
  T r;
  assign r.b = i;
  assign r.a = '0;
  assign o = r.b;
endmodule
module top (input logic i, output logic o);
  sub #(.T(p::s_t)) u (.i(i), .o(o));
endmodule

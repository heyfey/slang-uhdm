package p; typedef struct packed { logic [1:0] a; logic b; } s_t; typedef struct packed { logic a; } t_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o, output logic q);
  sub #(.T(p::s_t)) u (.o(o));
  sub #(.T(p::t_t)) v (.o(q));
endmodule

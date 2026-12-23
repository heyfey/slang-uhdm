package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = p::s_t) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  sub u (.o(o));
endmodule

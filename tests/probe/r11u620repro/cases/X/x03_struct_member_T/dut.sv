package p; typedef logic [2:0] w_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  typedef struct packed { T a; logic b; } st_t;
  st_t r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  sub #(.T(p::w_t)) u (.o(o));
endmodule

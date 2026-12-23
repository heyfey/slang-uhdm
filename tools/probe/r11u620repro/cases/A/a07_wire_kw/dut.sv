package p; typedef struct packed { logic [1:0] a; logic b; } s_t; typedef logic [2:0] w_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  wire T r [1:0];
  assign r[0] = '0;
  assign r[1] = '1;
  assign o = ^r[0];
endmodule
module top (output logic o);
  sub #(.T(p::s_t)) u (.o(o));
endmodule

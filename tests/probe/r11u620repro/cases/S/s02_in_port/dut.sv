package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (input T i, output logic o);
  assign o = ^i;
endmodule
module top (input logic [2:0] i, output logic o);
  sub #(.T(p::s_t)) u (.i(i), .o(o));
endmodule

package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule
module top (input logic [2:0] i, output logic [1:0] o);
  sub #(.T(p::s_t)) u [1:0] (.i(i), .o(o));
endmodule

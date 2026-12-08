package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module leaf (input p::s_t i, output logic o);
  assign o = ^i;
endmodule
module sub #(parameter type T = logic) (input logic [2:0] i, output logic o);
  T r;
  assign r = i;
  leaf l (.i(r), .o(o));
endmodule
module top (input logic [2:0] i, output logic o);
  sub #(.T(p::s_t)) u (.i(i), .o(o));
endmodule

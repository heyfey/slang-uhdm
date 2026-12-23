package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (input logic [2:0] i, output T o);
  assign o = i;
endmodule
module top (input logic [2:0] i, output logic [2:0] o);
  sub #(.T(p::s_t)) u (.i(i), .o(o));
endmodule

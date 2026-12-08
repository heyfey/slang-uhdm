package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (output logic [7:0] o);
  assign o = $bits(T);
endmodule
module top (output logic [7:0] o);
  sub #(.T(p::s_t)) u (.o(o));
endmodule

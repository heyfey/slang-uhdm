package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module leaf #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule
module mid #(parameter type T = logic) (input T i, output logic o);
  leaf #(.T(T)) l (.i(i), .o(o));
endmodule
module top2 #(parameter type T = logic) (input T i, output logic o);
  mid #(.T(T)) m (.i(i), .o(o));
endmodule
module top (input logic [2:0] i, output logic o);
  top2 #(.T(p::s_t)) t (.i(i), .o(o));
endmodule

package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module leaf #(parameter type T = logic) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module mid #(parameter type T = logic) (output logic o);
  leaf #(.T(T)) l (.o(o));
endmodule
module top (output logic o);
  mid #(.T(p::s_t)) m (.o(o));
endmodule

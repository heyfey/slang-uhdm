package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module mid #(parameter type MT = pk::s_t) (input logic i, output logic o);
  lf #(.T(MT)) u (.i, .o);
endmodule
module dut (input logic i, output logic o);
  mid #(.MT(pk::s_t)) m (.i, .o);
endmodule

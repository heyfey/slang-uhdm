package pk;
  typedef logic w_t;
  typedef struct packed { w_t a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  T w;
  assign v.a = i;
  assign w.b = i;
  assign o = v.a ^ w.b;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule

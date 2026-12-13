package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module dut (input logic i, output logic o0, output logic o1, output logic o2);
  lf #(.T(pk::s_t)) u0 (.i, .o(o0));
  lf #(.T(pk::s_t)) u1 (.i, .o(o1));
  lf #(.T(pk::s_t)) u2 (.i, .o(o2));
endmodule

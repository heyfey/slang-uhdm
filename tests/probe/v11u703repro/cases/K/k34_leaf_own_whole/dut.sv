package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  pk::s_t x;
  assign v = {i, i};
  assign x.a = i;
  assign o = v.a ^ x.b;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule

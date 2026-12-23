package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v, w, x;
  assign v.a = i;
  assign w.b = i;
  assign x.a = i;
  assign o = v.a ^ w.b ^ x.a;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule

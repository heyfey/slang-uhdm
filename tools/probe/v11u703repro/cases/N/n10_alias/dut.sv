package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef s_t al_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::al_t)) u (.i, .o);
endmodule

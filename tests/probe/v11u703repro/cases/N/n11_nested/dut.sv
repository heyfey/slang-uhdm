package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef struct packed { s_t in; logic c; } n_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.in.a = i;
  assign o = v.in.a;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::n_t)) u (.i, .o);
endmodule

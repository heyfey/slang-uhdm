package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input T pi, output logic o);
  assign o = pi.a;
endmodule
module dut (input logic i, output logic o);
  pk::s_t s;
  assign s = {i, i};
  lf #(.T(pk::s_t)) u (.pi(s), .o);
endmodule

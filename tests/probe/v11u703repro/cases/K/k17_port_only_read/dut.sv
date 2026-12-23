package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, input T pa, output logic o);
  assign o = pa.a ^ i;
endmodule
module dut (input logic i, output logic o);
  pk::s_t s;
  assign s = {i, i};
  lf #(.T(pk::s_t)) u (.i, .pa(s), .o);
endmodule

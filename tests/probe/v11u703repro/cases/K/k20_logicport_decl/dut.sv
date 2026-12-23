package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, input logic [1:0] pa, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module dut (input logic i, output logic o);
  pk::s_t s;
  assign s = {i, i};
  lf #(.T(pk::s_t)) u (.i, .pa(s), .o);
endmodule

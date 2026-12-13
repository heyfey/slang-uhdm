package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (output T po);
  assign po.a = 1'b0;
  assign po.b = 1'b1;
endmodule
module dut (input logic i, output logic o);
  pk::s_t s;
  lf #(.T(pk::s_t)) u (.po(s));
  assign o = s.a ^ i;
endmodule

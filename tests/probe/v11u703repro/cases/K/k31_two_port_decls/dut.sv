package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input T pa, input T pb, output logic o);
  assign o = pa.a ^ pb.b;
endmodule
module dut (input logic i, output logic o);
  pk::s_t s;
  assign s = {i, i};
  lf #(.T(pk::s_t)) u (.pa(s), .pb(s), .o);
endmodule

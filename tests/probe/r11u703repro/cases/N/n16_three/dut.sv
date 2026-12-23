package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.a = 1'b0;
  assign o = 1'b1;
endmodule
module dut (output logic [2:0] o);
  leaf #(.T(pk::s_t)) u0 (.o(o[0]));
  leaf #(.T(pk::s_t)) u1 (.o(o[1]));
  leaf #(.T(pk::s_t)) u2 (.o(o[2]));
endmodule

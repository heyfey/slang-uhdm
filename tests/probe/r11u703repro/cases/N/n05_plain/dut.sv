package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  pk::s_t v;
  always_comb v.a = 1'b0;
  assign o = 1'b1;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule

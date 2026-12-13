package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.a = 1'b0;
  assign o = 1'b1;
endmodule
module dut import pk::*; (output logic o);
  leaf #(.T(s_t)) u (.o);
endmodule

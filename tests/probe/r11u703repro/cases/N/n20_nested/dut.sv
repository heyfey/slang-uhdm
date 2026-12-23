package pk;
  typedef struct packed { logic x; logic y; } in_t;
  typedef struct packed { in_t n; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.n.x = 1'b0;
  assign o = 1'b1;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule

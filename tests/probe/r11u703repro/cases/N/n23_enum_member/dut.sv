package pk;
  typedef enum logic { A, B } e_t;
  typedef struct packed { e_t a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.b = 1'b0;
  assign o = 1'b1;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule

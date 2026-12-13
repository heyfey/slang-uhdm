package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  assign o = v.b;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule

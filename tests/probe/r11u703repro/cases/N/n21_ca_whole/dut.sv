package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  assign v = '0;
  assign o = v.a;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule

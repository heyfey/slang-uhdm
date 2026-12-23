package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output logic o);
  assign o = i.b;
endmodule
module dut (input pk::s_t i, output logic o, output logic o2);
  leaf #(.T(pk::s_t)) u (.i(i), .o);
  leaf #(.T(pk::s_t)) u2 (.i(i), .o(o2));
endmodule

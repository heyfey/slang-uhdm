package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module c #(parameter type T = logic, parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(pk::s_t)) u (.o);
endmodule

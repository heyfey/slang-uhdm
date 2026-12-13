package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module m #(parameter type T = logic) (output logic o);
  typedef struct packed { logic x; T [1:0] f; } r_t;
  r_t v;
  assign v = '0;
  assign o = v.x;
endmodule
module dut (output logic o, output logic o2);
  m #(.T(pk::s_t)) u (.o);
  m u2 (.o(o2));
endmodule

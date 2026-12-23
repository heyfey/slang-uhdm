package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module m #(parameter type T = logic) (input T [1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, output logic o);
  m #(.T(pk::s_t)) u (.p(p), .o);
endmodule

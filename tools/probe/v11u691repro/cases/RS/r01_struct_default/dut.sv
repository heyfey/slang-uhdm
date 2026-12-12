package pk;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter type S = pk::s_t) (input S s, output logic [1:0] o);
  leaf #(.T(S)) u0 (.a(s), .o(o[0]));
  leaf #(.T(S)) u1 (.a(s), .o(o[1]));
endmodule

package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter type E = pk::e_t) (input E e, output logic [1:0] o);
  leaf #(.T(E)) u0 (.a(e), .o(o[0]));
  leaf #(.T(E)) u1 (.a(e), .o(o[1]));
endmodule

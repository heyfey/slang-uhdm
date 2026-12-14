package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [5:0] v_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '{a: 4'h1, b: 4'h2}) (output logic [7:0] o);
  assign o = X;
endmodule
module dut (output logic [7:0] o, p);
  c u0 (.o(o));
  c u1 (.o(p));
endmodule

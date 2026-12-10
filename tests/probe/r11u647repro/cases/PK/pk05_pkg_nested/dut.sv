package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { w_t a; logic [1:0] b; } n_t;
  typedef struct packed { n_t n; logic [1:0] c; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output logic [5:0] o);
  assign o = i;
endmodule
module dut (input logic [5:0] i, output logic [5:0] o);
  leaf #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule

package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { w_t a; logic [1:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] o2);
  leaf #(.T(pk::s_t)) u (.i(i), .o(o));
  leaf #(.T(pk::s_t)) u2 (.i(i), .o(o2));
endmodule

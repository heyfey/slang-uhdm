package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { w_t a; logic [1:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input logic [3:0] i, output logic [3:0] o);
  T v;
  assign v = i;
  assign o = v;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule

package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { w_t a; logic [1:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut import pk::*; (input logic [3:0] i, output logic [3:0] o);
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule

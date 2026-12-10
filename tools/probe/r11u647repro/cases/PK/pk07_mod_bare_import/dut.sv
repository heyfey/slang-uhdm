package pk;
  typedef logic [1:0] w_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  import pk::*;
  typedef struct packed { w_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule

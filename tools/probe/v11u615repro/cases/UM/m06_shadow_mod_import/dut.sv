package pk;
  typedef logic [5:0] q_t;
  class K; int x; endclass
endpackage
typedef logic [5:0] q_t;
module child import pk::*; #(parameter type T = q_t) (input T i, output T o);
  assign o = i;
endmodule
module top (input logic [5:0] i, output logic [5:0] o);
  child c (.i(i), .o(o));
endmodule

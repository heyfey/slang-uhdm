package p;
  typedef logic [7:0] data_t;
endpackage
module child #(parameter int N = 2) (input p::data_t [N-1:0] d);
endmodule
module top (input logic [23:0] x);
  child #(.N(3)) u1 (.d(x));
endmodule

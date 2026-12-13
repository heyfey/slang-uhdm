package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
module child #(parameter int N = 2) (input logic [3*N-1:0] d, output pk::s_t [N-1:0] o);
  pk::s_t [N-1:0] q;
  assign q = d;
  assign o = q;
endmodule
module top (input logic [8:0] d, output pk::s_t [2:0] o);
  child #(.N(3)) u (.d, .o);
endmodule

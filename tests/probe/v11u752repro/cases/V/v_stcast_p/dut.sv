package pk;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;
  parameter s_t P = s_t'(8'h5A);
endpackage
module top(output pk::s_t o);
  always_comb o = pk::P;
endmodule

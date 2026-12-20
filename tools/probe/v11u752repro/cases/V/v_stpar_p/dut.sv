package pk;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;
  parameter s_t A = 8'h11; parameter s_t P = A;
endpackage
module top(output pk::s_t o);
  always_comb o = pk::P;
endmodule

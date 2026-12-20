package pk;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;
  parameter s_t P = 8'h1 + 8'h2;
endpackage
module top(output pk::s_t o);
  always_comb o = pk::P;
endmodule

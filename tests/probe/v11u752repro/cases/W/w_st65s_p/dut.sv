package pk;
  typedef struct packed { logic [32:0] a; logic [31:0] b; } s_t;
  parameter s_t P = 65'h1;
endpackage
module top(output pk::s_t o);
  always_comb o = pk::P;
endmodule

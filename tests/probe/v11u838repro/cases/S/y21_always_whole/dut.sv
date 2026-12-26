module top(input logic a);
  typedef struct {
    logic x;
    logic z;
  } s_t;
  s_t k [1:0];
  always_comb begin k[0].x = a; k[0].z = a; k[1] = k[0]; end
endmodule

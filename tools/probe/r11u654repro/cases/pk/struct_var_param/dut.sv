module top;
  localparam int P = 1;
  typedef struct {int sw; string s;} pair_t;
  pair_t v = '{P, "switch10"};
endmodule

module top;
  localparam int P = 1;
  typedef struct {int sw; string s;} pair_t;
  pair_t va[int] = '{10:'{P, "switch10"}, 20:'{2, "switch20"}};
endmodule

module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  typedef struct { k_t k; string s; } pair_t;
  pair_t va[int] = '{10: '{A1, "s10"}, 20: '{A2, "s20"}};
endmodule

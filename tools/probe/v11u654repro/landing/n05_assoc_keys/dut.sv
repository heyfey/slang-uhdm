module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  k_t m[int] = '{1: A1, 2: A2};
endmodule

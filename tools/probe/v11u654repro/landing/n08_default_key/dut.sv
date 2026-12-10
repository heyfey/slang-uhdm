module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  k_t v[3] = '{default: A1};
endmodule

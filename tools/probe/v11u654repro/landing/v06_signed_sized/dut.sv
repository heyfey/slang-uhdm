module top;
  typedef enum logic [3:0] {A1 = 4'sd3, A2} k_t;
  k_t v[2] = '{A2, A1};
endmodule

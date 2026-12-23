module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  k_t a[2] = '{A2, A1}, b[2] = '{A1, A2};
endmodule

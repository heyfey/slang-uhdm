module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  k_t v[2][2] = '{'{A1, A2}, '{A2, A1}};
endmodule

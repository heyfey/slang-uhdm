module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  logic [7:0] w[2] = '{A2, A1};
endmodule

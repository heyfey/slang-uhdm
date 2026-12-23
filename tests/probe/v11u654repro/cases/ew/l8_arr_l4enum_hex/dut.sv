module top;
  typedef enum logic [3:0] {A0 = 4'h1, A1 = 4'hA} k_t;
  logic [7:0] v[2] = '{A1, A0};
endmodule

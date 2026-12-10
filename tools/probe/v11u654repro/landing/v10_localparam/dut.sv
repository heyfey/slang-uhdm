module top;
  localparam int P = 6;
  typedef enum logic [3:0] {A1 = P, A2} k_t;
  k_t v[2] = '{A2, A1};
endmodule

module top(output logic [7:0] y);
  typedef enum int {K0 = 300, K1} k_t;
  assign y = K0[15:8];
endmodule

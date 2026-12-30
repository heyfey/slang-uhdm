module top(output logic [64:0] y);
  typedef enum logic [69:0] {K0 = 70'h3_8000_0000_0000_0001, K1} k_t;
  assign y = K0[64:0];
endmodule

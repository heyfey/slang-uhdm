module top(output logic y);
  typedef enum logic [64:0] {K0 = 65'h1_0000_0000_0000_0001, K1} k_t;
  assign y = K0[64];
endmodule

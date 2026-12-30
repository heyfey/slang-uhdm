module top(output logic y);
  typedef enum logic [3:0] {K0 = 6, K1} k_t;
  assign y = K0[2];
endmodule

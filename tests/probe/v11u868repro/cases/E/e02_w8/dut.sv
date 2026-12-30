module top(output logic y);
  typedef enum logic [7:0] {K0 = 8'h5a, K1} k_t;
  assign y = K0[3];
endmodule

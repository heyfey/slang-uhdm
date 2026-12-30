module top(output logic y);
  typedef enum logic [3:0] {K0 = 4'b1x10, K1 = 4'b0001} k_t;
  assign y = K0[1];
endmodule

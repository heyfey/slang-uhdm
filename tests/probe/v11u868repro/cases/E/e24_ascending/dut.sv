module top(output logic y);
  typedef enum logic [0:3] {K0 = 4'b0110, K1} k_t;
  assign y = K0[0];
endmodule

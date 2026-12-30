module top(output logic y);
  typedef enum logic signed [3:0] {K0 = -4'sd3, K1} k_t;
  assign y = K0[3];
endmodule

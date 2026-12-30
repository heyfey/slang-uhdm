module top(output logic y);
  typedef enum logic {K0 = 1'b0, K1 = 1'b1} k_t;
  assign y = K1[0];
endmodule

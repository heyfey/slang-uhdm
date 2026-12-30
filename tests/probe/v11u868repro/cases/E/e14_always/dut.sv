module top(output logic y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  always_comb y = K0[1];
endmodule

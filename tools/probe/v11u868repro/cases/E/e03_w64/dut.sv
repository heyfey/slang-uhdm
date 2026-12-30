module top(output logic y);
  typedef enum logic [63:0] {K0 = 64'h8000_0000_0000_0001, K1} k_t;
  assign y = K0[63];
endmodule

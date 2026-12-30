module top(output logic y, z);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  assign y = K0[1];
  assign z = K0[1];
endmodule

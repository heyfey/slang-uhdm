module top(output logic y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  parameter k_t P = K0;
  assign y = P[1];
endmodule

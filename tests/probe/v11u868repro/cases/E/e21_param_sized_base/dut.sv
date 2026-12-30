module top #(parameter W = 4) (output logic y);
  typedef enum logic [W-1:0] {K0 = 4'd6, K1} k_t;
  assign y = K0[1];
endmodule

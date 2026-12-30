module top(output logic y);
  localparam int I = 2;
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  assign y = K0[I];
endmodule

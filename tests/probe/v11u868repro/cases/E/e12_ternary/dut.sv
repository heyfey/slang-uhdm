module top(input logic c, output logic y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  assign y = c ? K0[1] : 1'b0;
endmodule

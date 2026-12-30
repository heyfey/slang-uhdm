module top(output logic [1:0] y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  assign y = {K0[1], 1'b0};
endmodule

module dut #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [W-1:0] y);
  always_comb y = a[1*W+:W];
endmodule

module dut #(parameter int W = 8) (input logic [1:0][W-1:0] a, output logic [W-1:0] y);
  assign y = a[1][0+:W/2];
endmodule

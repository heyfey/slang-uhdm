module dut #(parameter int W = 8) (input logic [W-1:0] a [2][2], input logic k, output logic [W-1:0] y);
  assign y = a[k][1][W-1-:W/2];
endmodule

module dut #(parameter int W = 8, parameter int H = 4) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  assign y = a[1][0+:H*1];
endmodule

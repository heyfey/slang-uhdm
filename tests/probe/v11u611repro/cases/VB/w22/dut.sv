module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  assign y = {a[1][0+:W/2], a[0][W-1-:W/2]};
endmodule

module dut(input logic [2:0] i, output int y);
  logic [3:0][7:0] arr [4];
  assign y = $bits(arr[1][1:0]);
endmodule

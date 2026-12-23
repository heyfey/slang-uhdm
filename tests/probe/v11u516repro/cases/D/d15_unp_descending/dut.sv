module dut(input logic [2:0] i, output int y);
  logic [7:0] arr [7:0];
  assign y = $bits(arr[5:2]);
endmodule

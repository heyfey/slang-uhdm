module dut(input logic [2:0] i, output int y);
  logic [7:0] arr [8];
  assign y = $bits(arr[i+:2]);
endmodule

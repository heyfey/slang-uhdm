module dut(output int y);
  logic [3:0][7:0] arr [2][5];
  assign y = $bits(arr[1][2][3]);
endmodule

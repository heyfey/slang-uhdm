module dut(output int y);
  logic [7:0] arr [4];
  assign y = $bits(arr[1][3:0]);
endmodule

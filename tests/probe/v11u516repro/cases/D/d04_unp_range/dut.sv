module dut(output int y);
  logic [7:0] arr [8];
  assign y = $bits(arr[2:3]);
endmodule

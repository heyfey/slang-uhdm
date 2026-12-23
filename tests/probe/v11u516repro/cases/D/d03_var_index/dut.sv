module dut(output int y);
  logic [3:0][7:0] arr [4];
  logic [1:0] i;
  assign y = $bits(arr[i]);
endmodule

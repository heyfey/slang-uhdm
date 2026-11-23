module top(output int o);
  bit [3:0][7:0] arr [1:10];
  assign o = $bits(arr[1][2]);
endmodule

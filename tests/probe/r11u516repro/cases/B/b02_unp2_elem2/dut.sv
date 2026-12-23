module top(output int o);
  bit [7:0][31:0] arr_a [1:5][1:10];
  assign o = $bits(arr_a[1][1]);
endmodule

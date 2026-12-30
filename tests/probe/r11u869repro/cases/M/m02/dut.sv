module top(input int x, output int z);
  assign z = x matches 8'd5 ? 0 : 2;
endmodule

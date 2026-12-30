module top(input int x, output int z);
  assign z = x matches ((2 + 3)) ? 0 : 2;
endmodule

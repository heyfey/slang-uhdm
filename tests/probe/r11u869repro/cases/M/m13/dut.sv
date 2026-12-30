module top(input int x, output int z);
  assign z = x matches .v ? 0 : 2;
endmodule

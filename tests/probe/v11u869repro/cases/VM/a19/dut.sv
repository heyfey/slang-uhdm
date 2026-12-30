module top(input int x, output int z);
  assign z = x matches -5 ? 0 : 2;
endmodule

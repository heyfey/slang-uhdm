module top(input int x, output int z);
  initial z = x matches 5 ? 0 : 2;
endmodule

module top(input int x, output int z);
  assign z = x matches 5 ? (x matches 6 ? 1 : 3) : 2;
endmodule

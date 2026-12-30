module top(input real x, output int z);
  assign z = x matches 1.5 ? 0 : 2;
endmodule

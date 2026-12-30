module top(input int x, output int z);
  assign z = x matches $clog2(16) ? 0 : 2;
endmodule

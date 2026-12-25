module top(input int t, output int y);
  int x = 8'h42;
  assign y = x ^ t;
endmodule

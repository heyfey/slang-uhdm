module sub; int x; endmodule
module top(output int o);
  sub u();
  int b;
  initial begin o = 0; for ({u.x, b} = 0; o < 2; o++) o = o; end
endmodule

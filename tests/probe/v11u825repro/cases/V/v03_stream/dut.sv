module top(output int o);
  int a, b;
  initial begin o = 0; for ({>>{a, b}} = 64'd0; o < 2; o++) o = o; end
endmodule

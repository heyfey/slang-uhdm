module top(output int o);
  logic [3:0] a, b;
  initial begin o = 0; for ({a[1:0], b} = 0; o < 2; o++) o = o; end
endmodule

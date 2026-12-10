module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(32'd1, 32'd3);
endmodule

module top(output int o);
  function automatic int f(int a, int b = 32'd2); return a + b; endfunction
  assign o = f(1);
endmodule

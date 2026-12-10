module top(output int o);
  function automatic int f(int a, int b); int r; r = a + b; return r; endfunction
  assign o = f(5, 3);
endmodule

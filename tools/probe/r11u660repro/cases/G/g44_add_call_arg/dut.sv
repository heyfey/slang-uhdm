module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  function automatic int g(int x); return x; endfunction
  assign o = f(g(1), 3);
endmodule

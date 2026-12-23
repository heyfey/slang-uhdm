module top(output int o);
  int v = 2;
  function automatic int f(int a, int b = v); return a + b; endfunction
  assign o = f(1);
endmodule

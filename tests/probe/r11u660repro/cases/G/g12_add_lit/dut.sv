module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(1, 1+2);
endmodule

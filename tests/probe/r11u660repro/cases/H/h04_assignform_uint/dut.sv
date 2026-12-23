module top(output int o);
  function automatic int f(int a, int b); f = a + b; endfunction
  assign o = f(5, 3);
endmodule

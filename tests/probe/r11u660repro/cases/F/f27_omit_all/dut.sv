module top(output int o);
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  assign o = f();
endmodule

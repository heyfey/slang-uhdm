module top(output int o);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  always_comb o = f(1);
endmodule

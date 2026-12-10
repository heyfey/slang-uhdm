module top(output int o);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  assign o = f(.a(1));
endmodule

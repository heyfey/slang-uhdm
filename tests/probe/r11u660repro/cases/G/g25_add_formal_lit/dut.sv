module top(output int o);
  function automatic int f(int a, int b); return a + 1; endfunction
  assign o = f(1, 3);
endmodule

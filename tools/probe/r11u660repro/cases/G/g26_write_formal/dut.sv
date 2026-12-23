module top(output int o);
  function automatic int f(int a, int b); a = a + b; return a; endfunction
  assign o = f(1, 3);
endmodule

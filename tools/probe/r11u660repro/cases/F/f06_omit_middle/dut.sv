module top(output int o);
  function automatic int f(int a, int b = 2, int c = 4); return a + b + c; endfunction
  assign o = f(1, , 3);
endmodule

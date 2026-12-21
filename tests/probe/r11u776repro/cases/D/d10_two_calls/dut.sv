module top(input int a, output int z, output int w);
  function automatic int f(int x, int y = 2); return x * y; endfunction
  assign z = f(a, 7);
  assign w = f(a);
endmodule

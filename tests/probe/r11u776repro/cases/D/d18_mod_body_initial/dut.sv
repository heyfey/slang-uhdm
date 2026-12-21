module top(input int a, output int z);
  function automatic int f(int x, int y = 2); return x * y; endfunction
  function automatic int c(int x); return f(x); endfunction
  initial z = c(a);
endmodule

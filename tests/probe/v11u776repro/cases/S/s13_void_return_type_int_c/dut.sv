package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x) ; endfunction
  function automatic int d (int x); return c(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule

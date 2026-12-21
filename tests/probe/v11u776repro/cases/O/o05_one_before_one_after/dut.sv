package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x) + g(x); endfunction
  function automatic int g (int x, int w = 5); return x + w; endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule

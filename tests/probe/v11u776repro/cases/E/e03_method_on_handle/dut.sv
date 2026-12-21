package p;
  class H; function int m (int a, int b = 7); return a + b; endfunction endclass
  H h;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return h.m(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule

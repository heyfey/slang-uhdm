package p;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  function automatic int g(int x);
    return f(x, ) + p::f(x, );
  endfunction
endpackage
module top;
  import p::*;
  int r;
  initial r = g(3);
endmodule

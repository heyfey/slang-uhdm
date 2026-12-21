package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int g (int v); return v * 2; endfunction
  function automatic int c (int x); return g(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule

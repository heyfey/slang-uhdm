package p;
  function automatic int f (int a, int b = 3, int d = 4); return a + b + d; endfunction
  function automatic int c (int x); return f(x, , 5); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule

package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic bit c (int x); return f(x) == 4; endfunction
endpackage
module top; bit r; initial r = p::c(1); endmodule
